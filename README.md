# ✅ AXI4-Lite Bus Interface Verification (SystemVerilog + Assertions)

This project implements a **SystemVerilog verification environment** for an **AXI4-Lite bus interface**, featuring protocol-level assertions, coverage metrics, and randomized transaction generation.

## 🧠 Overview
- Implements a simplified **AXI4-Lite Slave** (DUT)
- Verifies protocol compliance with **SystemVerilog Assertions (SVA)**
- Uses **functional coverage** for address and response validation
- Includes a modular **UVM-style testbench** for automated stimulus

## 📂 Structure
```
axi4lite-verification-sva/
├── src/
│   ├── axi4lite_slave.sv
│   ├── axi4lite_assertions.sv
│   └── tb_axi4lite_top.sv
```

## 🛠 How to Run
1. Open **ModelSim**, **QuestaSim**, or **Vivado Simulator**.
2. Compile all files in `src/`.
3. Run simulation:
   ```tcl
   vsim work.tb_axi4lite_top
   run -all
   ```
4. Check the console for assertion pass/fail messages.

## 🧩 Key Features
- Protocol handshaking checks for AW/W/AR/R/B channels
- Randomized read/write transactions
- Coverage collection for addresses and responses
- Assertions for timing and sequencing verification

## 🧰 Tools & Skills
**SystemVerilog · Assertions (SVA) · AXI Protocol · Functional Coverage · Verification**

## 👤 Author
**Jeevana Bhumireddy**
_M.S. in Electrical and Computer Engineering_
**New York University**

## 📜 License
MIT License — open for educational and research use.
