/* USER CODE BEGIN Header */
/**
  ******************************************************************************
  * @file           : main.c
  * @brief          : Main program body
  ******************************************************************************
  * @attention
  *
  * Copyright (c) 2025 STMicroelectronics.
  * All rights reserved.
  *
  * This software is licensed under terms that can be found in the LICENSE file
  * in the root directory of this software component.
  * If no LICENSE file comes with this software, it is provided AS-IS.
  *
  ******************************************************************************
  */
/* USER CODE END Header */
/* Includes ------------------------------------------------------------------*/
#include "main.h"
#include "output.h"
#include "motormixing.h"
#include "RC_Input.h"
#include "mpu6050.h"
#include "TinyEKF.h"
#include "pid.h"
/* Private includes ----------------------------------------------------------*/
/* USER CODE BEGIN Includes */

/* USER CODE END Includes */

/* Private typedef -----------------------------------------------------------*/
/* USER CODE BEGIN PTD */

/* USER CODE END PTD */

/* Private define ------------------------------------------------------------*/
/* USER CODE BEGIN PD */

/* USER CODE END PD */

/* Private macro -------------------------------------------------------------*/
/* USER CODE BEGIN PM */

/* USER CODE END PM */

/* Private variables ---------------------------------------------------------*/

/* USER CODE BEGIN PV */
TIM_HandleTypeDef htim2_motor_out;
TIM_HandleTypeDef htim5_motor_out;
TIM_HandleTypeDef htim4_motor_out_it;
DMA_HandleTypeDef hdma1_motor_out_1;
DMA_HandleTypeDef hdma1_motor_out_2;
DMA_HandleTypeDef hdma1_motor_out_3;
DMA_HandleTypeDef hdma1_motor_out_4;
//DMA_HandleTypeDef hdma1_mpu6050;
TIM_HandleTypeDef htim3_input;
UART_HandleTypeDef huart1;
I2C_HandleTypeDef hi2c1_mpu6050;
EXTI_HandleTypeDef hexti3_mpu6050;

extern OUTPUT_PROTOCOL_SEL OUTPUT_PROTOCOL;
extern INPUT_PROTOCOL_SEL INPUT_PROTOCOL;
extern bool output_check;

extern volatile bool MPU6050_connection_check;
extern volatile bool MPU6050_NewData;
extern Struct_MPU6050 MPU6050;
extern Struct_Attitude Attitude_AHRS;
extern float Gyro_ROLL_intergral;
extern float Gyro_PITCH_intergral;

extern float PID_Output_Normalized[3];
extern float MOTOR_OUTPUT_VALUE[4];

extern float DESIRED_ATTIUDE[3];
uint8_t dma_tx_buffer[150];
STATE CURRENT_STATE;
/* USER CODE END PV */

/* Private function prototypes -----------------------------------------------*/
void SystemClock_Config(void);
static void MX_USART1_UART_Init(void);
void send_uart_dma(uint8_t *dma_tx_buffer);
/* USER CODE BEGIN PFP */

/* USER CODE END PFP */

/* Private user code ---------------------------------------------------------*/
/* USER CODE BEGIN 0 */

/* USER CODE END 0 */

/**
  * @brief  The application entry point.
  * @retval int
  */
