#include "pid.h"
#include "mpu6050.h"

PID_Instance Pitch_PID;
extern float MPU6050_timestep;
extern Struct_Attitude Attitude_AHRS;
float PID_Output_Normalized[3]; //roll pitch yaw values normalized to -1 to 1
float prev_pitch_rate;

float GP_PID_with_clamps(float desired, float current, float timestep, float P_gain, float I_gain, float D_gain, float *prev_error, float *I_accum, float I_error_gate, float I_limiter, float PID_limiter){ //general purpose PID loop
    I_error_gate = fabsf(I_error_gate); //convert all to absolute for better comparion
    I_limiter = fabsf(I_limiter);
    PID_limiter = fabsf(PID_limiter);

    float error = desired - current;

    float Proportional = error * P_gain;

    float Integral = *I_accum;
    if (fabsf(error) <= I_error_gate) {//if error within limit, accumulate it
        Integral += error * timestep * I_gain;
    }
    if(fabsf(Integral) > I_limiter){//if too much accumulated, clamp at I limiter
        Integral = (Integral > 0) ? I_limiter : -I_limiter;
    }

    float Derivative = ((error - *prev_error) / timestep) * D_gain; //speed of error

    if(isnanf(Derivative) != 0){
        Derivative = ((error - *prev_error) / 0.001) * D_gain;
    }

    *I_accum = Integral; //update
    *prev_error = error;

    float PID = Proportional + Integral + Derivative;
    
    if(fabsf(PID) > PID_limiter){ //if too much PID cap at PID_limiter;
        return (PID > 0) ? PID_limiter : -PID_limiter;
    }
    else{
        return PID;
    }
}

float P_controller(float desired, float current, float P_gain, float P_limiter){
    P_limiter = fabsf(P_limiter);
    float Proportional = (desired - current) * P_gain;
    if(fabsf(Proportional) > P_limiter){ //if too much PID cap at PID_limiter;
        return (Proportional > 0) ? P_limiter : -P_limiter;
    }
    else{
        return Proportional;
    }
}

void Pitch_PID_init(void){
    Pitch_PID.P_gain = PITCH_RATE_P_GAIN;
    Pitch_PID.I_gain = PITCH_RATE_I_GAIN;
    Pitch_PID.D_gain = PITCH_RATE_D_GAIN;
    Pitch_PID.error_accumulate = 0;
    Pitch_PID.prev_error = 0;
    prev_pitch_rate = 0;
    memset(PID_Output_Normalized, 0, sizeof(PID_Output_Normalized));
}

void Pitch_PID_loop(float desired_pitch, float current_pitch){ //output normalized actuator output -1, +1
    float desired_rotation_rate = P_controller(desired_pitch, current_pitch, PITCH_P_GAIN, PITCH_P_MAX);

    float current_pitch_rate = Attitude_AHRS.PITCH_Gyro; //degree per second
    // current_pitch_rate = (current_pitch_rate - prev_pitch_rate) * 0.2 + prev_pitch_rate; //spike filtering
    prev_pitch_rate = current_pitch_rate;

    PID_Output_Normalized[1] = GP_PID_with_clamps(
                                desired_rotation_rate, 
                                current_pitch_rate, 
                                MPU6050_timestep, 
                                PITCH_RATE_P_GAIN, 
                                PITCH_RATE_I_GAIN, 
                                PITCH_RATE_D_GAIN, 
                                &Pitch_PID.prev_error, 
                                &Pitch_PID.error_accumulate, 
                                PITCH_RATE_I_ERROR_GATE, 
                                PITCH_RATE_I_MAX, 
                                PITCH_RATE_PID_MAX);
}
