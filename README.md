# UART Receiver (Verilog)

Oversampling UART receiver with mid-bit sampling, verified with a class-based SystemVerilog testbench plus SystemVerilog assertions.

<p align="center"><img src="uart_rx.svg" alt="Synthesized schematic" width="85%"></p>

## Features
- `CLKS_PER_BIT` parameter (default 5208 = 50 MHz / 9600 baud)
- Start-bit validation by re-sampling at mid-bit
- 8-bit data, LSB first, one stop bit
- `data_valid` one-cycle pulse with `data_out`

## Interface
| Signal | Dir | Width | Description |
|---|---|---|---|
| `clk` | in | 1 | System clock |
| `rst` | in | 1 | Active-high reset |
| `rx` | in | 1 | Serial input |
| `data_out` | out | 8 | Received byte |
| `data_valid` | out | 1 | Byte ready |

## Verification
Class-based SystemVerilog testbench: **generator → driver → DUT → monitor → scoreboard**, connected through an interface and mailboxes, wrapped in an environment class. The scoreboard compares DUT output against a reference model and reports pass/fail. `assertion.sv` adds an SVA check that `data_valid` only fires while `rx` is in the stop-bit (high) state.

## How to run
```bash
verilator --binary --timing --assert --top-module tb -Wno-fatal uart_rx.v uart_if.sv transaction.sv generator.sv driver.sv monitor.sv scoreboard.sv environment.sv assertion.sv tb.sv
./obj_dir/Vtb
```

## Files
```
assertion.sv
driver.sv
environment.sv
generator.sv
monitor.sv
scoreboard.sv
tb.sv
transaction.sv
uart_if.sv
uart_rx.svg
uart_rx.v
```

## Tools
Verilog / SystemVerilog · Verilator · Icarus Verilog · Yosys · GTKWave

---
Author: **Varun Prasad S** · [GitHub](https://github.com/VarunPrasad07) · [LinkedIn](https://www.linkedin.com/in/varunprasad07/)