int main(void)
{

  /* USER CODE BEGIN 1 */

  /* USER CODE END 1 */

  /* MCU Configuration--------------------------------------------------------*/

  /* Reset of all peripherals, Initializes the Flash interface and the Systick. */
  HAL_Init();

  /* USER CODE BEGIN Init */

  /* USER CODE END Init */

  /* Configure the system clock */
  SystemClock_Config();

  /* USER CODE BEGIN SysInit */

  /* USER CODE END SysInit */

  /* Initialize all configured peripherals */
  /* USER CODE BEGIN 2 */
  CURRENT_STATE = CHECKING;
  OUTPUT_PROTOCOL = DSHOT_600;
  INPUT_PROTOCOL = PPM;
  OUTPUT_PROTOCOL_INIT();
  INPUT_INIT();

  MX_USART1_UART_Init();

  MPU6050_I2C_Initialization();
  MPU6050_Initialization();
  MPU6050_Calibration(&MPU6050);
  volatile uint32_t delay = 0;

  /* USER CODE END 2 */
  RCC->APB1ENR |= RCC_APB1ENR_TIM5EN; //ENABLE TIM5
  TIM5->CR1 |= TIM_CR1_CEN;
  /* Infinite loop */
  /* USER CODE BEGIN WHILE */
  while (1)
  {
    /* USER CODE END WHILE */
    switch (CURRENT_STATE){
    case CHECKING:

        //perform MPU6050 who am i read
        MPU6050_whoami_check();

        //if failed, deinit i2c and reinitialize
        if(!MPU6050_connection_check){
          HAL_I2C_DeInit(&hi2c1_mpu6050);
          MPU6050_I2C_Initialization();
          MPU6050_Initialization();
          MPU6050_Calibration(&MPU6050);
        }

        OUTPUT_DMA_IT_ENABLE();
        //send arming sequence for ready to arm state
        send_dshot_arming_sequence();

        //final check
        if(MPU6050_connection_check && output_check){
          ekf_mpu6050_create();
          MPU6050_I2C_IT_ENABLE();
          MPU6050_EXTI_IT_ENABLE();
          OUTPUT_BASE_TIM_IT_ENABLE();
          RC_INPUT_IT_ENABLE();
          CURRENT_STATE = READY_TO_ARM;
        }
        break;

        
    case READY_TO_ARM:

        if(MPU6050_NewData){
          MPU6050_NewData = false;
          MPU6050_GetData();
        }

        if(!MPU6050_connection_check || !output_check){
          CURRENT_STATE = CHECKING;
        }

        arming_condition_polling_loop(); //arming condition polling check, if polled enough ticks, set arm flags
        
        if(send_arming_command()){
          Pitch_PID_init();
          CURRENT_STATE = FLYING;
        }
        break;


    case FLYING:
        if(MPU6050_NewData){//when get new sensor data
          MPU6050_NewData = false; //reset flag
          MPU6050_GetData(); //extract data
          ekf_mpu6050_loop(); //update current roll and pitch
          Pitch_PID_loop(DESIRED_ATTIUDE[1], Attitude_AHRS.PITCH); //calculate PID for current pitch and desired pitch
          set_motor_mixing_stabilized_mode(); //translate PID and current throttle to motor output
        }

        if(delay >= 1000000){
          // sprintf((char*)dma_tx_buffer, "gyro x: %5f   gyro y: %5f   gyro z: %5f\r\nacc x: %5f   acc y: %5f   acc z: %5f\r\n\n\n", MPU6050.gyro_x, MPU6050.gyro_y, MPU6050.gyro_z, MPU6050.acc_x, MPU6050.acc_y, MPU6050.acc_z);
          // send_uart_dma(dma_tx_buffer);
        //   // sprintf((char*)dma_tx_buffer, "gyro x raw: %5d   gyro y raw: %5d   gyro z raw: %5d\r\nacc x raw: %5d   acc y raw: %5d   acc z raw: %5d\r\n", MPU6050.gyro_x_raw, MPU6050.gyro_y_raw, MPU6050.gyro_z_raw, MPU6050.acc_x_raw, MPU6050.acc_y_raw, MPU6050.acc_z_raw);
        //   // send_uart_dma(dma_tx_buffer);
          
          // sprintf((char*)dma_tx_buffer, "ROLL ACCEL: %5f   PITCH ACCEL: %5f\r\n", Attitude_AHRS.ROLL_Accel, Attitude_AHRS.PITCH_Accel);
          // send_uart_dma(dma_tx_buffer);
          // sprintf((char*)dma_tx_buffer, "ROLL GYRO: %5f   PITCH GYRO: %5f\r\n\n\n", Attitude_AHRS.ROLL_Gyro, Attitude_AHRS.PITCH_Gyro);
          // send_uart_dma(dma_tx_buffer);
        //   sprintf((char*)dma_tx_buffer, "ROLL ACCEL: %5f   PITCH ACCEL: %5f\r\n", Attitude.ROLL_Accel, Attitude.PITCH_Accel);
        //   //send_uart_dma(dma_tx_buffer);
          sprintf((char*)dma_tx_buffer, "ROLL EKF: %5f   PITCH EKF: %5f\r\n", Attitude_AHRS.ROLL, Attitude_AHRS.PITCH);
          send_uart_dma(dma_tx_buffer);

          // sprintf((char*)dma_tx_buffer, "CHANNEL 1 COUNT: %6d  CHANNEL 2 COUNT: %6d  CHANNEL 3 COUNT: %6d  CHANNEL 4 COUNT: %6d \r\n", INPUT_CAPTURE_VALUE[0], INPUT_CAPTURE_VALUE[1], INPUT_CAPTURE_VALUE[2], INPUT_CAPTURE_VALUE[3]);
          // send_uart_dma(dma_tx_buffer);
          // sprintf((char*)dma_tx_buffer, "CHANNEL 5 COUNT: %6d  CHANNEL 6 COUNT: %6d  CHANNEL 7 COUNT: %6d  CHANNEL 8 COUNT: %6d \r\n\n\n", INPUT_CAPTURE_VALUE[4], INPUT_CAPTURE_VALUE[5], INPUT_CAPTURE_VALUE[6], INPUT_CAPTURE_VALUE[7]);
          // send_uart_dma(dma_tx_buffer);
          sprintf((char*)dma_tx_buffer, "Desired Roll: %5f   Desired Pitch: %5f  Desired Yaw: %5f\r\n", DESIRED_ATTIUDE[0], DESIRED_ATTIUDE[1], DESIRED_ATTIUDE[2]);
          send_uart_dma(dma_tx_buffer);

          sprintf((char*)dma_tx_buffer, "PID Roll: %5f   PID Pitch: %5f  PID Yaw: %5f\r\n", PID_Output_Normalized[0], PID_Output_Normalized[1], PID_Output_Normalized[2]);
          send_uart_dma(dma_tx_buffer);

          sprintf((char*)dma_tx_buffer, "TL Motor: %5f   TR Motor: %5f  BL Motor: %5f  BR Motor: %5f\r\n\n\n", MOTOR_OUTPUT_VALUE[0], MOTOR_OUTPUT_VALUE[1], MOTOR_OUTPUT_VALUE[2], MOTOR_OUTPUT_VALUE[3]);
          send_uart_dma(dma_tx_buffer);
          delay = 0;
        }
        delay++;

        disarming_condition_polling_loop();

        if(send_disarming_command()){
          CURRENT_STATE = READY_TO_ARM;
        }
        break;


    default: //undefined

        Error_Handler();
        break;
    }
    /* USER CODE BEGIN 3 */
  }
  /* USER CODE END 3 */
}

