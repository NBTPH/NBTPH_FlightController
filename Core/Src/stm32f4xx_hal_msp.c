/* USER CODE BEGIN Header */
/**
  ******************************************************************************
  * @file         stm32f4xx_hal_msp.c
  * @brief        This file provides code for the MSP Initialization
  *               and de-Initialization codes.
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
/* USER CODE BEGIN Includes */

/* USER CODE END Includes */

/* Private typedef -----------------------------------------------------------*/
/* USER CODE BEGIN TD */

/* USER CODE END TD */

/* Private define ------------------------------------------------------------*/
/* USER CODE BEGIN Define */

/* USER CODE END Define */

/* Private macro -------------------------------------------------------------*/
/* USER CODE BEGIN Macro */

/* USER CODE END Macro */

/* Private variables ---------------------------------------------------------*/
/* USER CODE BEGIN PV */
extern TIM_HandleTypeDef htim2_motor_out;
extern TIM_HandleTypeDef htim5_motor_out;
extern DMA_HandleTypeDef hdma1_motor_out_1;
extern DMA_HandleTypeDef hdma1_motor_out_2;
extern DMA_HandleTypeDef hdma1_motor_out_3;
extern DMA_HandleTypeDef hdma1_motor_out_4;
//extern DMA_HandleTypeDef hdma1_mpu6050;
extern EXTI_HandleTypeDef hexti3_mpu6050;
/* USER CODE END PV */

/* Private function prototypes -----------------------------------------------*/
/* USER CODE BEGIN PFP */

/* USER CODE END PFP */

/* External functions --------------------------------------------------------*/
/* USER CODE BEGIN ExternalFunctions */

/* USER CODE END ExternalFunctions */

/* USER CODE BEGIN 0 */

/* USER CODE END 0 */
/**
  * Initializes the Global MSP.
  */
void HAL_MspInit(void)
{

  /* USER CODE BEGIN MspInit 0 */

  /* USER CODE END MspInit 0 */

  __HAL_RCC_SYSCFG_CLK_ENABLE();
  __HAL_RCC_PWR_CLK_ENABLE();

  HAL_NVIC_SetPriorityGrouping(NVIC_PRIORITYGROUP_2);

  /* System interrupt init*/

  /* USER CODE BEGIN MspInit 1 */

  /* USER CODE END MspInit 1 */
}

/* USER CODE BEGIN 1 */

void HAL_I2C_MspInit(I2C_HandleTypeDef* hi2c){
  GPIO_InitTypeDef GPIO_InitStruct = {0};
  if(hi2c->Instance == I2C1){
    GPIO_InitTypeDef hgpio;
    hgpio.Pin = GPIO_PIN_13; //Calibration LED
    hgpio.Pull = GPIO_NOPULL;
    hgpio.Mode = GPIO_MODE_OUTPUT_PP;
    hgpio.Speed = GPIO_SPEED_FAST;
    hgpio.Alternate = 0;
    HAL_GPIO_Init(GPIOC, &hgpio);
    HAL_GPIO_WritePin(GPIOC, GPIO_PIN_13, SET);

    GPIO_InitStruct.Pin = GPIO_PIN_6|GPIO_PIN_7; //I2C GPIO
    GPIO_InitStruct.Mode = GPIO_MODE_AF_OD;
    GPIO_InitStruct.Pull = GPIO_PULLUP;
    GPIO_InitStruct.Speed = GPIO_SPEED_FREQ_VERY_HIGH;
    GPIO_InitStruct.Alternate = GPIO_AF4_I2C1;
    HAL_GPIO_Init(GPIOB, &GPIO_InitStruct);

    GPIO_InitStruct.Pin = GPIO_PIN_3; //Interrupt GPIO
    GPIO_InitStruct.Pull = GPIO_PULLDOWN;
    GPIO_InitStruct.Mode = GPIO_MODE_IT_RISING;
    HAL_GPIO_Init(GPIOB, &GPIO_InitStruct);
    HAL_NVIC_SetPriority(EXTI3_IRQn, 0, 3);
    //HAL_NVIC_EnableIRQ(EXTI3_IRQn);

    // hdma1_mpu6050.Instance = DMA1_Stream0; //I2C DMA setup
    // hdma1_mpu6050.Init.Channel = DMA_CHANNEL_1;
    // hdma1_mpu6050.Init.Direction = DMA_PERIPH_TO_MEMORY;
    // hdma1_mpu6050.Init.FIFOMode = DMA_FIFOMODE_ENABLE;
    // hdma1_mpu6050.Init.FIFOThreshold = DMA_FIFO_THRESHOLD_1QUARTERFULL;
    // hdma1_mpu6050.Init.MemBurst = DMA_MBURST_SINGLE;
    // hdma1_mpu6050.Init.MemDataAlignment = DMA_MDATAALIGN_BYTE;
    // hdma1_mpu6050.Init.MemInc = DMA_MINC_ENABLE;
    // hdma1_mpu6050.Init.Mode = DMA_NORMAL;
    // hdma1_mpu6050.Init.PeriphBurst = DMA_PBURST_SINGLE;
    // hdma1_mpu6050.Init.PeriphDataAlignment = DMA_PDATAALIGN_BYTE;
    // hdma1_mpu6050.Init.PeriphInc = DMA_PINC_DISABLE;
    // hdma1_mpu6050.Init.Priority = DMA_PRIORITY_MEDIUM;
    // HAL_DMA_Init(&hdma1_mpu6050);
    // HAL_NVIC_SetPriority(DMA1_Stream0_IRQn, 0, 3);
    // HAL_NVIC_EnableIRQ(DMA1_Stream0_IRQn);
    // __HAL_LINKDMA(hi2c, hdmarx ,hdma1_mpu6050);

    HAL_NVIC_SetPriority(I2C1_EV_IRQn, 0, 3);
  }
}

