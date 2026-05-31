#include "output.h"
extern TIM_HandleTypeDef htim2_motor_out;
extern TIM_HandleTypeDef htim5_motor_out;
extern TIM_HandleTypeDef htim4_motor_out_it;
extern uint16_t INPUT_CAPTURE_VALUE[8];
float MOTOR_OUTPUT_VALUE[4]; //ranges from 0 to 1999

uint32_t count_packet_output1[17] = {0};
uint32_t count_packet_output2[17] = {0};
uint32_t count_packet_output3[17] = {0};
uint32_t count_packet_output4[17] = {0};
OUTPUT_PROTOCOL_SEL OUTPUT_PROTOCOL;

bool output_check;
bool armed;
extern bool arm;

////////////////////////////////////
////// Ouput peripheral setup //////
////////////////////////////////////
void OUTPUT_PROTOCOL_INIT(){
    if(OUTPUT_PROTOCOL == DSHOT_600){
        __HAL_RCC_TIM2_CLK_ENABLE();
        __HAL_RCC_TIM5_CLK_ENABLE();
        __HAL_RCC_TIM4_CLK_ENABLE();
        __HAL_RCC_GPIOA_CLK_ENABLE();
        __HAL_RCC_DMA1_CLK_ENABLE();
        htim2_motor_out.Instance = TIM2;
        htim2_motor_out.Init.AutoReloadPreload = TIM_AUTORELOAD_PRELOAD_DISABLE;
        htim2_motor_out.Init.ClockDivision = TIM_CLOCKDIVISION_DIV1;
        htim2_motor_out.Init.CounterMode = TIM_COUNTERMODE_UP;
        htim2_motor_out.Init.Period = 0x000000A7;
        htim2_motor_out.Init.Prescaler = 0;
        if (HAL_TIM_PWM_Init(&htim2_motor_out) != HAL_OK)
        {
            Error_Handler();
        }

        htim5_motor_out.Instance = TIM5;
        htim5_motor_out.Init.AutoReloadPreload = TIM_AUTORELOAD_PRELOAD_DISABLE;
        htim5_motor_out.Init.ClockDivision = TIM_CLOCKDIVISION_DIV1;
        htim5_motor_out.Init.CounterMode = TIM_COUNTERMODE_UP;
        htim5_motor_out.Init.Period = 0x000000A7;
        htim5_motor_out.Init.Prescaler = 0;
        if (HAL_TIM_PWM_Init(&htim5_motor_out) != HAL_OK)
        {
            Error_Handler();
        }

        TIM_OC_InitTypeDef sConfig = {0};
        sConfig.OCFastMode = TIM_OCFAST_DISABLE;
        sConfig.OCIdleState = TIM_OCIDLESTATE_RESET;
        sConfig.OCMode = TIM_OCMODE_PWM1;
        sConfig.OCNIdleState = TIM_OCNIDLESTATE_SET;
        sConfig.OCPolarity = TIM_OCPOLARITY_HIGH;
        sConfig.OCNPolarity = TIM_OCNPOLARITY_LOW;
        sConfig.Pulse = 0;
        
        if (HAL_TIM_PWM_ConfigChannel(&htim2_motor_out, &sConfig, TIM_CHANNEL_1) != HAL_OK)
        {
            Error_Handler();
        }

        if (HAL_TIM_PWM_ConfigChannel(&htim2_motor_out, &sConfig, TIM_CHANNEL_2) != HAL_OK)
        {
            Error_Handler();
        }

        if (HAL_TIM_PWM_ConfigChannel(&htim5_motor_out, &sConfig, TIM_CHANNEL_3) != HAL_OK)
        {
            Error_Handler();
        }

        if (HAL_TIM_PWM_ConfigChannel(&htim5_motor_out, &sConfig, TIM_CHANNEL_4) != HAL_OK)
        {
            Error_Handler();
        }

        htim4_motor_out_it.Instance = TIM4;
        htim4_motor_out_it.Init.AutoReloadPreload = TIM_AUTORELOAD_PRELOAD_DISABLE;
        htim4_motor_out_it.Init.ClockDivision = TIM_CLOCKDIVISION_DIV1;
        htim4_motor_out_it.Init.CounterMode = TIM_COUNTERMODE_UP;
        htim4_motor_out_it.Init.Period = 0xFFFF;
        htim4_motor_out_it.Init.Prescaler = 0;
        if (HAL_TIM_Base_Init(&htim4_motor_out_it) != HAL_OK)
        {
            Error_Handler();
        }

        memset(count_packet_output1, 0, sizeof(count_packet_output1));
        memset(count_packet_output2, 0, sizeof(count_packet_output2));
        memset(count_packet_output3, 0, sizeof(count_packet_output3));
        memset(count_packet_output4, 0, sizeof(count_packet_output4));

        armed = output_check = false;
    }
}

