/*
 * Extended Kalman Filter for embedded processors
 *
 * Copyright (C) 2024 Simon D. Levy
 *
 * MIT License
 */

#include "main.h"

/**
  * Floating-point precision defaults to single but can be made double via
    <tt><b>#define _float_t double</b></tt> before <tt>#include <tinyekf.h></tt>
  */
#ifndef _float_t
#define _float_t float
#endif

typedef struct {

    int EKF_M;

    int EKF_N;
    /** State vector **/
    //_float_t x[EKF_N];        
    _float_t *x;
    /** Prediction error covariance **/
    //_float_t P[EKF_N*EKF_N];  
    _float_t *P;
} ekf_t;

// EKF ///////////////////////////////////////////////////////////////////////

/**
 * Initializes the EKF
 * @param ekf pointer to an ekf_t structure
 * @param pdiag a vector of length EKF_N containing the initial values for the
 * covariance matrix diagonal
 */
void ekf_initialize(ekf_t * ekf, const _float_t *pdiag);

/**
  * Runs the EKF prediction step
  * @param ekf pointer to an ekf_t structure
  * @param fx predicted values
  * @param F Jacobian of state-transition function
  * @param Q process noise matrix
  * 
  */
void ekf_predict(ekf_t * ekf, const _float_t *fx, const _float_t *F, const _float_t *Q);

/// @private
void ekf_update_step3(ekf_t * ekf, _float_t *GH);

/**
  * Runs the EKF update step
  * @param ekf pointer to an ekf_t structure
  * @param z observations
  * @param hx predicted values
  * @param H sensor-function Jacobian matrix
  * @param R measurement-noise matrix
  * 
  */
bool ekf_update(ekf_t * ekf, const _float_t *z, const _float_t *hx, const _float_t *H, const _float_t *R);

void ekf_mpu6050_create(void);

void ekf_mpu6050_loop(void);