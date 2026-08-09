# 4-to-2 Encoder using Verilog

## Overview

This project implements a 4-to-2 binary encoder using Verilog HDL.

A 4-to-2 encoder converts one of four active input signals into a
2-bit binary output.

The design also includes a Valid output to indicate whether a valid
single input is active.

## Encoder Mapping

| Input | Output |
|-------|--------|
| 0001  | 00     |
| 0010  | 01     |
| 0100  | 10     |
| 1000  | 11     |

If no input is active, Valid = 0.

If more than one input is active, the input is considered invalid.

## Project Structure

```text
4-to-2-encoder-verilog/
│
├── src/
│   └── encoder_4to2.v
│
├── tb/
│   └── encoder_4to2_tb.v
│
├── simulation/
│   └── expected_output.txt
│
└── README.md