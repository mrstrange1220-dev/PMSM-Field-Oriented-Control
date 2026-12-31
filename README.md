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

### Part 2 (Sections 3 through 7 — paste right underneath Part 1)
```markdown
---

## 3. Repository Structure
PMSM-Field-Oriented-Control/
- simulink model/
  - foc_pmsm_final.slx        # Complete closed-loop PMSM FOC Simulink model
- matlab script/
  - practice_parameter.m      # Motor, inverter, and controller parameter script
- images/                     # Simulink model and simulation waveform screenshots
- LICENSE                     # MIT License
- .gitignore                  # Excludes Simulink cache (*.slxc) and temp files
- README.md

---

## 4. Mathematical Formulation & Control Blocks

### 4.1 PMSM Model in the Rotating (d–q) Frame
In the rotor-flux-oriented reference frame:
- `v_d = R_s · i_d + L_d · (di_d/dt) − ω_e · L_q · i_q`
- `v_q = R_s · i_q + L_q · (di_q/dt) + ω_e · (L_d · i_d + λ_m)`
- `T_e = (3/2) · p · [ λ_m · i_q + (L_d − L_q) · i_d · i_q ]`

For a surface-mounted PMSM (`L_d = L_q`), holding `i_d* = 0` simplifies torque directly to:
- `T_e = (3/2) · p · λ_m · i_q`

*(where `R_s` is stator resistance, `L_d / L_q` are d–q inductances, `λ_m` is permanent-magnet flux linkage, `p` is pole pairs, and `ω_e` is electrical angular speed.)*

### 4.2 Clarke Transformation (`abc → αβ`)
Converts balanced three-phase stator currents into two orthogonal stationary-frame components:
- `i_α = i_a`
- `i_β = (1 / √3) · (i_a + 2·i_b)`

### 4.3 Park Transformation (`αβ → dq`)
Projects the stationary `αβ` currents onto the rotor-synchronized `dq` frame using electrical rotor angle `θ_e`:
- `i_d =  i_α · cos(θ_e) + i_β · sin(θ_e)`
- `i_q = −i_α · sin(θ_e) + i_β · cos(θ_e)`

### 4.4 Inverse Park & Clarke Transformations (`dq → αβ → abc`)
Reconstructs stationary voltage commands from the PI current controller outputs (`v_d*`, `v_q*`):
- `v_α = v_d* · cos(θ_e) − v_q* · sin(θ_e)`
- `v_β = v_d* · sin(θ_e) + v_q* · cos(θ_e)`

### 4.5 Cascaded PI Control Loops
- **Outer Speed Loop:** Compares reference speed (`ω*`) against measured rotor speed (`ω`) fed back from the PMSM plant. A PI regulator converts the speed error into the torque-producing current reference (`i_q*`).
- **Inner Current Loop:** Two independent PI regulators track `i_d* = 0` and `i_q*` using feedback `i_d` and `i_q` from the Clarke/Park block, outputting `v_d*` and `v_q*`.

### 4.6 Inverter & Modulation Stage
Converts the stationary/three-phase voltage references into gate pulses driving the three-phase inverter connected to the PMSM stator terminals.

---

## 5. How to Run the Simulation
1. Clone or download this repository.
2. Open **MATLAB** and set the current folder to the repository root.
3. Run the parameter script to populate the workspace: `run('matlab script/practice_parameter.m')`
4. Open the Simulink model: `open('simulink model/foc_pmsm_final.slx')`
5. Click **Run** and inspect the speed response, electromagnetic torque, `i_d / i_q` tracking, and three-phase currents (`i_abc`) in the scopes.

---

## 6. Simulation Results & Architecture Visuals
Screenshots of the Simulink block diagram and output waveforms are stored in the [`images/`](images/) folder.

*(To display an image directly here, add a line using its exact filename, for example: `![Simulink Architecture](images/simulink_model.png)`)*

---

## 7. License
This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.
