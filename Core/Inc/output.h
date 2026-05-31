#ifndef OUTPUT_H
#define OUTPUT_H
#include "main.h"

#define DSHOT_HIGH_BIT_COUNT 130U
#define DSHOT_LOW_BIT_COUNT 55U
#define MOTOR_PMW_MAX 1999.0f
#define MOTOR_PMW_ARM 50.0f

#define USE_MOTOR_OUTPUT false

typedef enum{
  NORMAL_PWM = 0,
  ONESHOT_125 = 1,
  DSHOT_600 = 2
}OUTPUT_PROTOCOL_SEL;

extern OUTPUT_PROTOCOL_SEL OUTPUT_PROTOCOL;

void OUTPUT_PROTOCOL_INIT();
void OUTPUT_DMA_IT_ENABLE();
void OUTPUT_BASE_TIM_IT_ENABLE();
void SEND_RC_OUTPUT();
void send_dshot_arming_sequence();
bool send_arming_command();
bool send_disarming_command();

#endif