void OUTPUT_DMA_IT_ENABLE(){
    HAL_NVIC_EnableIRQ(DMA1_Stream5_IRQn);
    HAL_NVIC_EnableIRQ(DMA1_Stream6_IRQn);
    HAL_NVIC_EnableIRQ(DMA1_Stream0_IRQn);
    HAL_NVIC_EnableIRQ(DMA1_Stream1_IRQn);
}

void OUTPUT_BASE_TIM_IT_ENABLE(){
    HAL_NVIC_EnableIRQ(TIM4_IRQn);
    HAL_TIM_Base_Start_IT(&htim4_motor_out_it);
}

void HAL_TIM_PeriodElapsedCallback(TIM_HandleTypeDef *htim){
    if(htim->Instance == TIM4){
        if(USE_MOTOR_OUTPUT){
            SEND_RC_OUTPUT();
        }
        else{
            SEND_MOTOR_OUTPUT();
        }
    }
}

/////////////////////////////////////
////// Dshot protocol function //////
/////////////////////////////////////
static uint16_t DSHOT_prepare_packet(uint16_t value){
    uint16_t packet;
	bool dshot_telemetry = false;

	packet = (value << 1) | (dshot_telemetry ? 1 : 0); //assign value that has been left shifted by 1 and assign last bit to dshot telemetry

	// compute checksum
	unsigned csum = 0;
    csum = (packet ^ (packet >> 4) ^ (packet >> 8)) & 0x0F;
    packet = (packet << 4) | csum;

	return packet;
}

static void DSHOT_packet_to_PWM(uint16_t packet, uint32_t *count_packet){
    for(uint8_t i = 0; i < 16; i++){
        count_packet[i] = (packet & 0x8000) ? DSHOT_HIGH_BIT_COUNT : DSHOT_LOW_BIT_COUNT;
        packet <<= 1; //left shift
    }
    count_packet[16] = 0; //set last bit to 0 to stop PWM
}

//Bheli Dshot needs to recieve signal 0 to be "armed" so that we can use
void send_dshot_arming_sequence(){
  for(uint32_t i = 0; i < 2000; i++){
    uint16_t packet;
    packet = DSHOT_prepare_packet(0);
    DSHOT_packet_to_PWM(packet, count_packet_output1);
    if(HAL_TIM_PWM_Start_DMA(&htim2_motor_out, TIM_CHANNEL_1, (uint32_t *)count_packet_output1, 17) == HAL_ERROR
    || HAL_TIM_PWM_Start_DMA(&htim2_motor_out, TIM_CHANNEL_2, (uint32_t *)count_packet_output1, 17) == HAL_ERROR
    || HAL_TIM_PWM_Start_DMA(&htim5_motor_out, TIM_CHANNEL_3, (uint32_t *)count_packet_output1, 17) == HAL_ERROR
    || HAL_TIM_PWM_Start_DMA(&htim5_motor_out, TIM_CHANNEL_4, (uint32_t *)count_packet_output1, 17) == HAL_ERROR){
        output_check = false;
    }
    else{
        output_check = true;
    }
    HAL_Delay(1);
  }
}


/////////////////////////////////////////////////
////// Sending straight RC value to output //////
/////////////////////////////////////////////////
static uint16_t RC_to_Motor_Value(uint16_t RC_value){ 
    return (uint16_t)map((float) RC_value, 5000, 10000, 48, 2047);
}

