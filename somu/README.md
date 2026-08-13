# Automatic Street Light Controller Using Verilog

## 📌 Project Overview

The **Automatic Street Light Controller** is a digital system designed using **Verilog HDL**. It automatically turns the street light ON when it becomes dark and turns it OFF when there is sufficient light.

An LDR (Light Dependent Resistor) sensor is represented by the `ldr` input in the Verilog design.

## 🎯 Objective

The main objective is to automatically control a street light based on the surrounding light condition.

## 🔌 Inputs

| Input   |  Size | Description           |
| ------- | ----: | --------------------- |
| `clk`   | 1 bit | Clock signal          |
| `reset` | 1 bit | Resets the controller |
| `ldr`   | 1 bit | Light sensor input    |

## 💡 Output

| Output         |  Size | Description               |
| -------------- | ----: | ------------------------- |
| `street_light` | 1 bit | Controls the street light |

## ⚙️ Working Principle

* `ldr = 0` → Bright condition → Street light OFF
* `ldr = 1` → Dark condition → Street light ON

The controller checks the LDR input at every rising edge of the clock.

## 📊 Truth Table

| LDR | Light Condition | Street Light |
| --- | --------------- | ------------ |
| 0   | Bright          | OFF          |
| 1   | Dark            | ON           |

## 🧪 Simulation Test Cases

### Test Case 1: Bright Condition

```text
LDR = 0
Street Light = 0
```

### Test Case 2: Dark Condition

```text
LDR = 1
Street Light = 1
```

## 📁 Project Structure

```text
Automatic-Street-Light-Controller/
│
├── automatic_street_light_controller.v
├── tb_automatic_street_light_controller.v
└── README.md
```

## 🛠️ Tools Required

* Verilog HDL
* Icarus Verilog
* GTKWave
* ModelSim or Vivado

## ▶️ Simulation

Compile the Verilog design and testbench:

```bash
iverilog -o street_light_sim automatic_street_light_controller.v tb_automatic_street_light_controller.v
```

Run the simulation:

```bash
vvp street_light_sim
```

## 📈 Expected Output

```text
Time=0  | Reset=1 | LDR=0 | Street Light=0
Time=10 | Reset=0 | LDR=0 | Street Light=0
Time=20 | Reset=0 | LDR=1 | Street Light=1
Time=30 | Reset=0 | LDR=0 | Street Light=0
Time=40 | Reset=0 | LDR=1 | Street Light=1
```

## 📚 Concepts Used

* Verilog HDL
* Sequential logic
* Clock and reset
* LDR sensor concept
* Digital control
* Testbench
* Simulation

## 🚀 Applications

* Smart street lighting
* Energy-saving systems
* Automatic outdoor lighting
* Smart-city systems
* Light-based control systems

## 🏁 Conclusion

The Automatic Street Light Controller demonstrates how a digital system can automatically control lighting based on environmental conditions. The design helps understand sensor-based digital control using Verilog HDL.