void HAL_I2C_MspDeInit(I2C_HandleTypeDef *hi2c){
  if(hi2c->Instance == I2C1){
    HAL_GPIO_DeInit(GPIOB, GPIO_PIN_6|GPIO_PIN_7|GPIO_PIN_3);
    //HAL_NVIC_DisableIRQ(DMA1_Stream0_IRQn);
    HAL_NVIC_DisableIRQ(I2C1_EV_IRQn);
    HAL_NVIC_DisableIRQ(EXTI3_IRQn);
    HAL_EXTI_ClearConfigLine(&hexti3_mpu6050);
    //HAL_DMA_DeInit(&hdma1_mpu6050);
    __HAL_RCC_I2C1_CLK_DISABLE();
  }
}

void HAL_TIM_PWM_MspInit(TIM_HandleTypeDef *htim){
  GPIO_InitTypeDef GPIO_init = {0};
  if(htim->Instance == TIM2){
    GPIO_init.Alternate = GPIO_AF1_TIM2;
    GPIO_init.Mode = GPIO_MODE_AF_PP;
    GPIO_init.Pin = GPIO_PIN_0 | GPIO_PIN_1;
    GPIO_init.Speed = GPIO_SPEED_HIGH;
    GPIO_init.Pull = GPIO_PULLDOWN;
    HAL_GPIO_Init(GPIOA, &GPIO_init);

    hdma1_motor_out_1.Instance = DMA1_Stream5;
    hdma1_motor_out_1.Init.Channel = DMA_CHANNEL_3;
    hdma1_motor_out_1.Init.Direction = DMA_MEMORY_TO_PERIPH;
    hdma1_motor_out_1.Init.FIFOMode = DMA_FIFOMODE_ENABLE;
    hdma1_motor_out_1.Init.FIFOThreshold = DMA_FIFO_THRESHOLD_FULL;
    hdma1_motor_out_1.Init.MemBurst = DMA_MBURST_SINGLE;
    hdma1_motor_out_1.Init.MemDataAlignment = DMA_MDATAALIGN_WORD;
    hdma1_motor_out_1.Init.MemInc = DMA_MINC_ENABLE;
    hdma1_motor_out_1.Init.Mode = DMA_NORMAL;
    hdma1_motor_out_1.Init.PeriphBurst = DMA_PBURST_SINGLE;
    hdma1_motor_out_1.Init.PeriphDataAlignment = DMA_PDATAALIGN_WORD;
    hdma1_motor_out_1.Init.PeriphInc = DMA_PINC_DISABLE;
    hdma1_motor_out_1.Init.Priority = DMA_PRIORITY_HIGH;
    HAL_DMA_Init(&hdma1_motor_out_1);
    HAL_NVIC_SetPriority(DMA1_Stream5_IRQn, 0, 1);
    __HAL_LINKDMA(htim, hdma[TIM_DMA_ID_CC1] ,hdma1_motor_out_1);

    hdma1_motor_out_2.Instance = DMA1_Stream6;
    hdma1_motor_out_2.Init.Channel = DMA_CHANNEL_3;
    hdma1_motor_out_2.Init.Direction = DMA_MEMORY_TO_PERIPH;
    hdma1_motor_out_2.Init.FIFOMode = DMA_FIFOMODE_ENABLE;
    hdma1_motor_out_2.Init.FIFOThreshold = DMA_FIFO_THRESHOLD_FULL;
    hdma1_motor_out_2.Init.MemBurst = DMA_MBURST_SINGLE;
    hdma1_motor_out_2.Init.MemDataAlignment = DMA_MDATAALIGN_WORD;
    hdma1_motor_out_2.Init.MemInc = DMA_MINC_ENABLE;
    hdma1_motor_out_2.Init.Mode = DMA_NORMAL;
    hdma1_motor_out_2.Init.PeriphBurst = DMA_PBURST_SINGLE;
    hdma1_motor_out_2.Init.PeriphDataAlignment = DMA_PDATAALIGN_WORD;
    hdma1_motor_out_2.Init.PeriphInc = DMA_PINC_DISABLE;
    hdma1_motor_out_2.Init.Priority = DMA_PRIORITY_HIGH;
    HAL_DMA_Init(&hdma1_motor_out_2);
    HAL_NVIC_SetPriority(DMA1_Stream6_IRQn, 0, 1);
    __HAL_LINKDMA(htim, hdma[TIM_DMA_ID_CC2] ,hdma1_motor_out_2);
  }
  if(htim->Instance == TIM5){
    GPIO_init.Alternate = GPIO_AF2_TIM5;
    GPIO_init.Mode = GPIO_MODE_AF_PP;
    GPIO_init.Pin = GPIO_PIN_2 | GPIO_PIN_3;
    GPIO_init.Speed = GPIO_SPEED_HIGH;
    GPIO_init.Pull = GPIO_PULLDOWN;
    HAL_GPIO_Init(GPIOA, &GPIO_init);

    hdma1_motor_out_3.Instance = DMA1_Stream0;
    hdma1_motor_out_3.Init.Channel = DMA_CHANNEL_6;
    hdma1_motor_out_3.Init.Direction = DMA_MEMORY_TO_PERIPH;
    hdma1_motor_out_3.Init.FIFOMode = DMA_FIFOMODE_ENABLE;
    hdma1_motor_out_3.Init.FIFOThreshold = DMA_FIFO_THRESHOLD_FULL;
    hdma1_motor_out_3.Init.MemBurst = DMA_MBURST_SINGLE;
    hdma1_motor_out_3.Init.MemDataAlignment = DMA_MDATAALIGN_WORD;
    hdma1_motor_out_3.Init.MemInc = DMA_MINC_ENABLE;
    hdma1_motor_out_3.Init.Mode = DMA_NORMAL;
    hdma1_motor_out_3.Init.PeriphBurst = DMA_PBURST_SINGLE;
    hdma1_motor_out_3.Init.PeriphDataAlignment = DMA_PDATAALIGN_WORD;
    hdma1_motor_out_3.Init.PeriphInc = DMA_PINC_DISABLE;
    hdma1_motor_out_3.Init.Priority = DMA_PRIORITY_HIGH;
    HAL_DMA_Init(&hdma1_motor_out_3);
    HAL_NVIC_SetPriority(DMA1_Stream0_IRQn, 0, 1);
    __HAL_LINKDMA(htim, hdma[TIM_DMA_ID_CC3] ,hdma1_motor_out_3);

    hdma1_motor_out_4.Instance = DMA1_Stream1;
    hdma1_motor_out_4.Init.Channel = DMA_CHANNEL_6;
    hdma1_motor_out_4.Init.Direction = DMA_MEMORY_TO_PERIPH;
    hdma1_motor_out_4.Init.FIFOMode = DMA_FIFOMODE_ENABLE;
    hdma1_motor_out_4.Init.FIFOThreshold = DMA_FIFO_THRESHOLD_FULL;
    hdma1_motor_out_4.Init.MemBurst = DMA_MBURST_SINGLE;
    hdma1_motor_out_4.Init.MemDataAlignment = DMA_MDATAALIGN_WORD;
    hdma1_motor_out_4.Init.MemInc = DMA_MINC_ENABLE;
    hdma1_motor_out_4.Init.Mode = DMA_NORMAL;
    hdma1_motor_out_4.Init.PeriphBurst = DMA_PBURST_SINGLE;
    hdma1_motor_out_4.Init.PeriphDataAlignment = DMA_PDATAALIGN_WORD;
    hdma1_motor_out_4.Init.PeriphInc = DMA_PINC_DISABLE;
    hdma1_motor_out_4.Init.Priority = DMA_PRIORITY_HIGH;
    HAL_DMA_Init(&hdma1_motor_out_4);
    HAL_NVIC_SetPriority(DMA1_Stream1_IRQn, 0, 1);
    __HAL_LINKDMA(htim, hdma[TIM_DMA_ID_CC4] ,hdma1_motor_out_4);
  }
}
void HAL_TIM_PWM_MspDeInit(TIM_HandleTypeDef *htim){
  if(htim->Instance == TIM2){
    HAL_GPIO_DeInit(GPIOA, GPIO_PIN_0 | GPIO_PIN_1);
    HAL_DMA_DeInit(&hdma1_motor_out_1);
    HAL_DMA_DeInit(&hdma1_motor_out_2);
    HAL_NVIC_DisableIRQ(DMA1_Stream5_IRQn);
    HAL_NVIC_DisableIRQ(DMA1_Stream6_IRQn);
    __HAL_RCC_TIM2_CLK_DISABLE();
  }
  if(htim->Instance == TIM5){
    HAL_GPIO_DeInit(GPIOA, GPIO_PIN_2 | GPIO_PIN_3);
    HAL_DMA_DeInit(&hdma1_motor_out_3);
    HAL_DMA_DeInit(&hdma1_motor_out_4);
    HAL_NVIC_DisableIRQ(DMA1_Stream0_IRQn);
    HAL_NVIC_DisableIRQ(DMA1_Stream1_IRQn);
    __HAL_RCC_TIM5_CLK_DISABLE();
  }
}

