# 4:1 Multiplexer Using Verilog HDL

## 📌 Project Overview

This project implements a **4:1 Multiplexer (MUX)** using Verilog HDL.

A multiplexer is a digital circuit that selects **one input from multiple inputs** and sends the selected input to a single output.

In this project:

* Number of inputs: **4**
* Number of outputs: **1**
* Select lines: **2**
* Design language: **Verilog HDL**
* Testbench: **Self-checking testbench**
* Simulation tool: **Icarus Verilog / ModelSim / Vivado**

## 🎯 Objective

The main objectives of this project are:

* To understand the working principle of a multiplexer.
* To design a 4:1 multiplexer using Verilog HDL.
* To write synthesizable RTL code.
* To develop a self-checking testbench.
* To verify all possible input-selection combinations.
* To observe the output using simulation waveforms.

## 🔷 4:1 Multiplexer

A 4:1 multiplexer has:

* Four data inputs: `I0`, `I1`, `I2`, `I3`
* Two select lines: `S1`, `S0`
* One output: `Y`

### Block Diagram

```text
              ┌───────────────┐
 I0 ─────────►│               │
 I1 ─────────►│               │
 I2 ─────────►│    4:1 MUX    │──────► Y
 I3 ─────────►│               │
              │               │
 S1 ─────────►│               │
 S0 ─────────►│               │
              └───────────────┘
```

## 🔢 Truth Table

| S1 | S0 | Selected Input | Output Y |
| -- | -- | -------------- | -------- |
| 0  | 0  | I0             | I0       |
| 0  | 1  | I1             | I1       |
| 1  | 0  | I2             | I2       |
| 1  | 1  | I3             | I3       |

## 💻 Design

The Verilog design is implemented using a combinational `case` statement.

### Input and Output Ports

| Signal | Direction | Description     |
| ------ | --------- | --------------- |
| `i0`   | Input     | Data input 0    |
| `i1`   | Input     | Data input 1    |
| `i2`   | Input     | Data input 2    |
| `i3`   | Input     | Data input 3    |
| `s1`   | Input     | Select line 1   |
| `s0`   | Input     | Select line 0   |
| `y`    | Output    | Selected output |

## 🧪 Testbench

The testbench is self-checking.

It:

1. Applies different input combinations.
2. Changes the select lines.
3. Calculates the expected output.
4. Compares the expected output with the actual output.
5. Displays `PASS` or `FAIL`.
6. Reports the final simulation status.

All four selection conditions are tested.

## ▶️ Simulation Using Icarus Verilog

Install Icarus Verilog and run:

```bash
iverilog -o mux_sim multiplexer_4to1.v multiplexer_4to1_tb.v
```

Run the simulation:

```bash
vvp mux_sim
```

To generate a waveform file:

```bash
gtkwave mux.vcd
```

## 📊 Expected Simulation

For example, if:

```text
I0 = 0
I1 = 1
I2 = 0
I3 = 1
```

then:

```text
S1 S0    Y
0  0     0
0  1     1
1  0     0
1  1     1
```

The output always follows the input selected by `S1S0`.

## 📁 Project Files

```text
4-to-1-Multiplexer-Verilog/
│
├── README.md
├── multiplexer_4to1.v
├── multiplexer_4to1_tb.v
│
└── simulation/
    ├── simulation_results.txt
    └── waveform_description.txt
```

## 🛠️ Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* GitHub

## 📚 Learning Outcomes

After completing this project, you will understand:

* Multiplexer operation
* Select-line operation
* Combinational logic design
* Verilog `case` statements
* RTL coding
* Self-checking testbenches
* Digital circuit simulation
* GitHub project organization

## ✅ Conclusion

The 4:1 multiplexer was successfully designed using synthesizable Verilog HDL and verified using a self-checking testbench. The simulation confirms that the output correctly follows the input selected by the two select lines.