void SEND_RC_OUTPUT(){ 
    uint16_t packet, throttle_val;
    uint16_t OUTPUT_BUFFER[4];
    memcpy(OUTPUT_BUFFER, INPUT_CAPTURE_VALUE, 4 * sizeof(uint16_t));

    for(uint8_t i = 0; i < 4; i++){
        throttle_val = (OUTPUT_BUFFER[i] > 5100) ? RC_to_Motor_Value(OUTPUT_BUFFER[i]) : 48; //only output if RC_value > 5100, otherwise output minimal value
        packet = DSHOT_prepare_packet(throttle_val);
        switch(i){
            case 0:
                DSHOT_packet_to_PWM(packet, count_packet_output1);
                break;
            case 1:
                DSHOT_packet_to_PWM(packet, count_packet_output2);
                break;
            case 2:
                DSHOT_packet_to_PWM(packet, count_packet_output3);
                break;
            case 3:
                DSHOT_packet_to_PWM(packet, count_packet_output4);
                break;
            default:
                break;
        }
    }


    if(HAL_TIM_PWM_Start_DMA(&htim2_motor_out, TIM_CHANNEL_1, (uint32_t *)count_packet_output1, 17) == HAL_ERROR
    || HAL_TIM_PWM_Start_DMA(&htim2_motor_out, TIM_CHANNEL_2, (uint32_t *)count_packet_output2, 17) == HAL_ERROR
    || HAL_TIM_PWM_Start_DMA(&htim5_motor_out, TIM_CHANNEL_3, (uint32_t *)count_packet_output3, 17) == HAL_ERROR
    || HAL_TIM_PWM_Start_DMA(&htim5_motor_out, TIM_CHANNEL_4, (uint32_t *)count_packet_output4, 17) == HAL_ERROR){
        output_check = false;
    }
    else{
        output_check = true;
    }
}


///////////////////////////////////////////
////// Sending motor value to output //////
///////////////////////////////////////////
static uint16_t Motor_Value_to_DShot_Value(float Output_value){ 
    return (uint16_t)map(Output_value, 0, 1999, 48, 2047);
}

void SEND_MOTOR_OUTPUT(){
    uint16_t packet, throttle_val;
    float OUTPUT_BUFFER[4];
    for(int i = 0; i < 4; i++){
        if(MOTOR_OUTPUT_VALUE[i] < 0 || MOTOR_OUTPUT_VALUE[i] > 2000){
            return;
        }
        OUTPUT_BUFFER[i] = MOTOR_OUTPUT_VALUE[i];
    }
    
    for(uint8_t i = 0; i < 4; i++){
        throttle_val = Motor_Value_to_DShot_Value(OUTPUT_BUFFER[i]); //only output if RC_value > 5100, otherwise output minimal value
        packet = DSHOT_prepare_packet(throttle_val);
        switch(i){
            case 0:
                DSHOT_packet_to_PWM(packet, count_packet_output1);
                break;
            case 1:
                DSHOT_packet_to_PWM(packet, count_packet_output2);
                break;
            case 2:
                DSHOT_packet_to_PWM(packet, count_packet_output3);
                break;
            case 3:
                DSHOT_packet_to_PWM(packet, count_packet_output4);
                break;
            default:
                break;
        }
    }


    if(HAL_TIM_PWM_Start_DMA(&htim2_motor_out, TIM_CHANNEL_1, (uint32_t *)count_packet_output1, 17) == HAL_ERROR
    || HAL_TIM_PWM_Start_DMA(&htim2_motor_out, TIM_CHANNEL_2, (uint32_t *)count_packet_output2, 17) == HAL_ERROR
    || HAL_TIM_PWM_Start_DMA(&htim5_motor_out, TIM_CHANNEL_3, (uint32_t *)count_packet_output3, 17) == HAL_ERROR
    || HAL_TIM_PWM_Start_DMA(&htim5_motor_out, TIM_CHANNEL_4, (uint32_t *)count_packet_output4, 17) == HAL_ERROR){
        output_check = false;
    }
    else{
        output_check = true;
    }
}


//////////////////////////////////////////////////////////////
/////////// Armming and disarming output function ////////////
//////////////////////////////////////////////////////////////
extern bool arm_start_recorded;
bool send_arming_command(){
    if(arm && !armed){ //when not armed and arm flag got raised
        float current_motor_value = 0;
        for(uint32_t i = 0; i < 100; i++){
            memset(MOTOR_OUTPUT_VALUE, current_motor_value++, sizeof(MOTOR_OUTPUT_VALUE)); //gradually turn up set motor output to arming value
            HAL_Delay(1);
        }
        arm_start_recorded = false; //completed sending arming condition, reset arm_start_recorded
        armed = true; //change arming state to true
        return true;
    }
    return false;
}

extern bool disarm_start_recorded;
bool send_disarming_command(){
    if(!arm && armed){
        memset(MOTOR_OUTPUT_VALUE, 0, sizeof(MOTOR_OUTPUT_VALUE)); //turn off motors
        disarm_start_recorded = false; //completed sending arming condition, reset arm_start condition
        armed = false; //change arming state to false
        return true;
    }
    return false;
}