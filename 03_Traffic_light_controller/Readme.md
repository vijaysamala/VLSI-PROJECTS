# RTL Design and Design Verification of Smart Traffic Light Controller using SystemVerilog

## Overview

This project implements a Smart Traffic Light Controller using **SystemVerilog**. The design uses a **Finite State Machine (FSM)** with one-hot state encoding to control traffic signals for North-South (NS) and East-West (EW) directions.

The controller supports vehicle detection, pedestrian requests, and emergency vehicle handling. A SystemVerilog testbench is developed to generate stimulus, verify state transitions, and analyze the controller's output behavior.

This project demonstrates fundamental concepts of **RTL Design and Design Verification** used in digital VLSI and ASIC development.

---

## Objectives

- Design a smart traffic light controller using SystemVerilog.
- Implement an FSM-based RTL architecture.
- Implement one-hot state encoding.
- Handle vehicle-dependent traffic transitions.
- Handle emergency vehicle requests.
- Support pedestrian requests.
- Develop a SystemVerilog verification testbench.
- Generate reusable stimulus using SystemVerilog tasks.
- Simulate and analyze RTL behavior.

---

## Features

- FSM-based RTL design
- One-hot state encoding
- Six-state traffic controller
- Vehicle detection
- Emergency vehicle handling
- Pedestrian request handling
- Combinational next-state logic
- Sequential state register
- SystemVerilog testbench
- Task-based stimulus generation
- `$display` and `$monitor`
- VCD waveform generation
- RTL simulation

---

## Project Structure

```text
rtl/
└── Traffic_rtl.sv

tb/
└── Traffic_tb.sv

waveforms/
└── traffic_waveform.png

README.md
