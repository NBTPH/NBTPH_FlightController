#include "mpu6050.h"
#include "main.h"
Struct_MPU6050 MPU6050;
Calibrated_Bias MPU6050_Calibrate;
Struct_Attitude Attitude_AHRS;
static float LSB_Sensitivity_ACC;
static float LSB_Sensitivity_GYRO;
uint8_t data[14];
uint8_t data_buffer[14];

volatile bool MPU6050_NewData;
volatile bool MPU6050_connection_check;
extern I2C_HandleTypeDef hi2c1_mpu6050;
extern UART_HandleTypeDef huart1;
extern EXTI_HandleTypeDef hexti3_mpu6050;
float MPU6050_timestep = 0.000982;
uint32_t prev_moment = 0;

static void uart1_send(const char *msg)
{
    HAL_UART_Transmit(&huart1, (uint8_t *)msg, strlen(msg), HAL_MAX_DELAY);
}

void MPU6050_Writebyte(uint8_t reg_addr, uint8_t val)
{
    if (HAL_I2C_Mem_Write(&hi2c1_mpu6050, MPU6050_ADDR, reg_addr, I2C_MEMADD_SIZE_8BIT, &val, 1, 1) == HAL_ERROR) {
        MPU6050_connection_check = false;
    }
	else{
		MPU6050_connection_check = true;
	}
}

void MPU6050_Writebytes(uint8_t reg_addr, uint8_t len, uint8_t* data)
{
    if (HAL_I2C_Mem_Write(&hi2c1_mpu6050, MPU6050_ADDR, reg_addr, I2C_MEMADD_SIZE_8BIT, data, len, 1) == HAL_ERROR) {
        MPU6050_connection_check = false;
    }
	else{
		MPU6050_connection_check = true;
	}
}

void MPU6050_Readbyte(uint8_t reg_addr, uint8_t* data)
{
    if (HAL_I2C_Mem_Read(&hi2c1_mpu6050, MPU6050_ADDR, reg_addr, I2C_MEMADD_SIZE_8BIT, data, 1, 1) == HAL_ERROR) {
        MPU6050_connection_check = false;
    }
	else{
		MPU6050_connection_check = true;
	}
}

void MPU6050_Readbytes(uint8_t reg_addr, uint8_t len, uint8_t* data)
{
	// if (HAL_I2C_Mem_Read_DMA(&hi2c1_mpu6050, MPU6050_ADDR, reg_addr, I2C_MEMADD_SIZE_8BIT, data, len) == HAL_ERROR) {
    //     MPU6050_connection_check = false;
    // }
	// else{
	// 	MPU6050_connection_check = true;
	// }

	if (HAL_I2C_Mem_Read_IT(&hi2c1_mpu6050, MPU6050_ADDR, reg_addr, I2C_MEMADD_SIZE_8BIT, data, len) == HAL_ERROR) {
        MPU6050_connection_check = false;
    }
	else{
		MPU6050_connection_check = true;
	}
}

void MPU6050_Readbytes_blocking(uint8_t reg_addr, uint8_t len, uint8_t* data)
{
	if (HAL_I2C_Mem_Read(&hi2c1_mpu6050, MPU6050_ADDR, reg_addr, I2C_MEMADD_SIZE_8BIT, data, len, 1) == HAL_ERROR) {
        MPU6050_connection_check = false;
    }
	else{
		MPU6050_connection_check = true;
	}
}

void HAL_I2C_MemRxCpltCallback(I2C_HandleTypeDef *hi2c){
	memcpy(data, data_buffer, sizeof(data_buffer));
	MPU6050_NewData = true;
}

void MPU6050_DataReadyISR(void){
	MPU6050_Readbytes(MPU6050_ACCEL_XOUT_H, 14, data_buffer);
}

