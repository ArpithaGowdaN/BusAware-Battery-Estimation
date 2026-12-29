# BusAware-BatteryID

### Bus-Aware Adaptive Excitation for Online Battery Parameter Estimation Using a Closed-Loop Bidirectional Buck-Boost Converter in EV Auxiliary Systems

## Overview

BusAware-BatteryID is a simulation-driven research project investigating an adaptive excitation strategy for online battery parameter estimation in Electric Vehicle (EV) auxiliary power systems.

The proposed approach integrates a closed-loop bidirectional buck-boost DC-DC converter with bus-aware adaptive excitation to generate controlled operating conditions for estimating battery parameters during system operation.

The project aims to explore the relationship between converter control, DC bus dynamics, battery behaviour, and online parameter identification.

## Research Objectives

- Develop a mathematical model of the battery and bidirectional buck-boost converter.
- Design a closed-loop converter control strategy.
- Investigate bus-aware adaptive excitation techniques.
- Implement online battery parameter estimation.
- Study the impact of DC bus operating conditions on parameter estimation accuracy.
- Evaluate system performance under varying load and operating conditions.

## Proposed Methodology

The research follows these stages:

1. **Battery Modelling:** Develop an equivalent-circuit battery model for parameter estimation.
2. **Converter Modelling:** Establish the bidirectional buck-boost converter model.
3. **Closed-Loop Control:** Design voltage/current control loops for stable converter operation.
4. **Adaptive Excitation:** Develop an excitation strategy considering DC bus operating conditions.
5. **Online Estimation:** Investigate algorithms for estimating battery parameters during operation.
6. **Performance Evaluation:** Analyse estimation accuracy, dynamic response, stability, and operating constraints.

## System Architecture

The proposed system consists of:

- EV auxiliary battery system
- Bidirectional buck-boost DC-DC converter
- DC bus
- Closed-loop converter controller
- Bus-aware adaptive excitation mechanism
- Online battery parameter estimation algorithm

## Key Research Areas

- Power Electronics
- Battery Management Systems (BMS)
- Bidirectional DC-DC Converters
- Adaptive Control
- Online Parameter Identification
- Electric Vehicle Auxiliary Power Systems
- Battery Equivalent Circuit Modelling

## Tools and Technologies

The simulation and implementation tools will be documented as the research progresses.

- MATLAB
- Simulink
- Power Electronics Modelling
- Control System Design
- Battery Modelling and Parameter Estimation

## Project Status

<ins>Currently under development.</ins>

The project is following a simulation-first approach, beginning with mathematical modelling, converter dynamics, and control-system development before integrating the adaptive excitation and online estimation framework.

## Expected Outcomes

- A validated simulation model of the proposed converter-battery system.
- A closed-loop bidirectional buck-boost converter control framework.
- An adaptive excitation strategy incorporating DC bus operating conditions.
- An online battery parameter estimation framework.
- Comparative analysis of estimation performance under different operating conditions.

## Future Work

- Improve estimation robustness under dynamic load conditions.
- Investigate estimation algorithms such as Recursive Least Squares (RLS) and Extended Kalman Filter (EKF).
- Evaluate excitation constraints related to battery safety and converter limitations.
- Explore real-time implementation and hardware validation.

## Research Focus

The central research question is:

**How can DC bus operating conditions be incorporated into an adaptive excitation strategy to improve online battery parameter estimation without compromising converter stability and battery operating constraints?**

---

*This repository documents the modelling, simulation, algorithm development, and research progress of BusAware-BatteryID.*
