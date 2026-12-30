---
title: "Salaga-RV"
date: 2022-05-01
summary: "Family of RV32I RISC-V processor cores (single-cycle Eka and 5-stage pipelined Jala) targeting bare-metal simulation."
tags:
  - RISC-V
  - RTL
  - SystemVerilog
  - Computer Architecture
github: "https://github.com/ndyashas/Salaga-RV"
aliases:
  - /projects/Salaga.html
---

## Salaga family of RISC-V Cores

The Salaga family of RISC-V processors supports the `rv32i` instruction set.

The purpose of this project is to implement what I learned in USC's EE356, EE457, and EE402 classes by [Prof. Marco Paolieri](https://qed.usc.edu/paolieri/), [Prof. Gandhi Puvvada](https://viterbi.usc.edu/directory/faculty/Puvvada/Gandhi), and [Prof. Bill Cheng](http://merlot.usc.edu/william/usc/) respectively.

I set out to build a stack capable of running a bare-metal ray-tracer program on my hardware cores, starting with:

- **Eka**: Single-cycle design.
- **Jala**: 5-stage pipelined design.

All cores share the same interface as shown below:

![Salaga core interface](/images/Salaga/Salaga-core-interface.jpg)

### Cores

#### Eka

[*Eka*](https://github.com/ndyashas/Salaga-RV/tree/main/RTL/CORES/Eka) is a single-cycle CPU. Implementing *Eka* was crucial for learning the RISC-V ISA and served as the starting point for implementing *Jala*.

![Eka schematic](/images/Salaga/Eka-schematic.jpg)

#### Jala

[*Jala*](https://github.com/ndyashas/Salaga-RV/tree/main/RTL/CORES/Jala) is a five-stage pipelined CPU. Implementing *Jala* was significantly eased by the design of *Eka*, with the basic skeletal architecture based on the Hennessy and Patterson design.

*Jala* is a late-branch design so the same ALU can be reused for branch resolution.

![Jala schematic](/images/Salaga/Jala-schematic.jpg)
