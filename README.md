# PMSM Field-Oriented Control (FOC) — MATLAB/Simulink

Simulation and implementation of a closed-loop **Field-Oriented Control (FOC)** architecture for a Permanent Magnet Synchronous Motor (PMSM) using **MATLAB and Simulink**.

---

## Overview
Field-Oriented Control (vector control) enables independent control of magnetic flux and electromagnetic torque in a PMSM—similar to a separately excited DC machine—by transforming three-phase stator currents into a synchronously rotating **d–q reference frame**. This repository contains the complete Simulink control model, motor parameter initialization script, and architecture/simulation visuals.

## Control Architecture
```mermaid
flowchart LR
    A[Speed Reference<br/>ω*] --> B[Speed PI<br/>Controller]
    B --> C[Current PI<br/>id* = 0, iq*]
    C --> D[Inverse Park &<br/>SVPWM / Inverter]
    D --> E[PMSM Plant<br/>Model]
    E --> F[Clarke & Park<br/>Transforms]
    F --> C
