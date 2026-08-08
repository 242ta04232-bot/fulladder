# Full Adder Using Verilog

## Introduction

A Full Adder is a combinational digital circuit used to add three single-bit binary inputs.

The three inputs are:

* **A** – First input
* **B** – Second input
* **CIN** – Carry input

The two outputs are:

* **SUM** – Sum output
* **COUT** – Carry output

## Logic Equations

### Sum

```text
SUM = A XOR B XOR CIN
```

### Carry Output

```text
COUT = (A AND B) OR (B AND CIN) OR (A AND CIN)
```

## Truth Table

| A | B | CIN | SUM | COUT |
| - | - | --- | --- | ---- |
| 0 | 0 | 0   | 0   | 0    |
| 0 | 0 | 1   | 1   | 0    |
| 0 | 1 | 0   | 1   | 0    |
| 0 | 1 | 1   | 0   | 1    |
| 1 | 0 | 0   | 1   | 0    |
| 1 | 0 | 1   | 0   | 1    |
| 1 | 1 | 0   | 0   | 1    |
| 1 | 1 | 1   | 1   | 1    |

## Project Structure

```text
full-adder-verilog/
│
├── README.md
├── src/
│   └── full_adder.v
├── testbench/
│   └── full_adder_tb.v
└── simulation/
    └── waveform.vcd
```

## Verilog Implementation

```verilog
module full_adder (
    input  A,
    input  B,
    input  CIN,
    output SUM,
    output COUT
);

    assign SUM  = A ^ B ^ CIN;
    assign COUT = (A & B) | (B & CIN) | (A & CIN);

endmodule
```

## Testbench

The testbench tests all eight possible combinations of A, B, and CIN.

Expected output:

```text
A B CIN | SUM COUT
-----------------
0 0  0  |  0    0
0 0  1  |  1    0
0 1  0  |  1    0
0 1  1  |  0    1
1 0  0  |  1    0
1 0  1  |  0    1
1 1  0  |  0    1
1 1  1  |  1    1
```

## Simulation

This project can be simulated using Icarus Verilog and GTKWave.

### Step 1: Compile

```bash
iverilog -o full_adder_sim src/full_adder.v testbench/full_adder_tb.v
```

### Step 2: Run Simulation

```bash
vvp full_adder_sim
```

The simulation produces the output for all eight input combinations and generates a `waveform.vcd` file.

### Step 3: View Waveform

Open the generated waveform using GTKWave:

```bash
gtkwave simulation/waveform.vcd
```

## Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* GitHub

## Result

The Full Adder was successfully designed and simulated using Verilog HDL. All eight possible combinations of the input signals were tested.

The SUM and COUT outputs matched the expected Full Adder truth table.

## Conclusion

The Full Adder successfully performs binary addition using three input bits. The simulation verifies the correct SUM and COUT outputs for every possible combination of A, B, and CIN.
