# PMSM Field-Oriented Control (FOC) — MATLAB/Simulink

Closed-loop **Field-Oriented Control (FOC)** architecture for a three-phase **Permanent Magnet Synchronous Motor (PMSM)** implemented and simulated in **MATLAB and Simulink**.

---

## 1. Project Overview & Objectives
Field-Oriented Control (vector control) decouples the stator current of a PMSM into two orthogonal components in a synchronously rotating **d–q reference frame**:
- **d-axis current (`i_d`):** controls magnetic flux (held at `i_d* = 0` for constant-torque, below-base-speed operation of a surface-mounted PMSM).
- **q-axis current (`i_q`):** directly controls electromagnetic torque (`T_e`).

**Key Objectives:**
- Achieve fast, independent tracking of rotor speed (`ω`) and electromagnetic torque (`T_e`) under dynamic reference and load changes.
- Eliminate steady-state speed and current errors using cascaded PI control loops.
- Provide a clean, modular Simulink architecture paired with a standalone MATLAB initialization script.

---

## 2. Control Architecture (With Speed & Current Feedback)

```mermaid
flowchart LR
    A["Speed Reference<br/>ω*"] --> B["Speed Error<br/>(ω* − ω)"]
    B --> C["Speed PI<br/>Controller"]
    C --> D["Current PI<br/>(i_d* = 0, i_q*)"]
    D --> E["Inverse Park &<br/>SVPWM / Inverter"]
    E --> F["PMSM Plant<br/>Model"]
    F -->|"i_a, i_b, i_c"| G["Clarke & Park<br/>Transforms"]
    G -->|"i_d, i_q"| D
    F -->|"Rotor Speed (ω)"| B
    F -->|"Rotor Angle (θ_e)"| G
    F -.->|"Rotor Angle (θ_e)"| E