/**
  * @brief System Clock Configuration
  * @retval None
  */
void SystemClock_Config(void)
{
  RCC_OscInitTypeDef RCC_OscInitStruct = {0};
  RCC_ClkInitTypeDef RCC_ClkInitStruct = {0};

  /** Configure the main internal regulator output voltage
  */
  __HAL_RCC_PWR_CLK_ENABLE();
  __HAL_PWR_VOLTAGESCALING_CONFIG(PWR_REGULATOR_VOLTAGE_SCALE1);

  /** Initializes the RCC Oscillators according to the specified parameters
  * in the RCC_OscInitTypeDef structure.
  */
  RCC_OscInitStruct.OscillatorType = RCC_OSCILLATORTYPE_HSI;
  RCC_OscInitStruct.HSIState = RCC_HSI_ON;
  RCC_OscInitStruct.HSICalibrationValue = RCC_HSICALIBRATION_DEFAULT;
  RCC_OscInitStruct.PLL.PLLState = RCC_PLL_ON;
  RCC_OscInitStruct.PLL.PLLSource = RCC_PLLSOURCE_HSI;
  RCC_OscInitStruct.PLL.PLLM = 8;
  RCC_OscInitStruct.PLL.PLLN = 100;
  RCC_OscInitStruct.PLL.PLLP = RCC_PLLP_DIV2;
  RCC_OscInitStruct.PLL.PLLQ = 4;
  if (HAL_RCC_OscConfig(&RCC_OscInitStruct) != HAL_OK)
  {
    Error_Handler();
  }

  /** Initializes the CPU, AHB and APB buses clocks
  */
  RCC_ClkInitStruct.ClockType = RCC_CLOCKTYPE_HCLK|RCC_CLOCKTYPE_SYSCLK
                              |RCC_CLOCKTYPE_PCLK1|RCC_CLOCKTYPE_PCLK2;
  RCC_ClkInitStruct.SYSCLKSource = RCC_SYSCLKSOURCE_PLLCLK;
  RCC_ClkInitStruct.AHBCLKDivider = RCC_SYSCLK_DIV1;
  RCC_ClkInitStruct.APB1CLKDivider = RCC_HCLK_DIV2;
  RCC_ClkInitStruct.APB2CLKDivider = RCC_HCLK_DIV1;

  if (HAL_RCC_ClockConfig(&RCC_ClkInitStruct, FLASH_LATENCY_3) != HAL_OK)
  {
    Error_Handler();
  }
}

