# Traffic Light Controller using Verilog (FSM)

##  Overview
This project implements a Traffic Light Controller using a Finite State Machine (FSM) in Verilog HDL.  
The system simulates a real-world traffic signal with three states: RED, GREEN, and YELLOW.

##  Features
- Implements a **Moore Finite State Machine**
- Controls three signals:
  - 🔴 RED
  - 🟢 GREEN
  - 🟡 YELLOW
- Uses a counter for timing control
- Includes **pedestrian input** to influence state transitions


##  State Transitions
Normal sequence:

RED → GREEN → YELLOW → RED

###  Pedestrian Mode
- When `pedestrian = 1`, the GREEN state duration is reduced
- System transitions earlier to YELLOW → RED
- Ensures safer crossing for pedestrians

##  Design Details
- Synchronous design using `posedge clk`
- Reset initializes system to RED state
- Counter controls duration of each state
- Output depends only on current state (Moore FSM)

---

##  Simulation
- Tool: Xilinx Vivado
- Verified using testbench with:
  - Normal operation
  - Pedestrian input trigger

## 📷 Waveform Output
![Waveform](waveforms.png)


##  Learning Outcomes
- Understanding of FSM design (Moore model)
- Timing control using counters
- Handling external inputs in digital systems
- Writing and debugging Verilog testbenches

## 👨‍💻 Author
Mohd Ehsan Muzammil
