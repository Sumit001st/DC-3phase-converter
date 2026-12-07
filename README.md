# Three-Phase SPWM Inverter (MATLAB/Simulink)

A three-phase voltage source inverter modelled in MATLAB/Simulink (Simscape Electrical) and controlled using sinusoidal pulse width modulation (SPWM). The model converts a 48 V DC input into a balanced three-phase AC output feeding an R-L load, and is used to study how the modulation index affects the output voltage and current.

## Features

- Six-switch three-phase bridge using MOSFETs with anti-parallel diodes
- SPWM gate pulse generation: three 120°-shifted sine references compared against a common triangular carrier
- Complementary gate signals (NOT of the upper switch) for the lower switches in each leg
- Dead-time handling for shoot-through protection
- Gate drive gain (Vg) applied to the pulses
- Current and voltage measurement on each phase, with scopes for visualisation
- Easily tunable parameters via a single script

## Model Overview

| Block | Description |
|---|---|
| DC source | 48 V DC link |
| Inverter bridge | 6 MOSFETs (S1–S6) with body diodes |
| SPWM generator subsystem | 3 sine references vs. 1 triangular carrier, comparators, NOT gates, gain Vg |
| Dead-time subsystem | Delays the gate signals by `Nd` samples so both switches in a leg are not on together |
| Load | Balanced three-phase series R-L load |
| Measurements | Phase current sensors, phase voltage sensors, scopes |

Gate pulse mapping: S1/S4 (phase A), S3/S6 (phase B), S5/S2 (phase C).

## Parameters

All parameters are defined in `variables.m`:

| Parameter | Value | Description |
|---|---|---|
| `Vdc` | 48 V | DC link voltage |
| `R` | 10 Ω | Load resistance per phase |
| `L` | 10 mH | Load inductance per phase |
| `ma` | 0.8 | Modulation index |
| `fr` | 50 Hz | Reference (fundamental) frequency |
| `fc` | 1000 Hz | Carrier frequency |
| `mf` | 20 | Frequency modulation ratio (`fc/fr`) |
| `w` | 2π·fr | Reference angular frequency (rad/s) |
| `Ts` | 1 µs | Simulation sample time |
| `Tstop` | 0.2 s | Simulation stop time |
| `Vg` | 15 V | Gate drive voltage |
| `td` | 2 µs | Dead time |
| `Nd` | `round(td/Ts)` | Dead time in samples |

## Requirements

- MATLAB R2025a (or compatible)
- Simulink
- Simscape and Simscape Electrical

## How to Run

1. Clone the repository:
   ```bash
   git clone https://github.com/<your-username>/<repo-name>.git
   ```
2. Open MATLAB and set the repository folder as the current folder.
3. Run `variables.m` to load the parameters into the workspace.
4. Open `PhaseInverter_final.slx` and click **Run**.
5. Inspect the scopes for the gate pulses, sine/triangular waveforms, phase voltages and phase currents.

To explore different operating points, change `ma` in `variables.m` (e.g. 0.4, 0.8, 1.2) and re-run the simulation.

## Expected Results

- For `ma ≤ 1` (linear region), the fundamental output voltage scales linearly with `ma`, with harmonics clustered around multiples of `fc`.
- For `ma > 1` (overmodulation), the output voltage no longer increases linearly and low-order harmonics appear.
- The R-L load smooths the phase current, giving a near-sinusoidal current waveform at 50 Hz.

## Author

Sumit Kumar
