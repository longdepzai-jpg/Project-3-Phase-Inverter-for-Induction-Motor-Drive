# 3-Phase Inverter for Induction Motor Drive

## Overview

High-performance motor control is essential for modern industrial automation and robotics. This project features the development of a complete 3-phase inverter system designed specifically to drive a 380V (Delta) induction motor with a 2.2kW power rating.

Operating a high-power motor drive presents several complex engineering challenges:
* Real-time execution of complex control algorithms
* High-voltage safety and power stage isolation
* Precise torque and speed regulation under varying loads
* Integration of hardware and embedded firmware

This repository documents the system architecture, control algorithms, and simulation models used to achieve precise motor control.

## Objectives

The main goals of this project are:
* Design and implement a high-power 3-phase inverter topology
* Calculate and select appropriate power semiconductors (MOSFETs) and isolated gate drivers
* Develop and optimize Field-Oriented Control (FOC) algorithms for precise motor operation
* Validate the control logic comprehensively before physical hardware deployment

*The project focuses heavily on firmware development, control logic simulation, and system integration on microcontrollers.*

## Methodology

The development process follows several rigorous steps:
1. Define motor parameters and system requirements
2. Formulate the mathematical model of the induction motor (Clarke/Park transformations)
3. Design the control loops (current, speed) and tune PID controllers
4. Build the system simulation and verify control strategies
5. Generate and deploy C/C++ firmware onto the microcontroller
6. Conduct hardware-in-the-loop (HiL) testing and final physical deployment

The system validation and deployment are carried out using:
* **MATLAB/Simulink:** Control system modeling and simulation
* **Typhoon HiL:** Hardware-in-the-Loop real-time testing
* **STM32 MCU:** Embedded control execution
