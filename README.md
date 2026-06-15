\# FPGA Digital Clock with OLED Display



\## Overview



This project implements a Digital Clock on FPGA using Verilog HDL. The design is intended to display hours, minutes, and seconds (HH:MM:SS) on an OLED display in real time. The system is built entirely in hardware without the use of a processor or operating system.



The project was developed to explore FPGA-based digital design concepts including finite state machines (FSMs), clock division, counters, binary-to-BCD conversion, and OLED display interfacing.



\## Features



\* Verilog HDL implementation

\* FPGA-based hardware design

\* OLED display output

\* Real-time clock architecture

\* Clock divider for timing generation

\* Debounce logic for push buttons

\* FSM-based control system

\* Binary to BCD conversion

\* Modular design approach



\## Architecture



The design consists of the following modules:



1\. Clock Divider

2\. Debounce Circuit

3\. Mode Selector

4\. Time Counters

5\. Binary-to-BCD Converter

6\. OLED Display Driver

7\. Top-Level Integration Module



\## Block Diagram



Refer to the block\_diagram.jpeg image included in this repository.



\## Current Status



The design was successfully synthesized and implemented on FPGA hardware. OLED communication and display control were implemented as part of the project.



The current version displays a constant output (`00000000`) instead of the expected clock values. This indicates an unresolved issue in the timing or display logic. Further debugging and verification are required to achieve correct real-time clock functionality.



\## Learning Outcomes



\* FPGA development workflow

\* Verilog HDL design practices

\* FSM implementation

\* Counter design

\* OLED display interfacing

\* Hardware debugging and verification

\* Modular digital system design



\## Repository Contents



\* Verilog source files

\* Constraint file (.xdc)

\* Block diagram

\* Hardware output image

\* Project documentation



\## Future Improvements



\* Debug timing logic

\* Correct display output

\* Add time-setting functionality

\* Add alarm and stopwatch features

\* Improve OLED graphics interface



