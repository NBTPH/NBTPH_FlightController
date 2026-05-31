#include "RC_Input.h"
//Peripheral handler
extern TIM_HandleTypeDef htim3_input;

//PPM Input interrupt variables
static uint16_t prev_capture;
uint8_t CURRENT_CAPTURE_CHANNEL;
uint16_t INPUT_CAPTURE_VALUE[8];
uint16_t INPUT_CAPTURE_VALUE_BUFFER[8];
INPUT_PROTOCOL_SEL INPUT_PROTOCOL;
float DESIRED_ATTIUDE[3];

//arm flag, armed state, 1 variable and 2 flags for polling
bool arm;
extern bool armed;
uint32_t arm_disarm_condition_tickstart = 0;
bool arm_start_recorded = false;
bool disarm_start_recorded = false;

void INPUT_INIT(){
    memset(INPUT_CAPTURE_VALUE, 0, sizeof(INPUT_CAPTURE_VALUE));
    memset(INPUT_CAPTURE_VALUE_BUFFER, 0, sizeof(INPUT_CAPTURE_VALUE_BUFFER));
    memset(DESIRED_ATTIUDE, 0, sizeof(DESIRED_ATTIUDE));

    CURRENT_CAPTURE_CHANNEL = 0;
    prev_capture = 0;

    if (INPUT_PROTOCOL == PPM){
        __HAL_RCC_TIM3_CLK_ENABLE();
        __HAL_RCC_GPIOA_CLK_ENABLE();
        htim3_input.Instance = TIM3;
        htim3_input.Init.AutoReloadPreload = TIM_AUTORELOAD_PRELOAD_DISABLE;
        htim3_input.Init.ClockDivision = TIM_CLOCKDIVISION_DIV1;
        htim3_input.Init.CounterMode = TIM_COUNTERMODE_UP;
        htim3_input.Init.Period = 0xFFFF;
        htim3_input.Init.Prescaler = 0x0013;
        htim3_input.Init.RepetitionCounter = 0;

        TIM_IC_InitTypeDef sConfig = {0};
        sConfig.ICFilter = 0x5;
        sConfig.ICPolarity = TIM_ICPOLARITY_FALLING;
        sConfig.ICPrescaler = TIM_ICPSC_DIV1;
        sConfig.ICSelection = TIM_ICSELECTION_DIRECTTI;

        if (HAL_TIM_IC_Init(&htim3_input) != HAL_OK)
        {
            Error_Handler();
        }

        if (HAL_TIM_IC_ConfigChannel(&htim3_input, &sConfig, TIM_CHANNEL_1) != HAL_OK)
        {
            Error_Handler();
        }
    }
    HAL_TIM_IC_Start_IT(&htim3_input, TIM_CHANNEL_1);
    arm = false;
}

void RC_INPUT_IT_ENABLE(){
    HAL_NVIC_EnableIRQ(TIM3_IRQn);
}

void RC_input_to_desired_angle_yaw_rate(){
    DESIRED_ATTIUDE[0] = map((float)INPUT_CAPTURE_VALUE[0], 5000, 10000, -MAX_DESIRED_ANGLE, MAX_DESIRED_ANGLE); //roll
    DESIRED_ATTIUDE[1] = map((float)INPUT_CAPTURE_VALUE[1], 5000, 10000, -MAX_DESIRED_ANGLE, MAX_DESIRED_ANGLE); //pitch
    DESIRED_ATTIUDE[2] = map((float)INPUT_CAPTURE_VALUE[3], 5000, 10000, -MAX_DESIRED_YAW_RATE, MAX_DESIRED_YAW_RATE); //yaw rate
}

void HAL_TIM_IC_CaptureCallback(TIM_HandleTypeDef *htim){
    uint16_t curr = __HAL_TIM_GET_COMPARE(htim, TIM_CHANNEL_1);
    uint16_t interval = curr - prev_capture;
    prev_capture = curr;

    if (htim->Instance == TIM3 && htim->Channel == HAL_TIM_ACTIVE_CHANNEL_1){
        
        if (interval > 11000){// clock runs at 5MHz, if 2 falling edge detected longer than 2ms, assign the values of 8 channels from buffer array to count array
                                            
            if (CURRENT_CAPTURE_CHANNEL < 8 || CURRENT_CAPTURE_CHANNEL > 8){ // Not enough channels received or out of bound → broken frame
                CURRENT_CAPTURE_CHANNEL = 0;
                memset(INPUT_CAPTURE_VALUE_BUFFER, 0, sizeof(INPUT_CAPTURE_VALUE_BUFFER));
                return;
            }
            memcpy(INPUT_CAPTURE_VALUE, INPUT_CAPTURE_VALUE_BUFFER, sizeof(INPUT_CAPTURE_VALUE_BUFFER));
            RC_input_to_desired_angle_yaw_rate(); //translate and update desired roll pitch angle yaw rate
            memset(INPUT_CAPTURE_VALUE_BUFFER, 0, sizeof(INPUT_CAPTURE_VALUE_BUFFER));
            CURRENT_CAPTURE_CHANNEL = 0; // sets current channel back to 0
        }

        else if (interval >= 4900 && interval <= 11000){ // if signal captured within range, update value into buffer array
            if (CURRENT_CAPTURE_CHANNEL < 8){ // bound check, channel capture index from 0 to 7
                INPUT_CAPTURE_VALUE_BUFFER[CURRENT_CAPTURE_CHANNEL] = interval;
                CURRENT_CAPTURE_CHANNEL++;
            }
        }
    }
}

//Put in main function READY_TO_ARM state for detecting arm condition, polling when condition is met and set arm flag
void arming_condition_polling_loop(){
    if(armed || !((INPUT_CAPTURE_VALUE[2] <= 5050) && (INPUT_CAPTURE_VALUE[3] >= 10000))){ //If armed or left stick not at bottom right, exit immediately
        arm_disarm_condition_tickstart = 0;
        arm_start_recorded = false;
        return;
    }
    else if(!arm_start_recorded){
        arm_disarm_condition_tickstart = HAL_GetTick();
        arm_start_recorded = true;
        return;
    }
    uint32_t current_tick = HAL_GetTick();
    uint32_t current_polling = current_tick - arm_disarm_condition_tickstart;
    if(current_polling > 3000 && !armed && !arm){
        arm = true;
    }
}

//Put in main function FLYTING state for detecting disarm condition, polling when condition is met and reset arm flag
void disarming_condition_polling_loop(){
    if(!armed || !(INPUT_CAPTURE_VALUE[2] <= 5050)){ //If not armed or left stick not at bottom, reset tickstart and exit immediately
        arm_disarm_condition_tickstart = 0;
        disarm_start_recorded = false;
        return;
    }
    else if(!disarm_start_recorded){
        arm_disarm_condition_tickstart = HAL_GetTick();
        disarm_start_recorded = true;
        return;
    }
    uint32_t current_tick = HAL_GetTick();
    uint32_t current_polling = current_tick - arm_disarm_condition_tickstart;
    if(current_polling > 10000 && armed && arm){
        arm = false;
    }
}

void set_desired_angle_yaw_rate(float desired_roll, float desired_pitch, float desired_yaw_rate){ //seting function for autonomous stuff later
    DESIRED_ATTIUDE[0] = desired_roll; //roll
    DESIRED_ATTIUDE[1] = desired_pitch; //pitch
    DESIRED_ATTIUDE[2] = desired_yaw_rate; //yaw rate
}