void MPU6050_I2C_Initialization(void){
	__HAL_RCC_GPIOB_CLK_ENABLE();
	__HAL_RCC_GPIOC_CLK_ENABLE();
  	__HAL_RCC_I2C1_CLK_ENABLE();
  	//__HAL_RCC_DMA1_CLK_ENABLE();
	__HAL_RCC_SYSCFG_CLK_ENABLE();

	hexti3_mpu6050.Line = EXTI_LINE_3;
	hexti3_mpu6050.PendingCallback = MPU6050_DataReadyISR;
	EXTI_ConfigTypeDef hexti3_mpu6050_config = {0};
	hexti3_mpu6050_config.Line = EXTI_LINE_3;
	hexti3_mpu6050_config.GPIOSel = EXTI_GPIOB;
	hexti3_mpu6050_config.Mode = EXTI_MODE_INTERRUPT;
	hexti3_mpu6050_config.Trigger = EXTI_TRIGGER_RISING;
	HAL_EXTI_SetConfigLine(&hexti3_mpu6050, &hexti3_mpu6050_config);
	HAL_EXTI_RegisterCallback(&hexti3_mpu6050, HAL_EXTI_COMMON_CB_ID, MPU6050_DataReadyISR);

	hi2c1_mpu6050.Instance = I2C1;
	hi2c1_mpu6050.Init.ClockSpeed = 400000;
	hi2c1_mpu6050.Init.DutyCycle = I2C_DUTYCYCLE_2;
	hi2c1_mpu6050.Init.OwnAddress1 = 0;
	hi2c1_mpu6050.Init.AddressingMode = I2C_ADDRESSINGMODE_7BIT;
	hi2c1_mpu6050.Init.DualAddressMode = I2C_DUALADDRESS_DISABLE;
	hi2c1_mpu6050.Init.OwnAddress2 = 0;
	hi2c1_mpu6050.Init.GeneralCallMode = I2C_GENERALCALL_DISABLE;
	hi2c1_mpu6050.Init.NoStretchMode = I2C_NOSTRETCH_DISABLE;
	if (HAL_I2C_Init(&hi2c1_mpu6050) != HAL_OK)
	{
		Error_Handler();
	}
	//initialize flags
	MPU6050_NewData = MPU6050_connection_check = false;
	//initialize data buffer and struct
	memset(data, 0, sizeof(data));
	memset(data_buffer, 0, sizeof(data_buffer));
	Attitude_AHRS.PITCH = Attitude_AHRS.PITCH_Accel = Attitude_AHRS.PITCH_Gyro = Attitude_AHRS.ROLL = Attitude_AHRS.ROLL_Accel = Attitude_AHRS.ROLL_Gyro = Attitude_AHRS.YAW = Attitude_AHRS.YAW_Accel = Attitude_AHRS.YAW_Gyro = 0;
}

void MPU6050_I2C_IT_ENABLE(void){
	__HAL_I2C_ENABLE_IT(&hi2c1_mpu6050, I2C_IT_EVT);
	HAL_NVIC_EnableIRQ(I2C1_EV_IRQn);
}

void MPU6050_EXTI_IT_ENABLE(void){
	HAL_NVIC_EnableIRQ(EXTI3_IRQn);
}

void MPU6050_whoami_check(void){
	HAL_Delay(50);
	uint8_t who_am_i = 0;

	for(int limit = 0; limit < 20; limit++){
		HAL_Delay(10);
		MPU6050_Readbyte(MPU6050_WHO_AM_I, &who_am_i);
		
		if(who_am_i == 0x68){ //if connection established, reenable interrupt and break out of try loop
			MPU6050_connection_check = true;
			break;
		}

		else{ //if not loop continues until 20 tries
			MPU6050_connection_check = false;
		}
	}
}

