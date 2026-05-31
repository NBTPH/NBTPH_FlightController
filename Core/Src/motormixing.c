#include "motormixing.h"

extern float PID_Output_Normalized[3];
extern uint16_t INPUT_CAPTURE_VALUE[8];
extern float MOTOR_OUTPUT_VALUE[4];
float MOTOR_OUTPUT_VALUE_BUFFER[4] = {0}; //prevent dshot interrupt output race condition mid motor mixing

void set_motor_mixing_stabilized_mode(){
    //calculate throttle output ranges from 0 to 1500
    float motor_throttle_value = map((float)INPUT_CAPTURE_VALUE[2], 5000, 10000, 0, (float)(MOTOR_PMW_MAX * 0.75));
    if(motor_throttle_value < MOTOR_PMW_ARM){
        motor_throttle_value = MOTOR_PMW_ARM;
    }

    //mixing throttle value with normalized PID
    float Pitch_PID_to_PWM = PID_Output_Normalized[1] * MOTOR_PMW_MAX * 0.25;
    MOTOR_OUTPUT_VALUE_BUFFER[0] = motor_throttle_value + Pitch_PID_to_PWM; //top left
    MOTOR_OUTPUT_VALUE_BUFFER[1] = motor_throttle_value + Pitch_PID_to_PWM; //top right
    MOTOR_OUTPUT_VALUE_BUFFER[2] = motor_throttle_value - Pitch_PID_to_PWM; //bottom left
    MOTOR_OUTPUT_VALUE_BUFFER[3] = motor_throttle_value - Pitch_PID_to_PWM; //bottom right

    //scale compression
    float min_val = MOTOR_OUTPUT_VALUE_BUFFER[0];
    float max_val = MOTOR_OUTPUT_VALUE_BUFFER[0];
    for (int i = 1; i < 4; i++) {
        if (MOTOR_OUTPUT_VALUE_BUFFER[i] < min_val) min_val = MOTOR_OUTPUT_VALUE_BUFFER[i];
        if (MOTOR_OUTPUT_VALUE_BUFFER[i] > max_val) max_val = MOTOR_OUTPUT_VALUE_BUFFER[i];
    }

    float compress_factor = 0.0f; // 0=no compression, 1=full rescale

    if (min_val < MOTOR_PMW_ARM || max_val > MOTOR_PMW_MAX) {
        float range_in  = max_val - min_val;
        float range_out = (float)(MOTOR_PMW_MAX - MOTOR_PMW_ARM);
        float scale     = range_out / range_in;

        for (int i = 0; i < 4; i++) {
            float fully_scaled = MOTOR_PMW_ARM + (MOTOR_OUTPUT_VALUE_BUFFER[i] - min_val) * scale;
            MOTOR_OUTPUT_VALUE_BUFFER[i] = (1.0f - compress_factor) * MOTOR_OUTPUT_VALUE_BUFFER[i]
                                + compress_factor * fully_scaled;
        }
    }

    //final clamping
    for(int i = 0; i < 4; i++){
        if(MOTOR_OUTPUT_VALUE_BUFFER[i] < MOTOR_PMW_ARM){
            MOTOR_OUTPUT_VALUE_BUFFER[i] = MOTOR_PMW_ARM;
        }
        else if(MOTOR_OUTPUT_VALUE_BUFFER[i] > MOTOR_PMW_MAX){
            MOTOR_OUTPUT_VALUE_BUFFER[i] = MOTOR_PMW_MAX;
        }
    }
    
    memcpy(MOTOR_OUTPUT_VALUE, MOTOR_OUTPUT_VALUE_BUFFER, sizeof(MOTOR_OUTPUT_VALUE_BUFFER));
}