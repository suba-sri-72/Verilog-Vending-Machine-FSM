# Vending Machine FSM using Verilog HDL

## Project Overview
Designed a vending machine using Verilog HDL based on a Finite State Machine (FSM).

The vending machine accepts different coin values and dispenses the product when the accumulated amount reaches ₹15 or ₹20.

## Coin Encoding

| Coin Input | Value |
|---|---|
| 00 | No coin |
| 01 | ₹5 |
| 10 | ₹10 |
| 11 | ₹15 |

## FSM States

| State | Amount |
|---|---|
| S0 | ₹0 |
| S5 | ₹5 |
| S10 | ₹10 |
| S15 | ₹15 |
| S20 | ₹20 |

## Features
- FSM-based design
- Sequential and combinational logic
- Synchronous reset
- Multiple coin combinations
- Automatic dispense output at ₹15 or ₹20

## Test Scenarios
1. ₹5 + ₹10 = ₹15
2. ₹10 + ₹5 = ₹15
3. ₹10 + ₹10 = ₹20
4. ₹5 + ₹5 + ₹5 = ₹15
5. ₹5 + ₹15 = ₹20

## Tools Used
- Verilog HDL
- QuestaSim
- FSM Design

## Author
Suba Sri M<img width="671" height="601" alt="Screenshot 2026-12-15 191156" src="https://github.com/user-attachments/assets/f83aed9d-f12f-4f81-ac25-10b7a2bfe136" />
<img width="1832" height="348" alt="Screenshot 2026-12-15 191120" src="https://github.com/user-attachments/assets/18d5e41f-a870-4f8a-bd0e-fcb70caf60d7" />
