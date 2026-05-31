#ifndef INPUT_H
#define INPUT_H
#include "main.h"

#define MAX_DESIRED_ANGLE 40.0f
#define MAX_DESIRED_YAW_RATE 100.0f

typedef enum{
  PWM = 0,
  PPM = 1,
  SBUS = 2
}INPUT_PROTOCOL_SEL;

extern INPUT_PROTOCOL_SEL INPUT_PROTOCOL;
extern uint16_t INPUT_CAPTURE_VALUE[8];

void INPUT_INIT();
void RC_INPUT_IT_ENABLE();
void arming_condition_polling_loop();
void disarming_condition_polling_loop();

#endif