# ModelSim / QuestaSim Testbench Automation

An automated Tcl-based regression testing framework for digital RTL designs using ModelSim / QuestaSim. 

This tool automates the compilation of Verilog design modules, discovers top-level testbenches from compiler logs, executes batch-mode simulations, and parses log outputs to generate a concise pass/fail summary report.

---

## 📌 Project Overview

In digital design engineering, verifying hardware modules (like adders, ALUs, and multiplexers) requires executing multiple testbenches—a process known as **regression testing**. Manually compiling each file, running simulations, and checking logs for failures is time-consuming and error-prone.


## 📂 Repository Structure

```text
.
├── Code.tcl               # Main Tcl automation script
├── README.md              # Project documentation
└── src/                   # Source directory for Verilog design and testbench files
    ├── full_adder.v       # Hardware design module example
    ├── tb_full_adder.v    # Unit testbench example
    └── tb_alu.v           # Integration testbench example

```
---
## Author

- **Ahmed Khairat** – Electronics and Communication Engineer
- Main Track: Analog IC Design & EDA Automation