/* USER CODE BEGIN 4 */
static void MX_USART1_UART_Init(void){
  __HAL_RCC_USART1_CLK_ENABLE();
  __HAL_RCC_GPIOA_CLK_ENABLE();
  huart1.Instance = USART1;
  huart1.Init.BaudRate = 115200;
  huart1.Init.HwFlowCtl = UART_HWCONTROL_NONE;
  huart1.Init.Mode = UART_MODE_TX_RX;
  huart1.Init.OverSampling = UART_OVERSAMPLING_16;
  huart1.Init.Parity = UART_PARITY_NONE;
  huart1.Init.StopBits = UART_STOPBITS_1;
  huart1.Init.WordLength = UART_WORDLENGTH_8B;
  if (HAL_UART_Init(&huart1) != HAL_OK)
  {
    Error_Handler();
  }
}

void send_uart_dma(uint8_t *dma_tx_buffer) {
    HAL_UART_Transmit(&huart1, dma_tx_buffer, strlen((char *)dma_tx_buffer), 100);
}


float map(float value, float in_min, float in_max, float out_min, float out_max){
    if (value < in_min) return out_min;
    if (value > in_max) return out_max;
  return (value - in_min) * (out_max - out_min) / (in_max - in_min) + out_min;
}
/* USER CODE END 4 */

/**
  * @brief  This function is executed in case of error occurrence.
  * @retval None
  */
void Error_Handler(void)
{
  /* USER CODE BEGIN Error_Handler_Debug */
  /* User can add his own implementation to report the HAL error return state */
  __disable_irq();
  while (1)
  {
  }
  /* USER CODE END Error_Handler_Debug */
}

#ifdef  USE_FULL_ASSERT
/**
  * @brief  Reports the name of the source file and the source line number
  *         where the assert_param error has occurred.
  * @param  file: pointer to the source file name
  * @param  line: assert_param error line source number
  * @retval None
  */
void assert_failed(uint8_t *file, uint32_t line)
{
  /* USER CODE BEGIN 6 */
  /* User can add his own implementation to report the file name and line number,
     ex: printf("Wrong parameters value: file %s on line %d\r\n", file, line) */
  /* USER CODE END 6 */
}
#endif /* USE_FULL_ASSERT */