void MPU6050_Initialization(void)
{
	HAL_Delay(50);
	uint8_t who_am_i = 0;
	uart1_send("Checking MPU6050...\r\n");

	for(int limit = 0; limit < 20; limit++){
		HAL_Delay(10);
		MPU6050_Readbyte(MPU6050_WHO_AM_I, &who_am_i);

		if(who_am_i == 0x68) //if connection established break out of try loop
		{
			uart1_send("MPU6050 who_am_i = 0x%02x...Connection success\r\n");
			MPU6050_connection_check = true;
			break;
		}

		else{ //if not loop continues until 20 tries
			uart1_send("Error. Can not recognize mpu6050 and retry connecting\r\n");
			MPU6050_connection_check = false;
			if(limit == 19){ //failed after 20 tries
				uart1_send("Connection failed\r\n");
				return;
			}
		}

	}

	//Reset the whole module before initialization
	MPU6050_Writebyte(MPU6050_PWR_MGMT_1, 0x1<<7);
	HAL_Delay(100);

	//Power Management setting
	/* Default is sleep mode
	 * necessary to wake up MPU6050*/
	MPU6050_Writebyte(MPU6050_PWR_MGMT_1, 0x00);
	HAL_Delay(50);

	//Sample rate divider
	/*Sample Rate = Gyroscope Output Rate / (1 + SMPRT_DIV) */
	MPU6050_Writebyte(MPU6050_SMPRT_DIV, 0x00); // ACC output rate is 1kHz, GYRO output rate is 8kHz
	//MPU6050_Writebyte(MPU6050_SMPRT_DIV, 39); // Sample Rate = 200Hz
	HAL_Delay(50);

	//FSYNC and DLPF setting
	/*DLPF is set to 0*/
	MPU6050_Writebyte(MPU6050_CONFIG, 0x05);
	HAL_Delay(50);

	//GYRO FULL SCALE setting
	/*FS_SEL  Full Scale Range
	  0    	+-250 degree/s
	  1		+-500 degree/s
	  2		+-1000 degree/s
	  3		+-2000 degree/s	*/
	uint8_t FS_SCALE_GYRO = 0x1;
	MPU6050_Writebyte(MPU6050_GYRO_CONFIG, FS_SCALE_GYRO<<3);
	HAL_Delay(50);

	//ACCEL FULL SCALE setting
	/*FS_SEL  Full Scale Range
	  0    	+-2g
	  1		+-4g
	  2		+-8g
	  3		+-16g	*/
	uint8_t FS_SCALE_ACC = 0x2;
	MPU6050_Writebyte(MPU6050_ACCEL_CONFIG, FS_SCALE_ACC<<3);
	HAL_Delay(50);

	MPU6050_Get_LSB_Sensitivity(FS_SCALE_GYRO, FS_SCALE_ACC);
	uart1_send("LSB_Sensitivity_GYRO:, LSB_Sensitivity_ACC: \r\n");

	//Interrupt PIN setting
	uint8_t INT_LEVEL = 0x0; //0 - active high, 1 - active low
	uint8_t LATCH_INT_EN = 0x0; //0 - INT 50us pulse, 1 - interrupt clear required
	uint8_t INT_RD_CLEAR = 0x1; //0 - INT flag cleared by reading INT_STATUS, 1 - INT flag cleared by any read operation
	MPU6050_Writebyte(MPU6050_INT_PIN_CFG, (INT_LEVEL<<7)|(LATCH_INT_EN<<5)|(INT_RD_CLEAR<<4)); //
	HAL_Delay(50);

	//Interrupt enable setting
	uint8_t DATA_RDY_EN = 0x1; // 1 - enable, 0 - disable
	MPU6050_Writebyte(MPU6050_INT_ENABLE, DATA_RDY_EN);
	HAL_Delay(50);

	uart1_send("MPU6050 setting is finished\r\n");
}
/*Get Raw Data from sensor*/
void MPU6050_Get6AxisRawData(Struct_MPU6050* mpu6050)
{
	mpu6050->acc_x_raw = (data[0] << 8) | data[1];
	mpu6050->acc_y_raw = (data[2] << 8) | data[3];
	mpu6050->acc_z_raw = (data[4] << 8) | data[5];

	mpu6050->temperature_raw = (data[6] << 8) | data[7];

	mpu6050->gyro_x_raw = ((data[8] << 8) | data[9]);
	mpu6050->gyro_y_raw = ((data[10] << 8) | data[11]);
	mpu6050->gyro_z_raw = ((data[12] << 8) | data[13]);
}

void MPU6050_Get_LSB_Sensitivity(uint8_t FS_SCALE_GYRO, uint8_t FS_SCALE_ACC)
{
	switch(FS_SCALE_GYRO)
	{
	case 0:
		LSB_Sensitivity_GYRO = 131.f;
		break;
	case 1:
		LSB_Sensitivity_GYRO = 65.5f;
		break;
	case 2:
		LSB_Sensitivity_GYRO = 32.8f;
		break;
	case 3:
		LSB_Sensitivity_GYRO = 16.4f;
		break;
	}
	switch(FS_SCALE_ACC)
	{
	case 0:
		LSB_Sensitivity_ACC = 16384.f;
		break;
	case 1:
		LSB_Sensitivity_ACC = 8192.f;
		break;
	case 2:
		LSB_Sensitivity_ACC = 4096.f;
		break;
	case 3:
		LSB_Sensitivity_ACC = 2048.f;
		break;
	}
}

