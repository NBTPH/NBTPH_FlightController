#ifndef PID_H
#define PID_H
#include "main.h"

//all variables are in degree, and degree/s

#define PITCH_P_GAIN 1.5f
#define PITCH_P_MAX 150.0f
#define PITCH_RATE_P_GAIN 0.006f
#define PITCH_RATE_I_GAIN 0.03f
#define PITCH_RATE_D_GAIN 0.0001f
#define PITCH_RATE_I_ERROR_GATE 5.0f
#define PITCH_RATE_I_MAX 0.25f
#define PITCH_RATE_PID_MAX 1.5f

typedef struct Instance
{
	float P_gain;
	float I_gain;
	float D_gain;
	float prev_error;
	float error_accumulate;
}PID_Instance;

/**
  * @brief  General purpose PID calculation function
  * @param  desired       Desired setpoint value
  * @param  current       Current measured value
  * @param  timestep      Time since last iteration
  * @param  P_gain        Proportional gain
  * @param  I_gain        Integral gain
  * @param  D_gain        Derivative gain
  * @param  prev_error    Error value from last iteration (desired - current)
  * @param  I_accum       Accumulated integral term
  * @param  I_error_gate  Threshold to stop integration if error is too large
  * @param  I_limiter     Clamp for integral term
  * @param  PID_limiter   Clamp for total PID output
  */
float GP_PID_with_clamps(float desired, float current, float timestep, float P_gain, float I_gain, float D_gain, float *prev_error, float *I_accum, float I_error_gate, float I_limiter, float PID_limiter);
void Pitch_PID_init(void);
void Pitch_PID_loop(float desired_pitch, float current_pitch);
#endif