void HAL_TIM_Base_MspInit(TIM_HandleTypeDef *htim){
  if(htim->Instance == TIM4){
    HAL_NVIC_SetPriority(TIM4_IRQn, 0, 1);
  }
}

void HAL_TIM_IC_MspInit(TIM_HandleTypeDef *htim){
  GPIO_InitTypeDef GPIO_init = {0};
  if(htim->Instance == TIM3){
    GPIO_init.Alternate = GPIO_AF2_TIM3;
    GPIO_init.Mode = GPIO_MODE_AF_PP;
    GPIO_init.Pin = GPIO_PIN_6;
    GPIO_init.Pull = GPIO_PULLUP;
    GPIO_init.Speed = GPIO_SPEED_FREQ_VERY_HIGH;
    HAL_GPIO_Init(GPIOA, &GPIO_init);

    HAL_NVIC_SetPriority(TIM3_IRQn, 0, 0);
    //HAL_NVIC_EnableIRQ(TIM3_IRQn);
  }
}

void HAL_TIM_IC_MspDeInit(TIM_HandleTypeDef *htim){
  if(htim->Instance == TIM3){
    __HAL_RCC_TIM3_CLK_DISABLE();
    HAL_GPIO_DeInit(GPIOA, GPIO_PIN_0);
    HAL_NVIC_DisableIRQ(TIM3_IRQn);
  }
}

void HAL_UART_MspInit(UART_HandleTypeDef *huart){
  GPIO_InitTypeDef GPIO_init = {0};
  if(huart->Instance == USART1){
    GPIO_init.Alternate = GPIO_AF7_USART1;
    GPIO_init.Mode = GPIO_MODE_AF_PP;
    GPIO_init.Pin = GPIO_PIN_9 | GPIO_PIN_10;
    GPIO_init.Speed = GPIO_SPEED_FREQ_VERY_HIGH;
    GPIO_init.Pull = GPIO_PULLUP;
    HAL_GPIO_Init(GPIOA, &GPIO_init);
  }
}

void HAL_UART_MspDeInit(UART_HandleTypeDef *huart){
  if(huart->Instance == USART1){
    __HAL_RCC_USART1_CLK_DISABLE();

    HAL_GPIO_DeInit(GPIOA, GPIO_PIN_9 | GPIO_PIN_10);
  }
}
/* USER CODE END 1 */