/*Convert Unit. acc_raw -> g, gyro_raw -> degree per second*/
void MPU6050_DataConvert(Struct_MPU6050* mpu6050)
{
	mpu6050->acc_x = (mpu6050->acc_x_raw - MPU6050_Calibrate.acc_x_zero) / LSB_Sensitivity_ACC;
	mpu6050->acc_y = (mpu6050->acc_y_raw - MPU6050_Calibrate.acc_y_zero) / LSB_Sensitivity_ACC;
	mpu6050->acc_z = (mpu6050->acc_z_raw - MPU6050_Calibrate.acc_z_zero) / LSB_Sensitivity_ACC;

	mpu6050->temperature = (float)(mpu6050->temperature_raw)/340+36.53;

	mpu6050->gyro_x = (mpu6050->gyro_x_raw - MPU6050_Calibrate.gyro_x_zero) / LSB_Sensitivity_GYRO;
	mpu6050->gyro_y = (mpu6050->gyro_y_raw - MPU6050_Calibrate.gyro_y_zero) / LSB_Sensitivity_GYRO;
	mpu6050->gyro_z = (mpu6050->gyro_z_raw - MPU6050_Calibrate.gyro_z_zero) / LSB_Sensitivity_GYRO;
}


int MPU6050_DataReady(void)
{
	//old school way
	/*
	static uint8_t INT_STATE_FLAG = 0;
	static uint8_t DATA_RDY_INT_FLAG = 0;
	static uint8_t INT_PIN = 0;
	INT_PIN = LL_GPIO_IsInputPinSet(MPU6050_INT_PORT, MPU6050_INT_PIN);
	if(INT_PIN == 1)
	{
		MPU6050_Readbyte(MPU6050_INT_STATUS, &INT_STATE_FLAG); //flag cleared automatically within the sensor
		DATA_RDY_INT_FLAG = INT_STATE_FLAG & 0x01;
		if(DATA_RDY_INT_FLAG == 1)
		{
			INT_STATE_FLAG = 0; //flag clearing
			DATA_RDY_INT_FLAG = 0;
			INT_PIN = 0;
			return 1;
		}
	}
	return 0;
	 */
	return HAL_GPIO_ReadPin(MPU6050_INT_PORT, MPU6050_INT_PIN);
}

