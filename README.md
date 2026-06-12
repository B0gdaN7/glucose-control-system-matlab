# Automatic Glucose Control System

## Overview

This project was developed for the Automatic Control Engineering course.

The objective was the modeling, analysis and control of blood glucose concentration for Type 1 Diabetes patients using MATLAB and Simulink.

The project includes:

- Nonlinear Bergman minimal model
- Linearized model
- Transfer function derivation
- Conventional controller design
- State feedback controller
- Full-order state estimator
- Simulation under different operating scenarios

---

## Tools

- MATLAB
- Simulink
- Control System Toolbox

---

## Project Structure

models/     Simulink models

scripts/    MATLAB source code

---

## Control Strategies

### Conventional Control

The process transfer function was derived from the linearized model and controllers were designed using pole placement techniques.

### State Feedback Control

A state-space representation was obtained and state feedback gains were designed to satisfy performance requirements.

### State Estimation

A full-order observer was designed to estimate the non-measurable states of the system.

---

## Simulation Scenarios

### Scenario A

Reduction of glucose concentration from:

- 150 mg/dL
- 200 mg/dL
- 250 mg/dL
- 300 mg/dL

to the reference value:

80 mg/dL

### Scenario B

Disturbance rejection after meals containing:

- 10 g carbohydrates
- 40 g carbohydrates
- 70 g carbohydrates
- 100 g carbohydrates

---

## Results

The proposed controllers were evaluated in MATLAB/Simulink and compared based on:

- settling time
- steady-state error
- disturbance rejection capability
- control effort

---

## Author

Bogdan Calistru

Faculty of Automation and Computer Science

2026