bool called = false;
void MPU6050_Calibration(Struct_MPU6050* mpu6050){ //average of raw values
	if(called == false && MPU6050_connection_check){
		called = true;
		HAL_GPIO_WritePin(GPIOC, GPIO_PIN_13, RESET);
		char msg[128];
		snprintf(msg, sizeof(msg), "Calibration engaged\r\n");
		HAL_UART_Transmit(&huart1, (uint8_t*)msg, strlen(msg), HAL_MAX_DELAY);

		int32_t accum_gyro_x, accum_gyro_y, accum_gyro_z, accum_acc_x, accum_acc_y, accum_acc_z;
		accum_gyro_x = accum_gyro_y = accum_gyro_z = accum_acc_x = accum_acc_y = accum_acc_z = 0;

		for(uint16_t i = 0; i < 5000; i++){
			if(!MPU6050_connection_check){
				HAL_GPIO_WritePin(GPIOC, GPIO_PIN_13, SET);
				return;
			}
			if (HAL_I2C_Mem_Read(&hi2c1_mpu6050, MPU6050_ADDR, MPU6050_ACCEL_XOUT_H, I2C_MEMADD_SIZE_8BIT, data, 14, 1) != HAL_OK) {
				MPU6050_connection_check = false;
			}
			mpu6050->acc_x_raw = (data[0] << 8) | data[1];
			mpu6050->acc_y_raw = (data[2] << 8) | data[3];
			mpu6050->acc_z_raw = (data[4] << 8) | data[5];
			mpu6050->temperature_raw = (data[6] << 8) | data[7];
			mpu6050->gyro_x_raw = ((data[8] << 8) | data[9]);
			mpu6050->gyro_y_raw = ((data[10] << 8) | data[11]);
			mpu6050->gyro_z_raw = ((data[12] << 8) | data[13]);

			accum_gyro_x += mpu6050->gyro_x_raw;
			accum_gyro_y += mpu6050->gyro_y_raw;
			accum_gyro_z += mpu6050->gyro_z_raw;
			accum_acc_x += mpu6050->acc_x_raw;
			accum_acc_y += mpu6050->acc_y_raw;
			accum_acc_z += mpu6050->acc_z_raw;
		}

		MPU6050_Calibrate.gyro_x_zero = accum_gyro_x / 5000.f;
		MPU6050_Calibrate.gyro_y_zero = accum_gyro_y / 5000.f;
		MPU6050_Calibrate.gyro_z_zero = accum_gyro_z / 5000.f;
		MPU6050_Calibrate.acc_x_zero = accum_acc_x / 5000.f;
		MPU6050_Calibrate.acc_y_zero = accum_acc_y / 5000.f;
		MPU6050_Calibrate.acc_z_zero = (accum_acc_z / 5000.f) -  LSB_Sensitivity_ACC;//calibrate when MPU is level

		snprintf(msg, sizeof(msg), "Calibration Done\r\n");
		HAL_UART_Transmit(&huart1, (uint8_t*)msg, strlen(msg), HAL_MAX_DELAY);

		snprintf(msg, sizeof(msg), "Gyro calibrated raw values: gyro_x  %5f  gyro _y  %5f  gyro_z  %5f\r\n", MPU6050_Calibrate.gyro_x_zero, MPU6050_Calibrate.gyro_y_zero, MPU6050_Calibrate.gyro_z_zero);
		HAL_UART_Transmit(&huart1, (uint8_t*)msg, strlen(msg), HAL_MAX_DELAY);

		snprintf(msg, sizeof(msg), "Accel calibrated raw values: acc_x  %5f  acc _y  %5f  acc_z  %5f\r\n", MPU6050_Calibrate.acc_x_zero, MPU6050_Calibrate.acc_y_zero, MPU6050_Calibrate.acc_z_zero);
		HAL_UART_Transmit(&huart1, (uint8_t*)msg, strlen(msg), HAL_MAX_DELAY);
		
		called = false;
		HAL_GPIO_WritePin(GPIOC, GPIO_PIN_13, SET);
	}
}
void MPU6050_GetData(void)
{
	// if(!MPU6050_NewData){
	// 	return;
	// }
	// MPU6050_NewData = false;
	// if(delay == 100){
	// 	char msg[128];
	// 	snprintf(msg, sizeof(msg), "Time step  %5ld\r\n", interval);
	// 	HAL_UART_Transmit(&huart1, (uint8_t*)msg, strlen(msg), HAL_MAX_DELAY);
	// 	delay = 0;
	// }
	// delay++;
	// const float time_step = (float)(HAL_GetTick() - timer) / 1000; // Time between updates (seconds)
	// timer = HAL_GetTick();
	MPU6050_Get6AxisRawData(&MPU6050);
	MPU6050_DataConvert(&MPU6050);
	//remapping

	Attitude_AHRS.ROLL_Accel = (atan2(MPU6050.acc_y, sqrt((MPU6050.acc_x * MPU6050.acc_x) + (MPU6050.acc_z * MPU6050.acc_z)))) * (180 / M_PI); //calculate accel roll
	Attitude_AHRS.PITCH_Accel = (atan2(MPU6050.acc_x, sqrt((MPU6050.acc_y * MPU6050.acc_y) + (MPU6050.acc_z * MPU6050.acc_z)))) * (180 / M_PI); //calculate accel pitch
	Attitude_AHRS.ROLL_Gyro = MPU6050.gyro_x;
	Attitude_AHRS.PITCH_Gyro = -MPU6050.gyro_y;

	// Kalman_filter(conven_y_gyro, ROLL_PITCH_YAW_ACCEL[0], time_step, &ROLL_PITCH_YAW[0]); //Roll Kalman filtering
	// Kalman_filter(conven_x_gyro, ROLL_PITCH_YAW_ACCEL[1], time_step, &ROLL_PITCH_YAW[1]); //Pitch Kalman filtering
	// ROLL_PITCH_YAW[2] += mpu6050->gyro_z * time_step;//integrate yaw rate to get yaw position
	// if (ROLL_PITCH_YAW[2] > 180.0f){
	// 	ROLL_PITCH_YAW[2] -= 360.0f;
	// }
	// else if (ROLL_PITCH_YAW[2] < -180.0f){
	// 	ROLL_PITCH_YAW[2] += 360.0f;
	// }
}