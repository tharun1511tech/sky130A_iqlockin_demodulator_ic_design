# Dual-Phase (I/Q) Lock-In Amplifier Demodulator Core IC (SKY130A)

A mixed-signal **Dual-Phase (I/Q) Lock-In Demodulator Core** integrated circuit designed in the **SkyWater 130nm (`sky130A`)** process using open-source EDA tools (**Xschem**, **Ngspice**, **Magic VLSI**, and **Netgen**).

The IC performs synchronous quadrature demodulation of a small AC input signal (`VIN_AC`) around a `0.9 V` virtual-ground reference (`VREF`) on a `1.8 V` supply (`VDD`), producing both **In-Phase (`I_OUT`)** and **Quadrature (`Q_OUT`)** DC outputs proportional to amplitude and phase.

---

## Applications of an I/Q Lock-In Demodulator IC

Lock-in demodulators are used wherever weak, narrowband AC sensor signals are buried in `1/f` flicker noise, thermal noise, or ambient interference:

* **Optical & Photonic Sensing:** Photodiode / LiDAR / optical chopper receivers (recovering modulated light signals in ambient daylight).
* **Biomedical & Bio-Impedance Spectroscopy (BIS):** Wearable ECG/PPG front-ends, glucose/biosensor impedance bridges, and electrical impedance tomography.
* **MEMS & Physical Sensors:** Capacitive accelerometers, gyroscopes, Coriolis flow meters, and AC Wheatstone strain-gauge bridges.
* **Impedance & LCR Measurement:** Simultaneous real (`I`) and imaginary (`Q`) impedance extraction for electrochemical sensors and material characterization.
* **Scientific Instrumentation:** Hall-effect sensors, lock-in thermography, and low-noise lab front-ends.

---

## System Architecture

The top-level core (`iq_lockin_core`) integrates three sub-blocks plus a matched poly-resistor inverter network:

### 1. Inverting Unity-Gain Amplifier (`opamp` + `XRin` / `XRfb`)
* **Op-Amp Topology:** Two-stage Miller-compensated operational amplifier (`5x` `pfet_01v8`, `3x` `nfet_01v8`, `sky130_fd_pr__res_high_po_0p69` compensation resistor `L = 0.69 µm`, and `sky130_fd_pr__cap_mim_m3_1` `22.4 × 22.4 µm` MiM capacitor).
* **Matched Resistors:** `XRin` and `XRfb` (`sky130_fd_pr__res_high_po_0p69`, `L = 6.9 µm`) form a unity-gain inverting stage around `VREF`, generating the complementary signal `vinv = 2·VREF − VIN_AC`.

### 2. Quadrature Clock Generator (`quad_clk`)
* **Topology:** Divide-by-4 Johnson counter implemented with `sky130_fd_sc_hd` standard cells (`1x clkbuf_2`, `2x dfrtp_1` flip-flops, `2x inv_2` inverters).
* **Function:** Divides `CLK_4X` by 4 (with active-low reset `RST_N`) to generate four 90°-phase-shifted 50% duty-cycle clocks: **`q0`**, **`q90`**, **`q180`**, and **`q270`**.

### 3. 4× Low-Vt Transmission Gate Mixer (`tg_lvt`)
* **Devices:** Complementary `nfet_01v8_lvt` (`W = 4 µm, L = 0.35 µm`) and `pfet_01v8_lvt` (`W = 12 µm, L = 0.35 µm`) switches for low on-resistance across the full signal swing.
* **Switching Action:**
  * **I-Channel (`I_OUT`):** `Xsw1` passes `VIN_AC` during `q0`; `Xsw2` passes `vinv` during `q180`.
  * **Q-Channel (`Q_OUT`):** `Xsw3` passes `VIN_AC` during `q90`; `Xsw4` passes `vinv` during `q270`.

---

## Pinout (`iq_lockin_core`)

| Pin | Direction | Description |
| :--- | :---: | :--- |
| `VIN_AC` | Input | Modulated AC input signal (centered at `VREF`) |
| `VREF` | Input | Mid-rail analog reference / virtual ground (`0.9 V`) |
| `IBIAS` | Input | Op-amp bias current input |
| `CLK_4X` | Input | 4× reference clock input |
| `RST_N` | Input | Active-low reset for quadrature clock divider |
| `I_OUT` | Output | In-phase (`0° / 180°`) demodulated output |
| `Q_OUT` | Output | Quadrature (`90° / 270°`) demodulated output |
| `VDD` | Power | `1.8 V` supply rail |
| `VSS` | Ground | `0 V` ground / substrate rail |

---

## Verification & Physical Design Status

| Block / Level | Schematic (`Xschem` + `Ngspice`) | Layout DRC (`Magic`) | LVS (`Netgen`) |
| :--- | :---: | :---: | :---: |
| `tg_lvt` | Verified | **0 errors** | **Passed** (`Circuits match uniquely.`) |
| `opamp` | Verified | **0 errors** | **Passed** (`Circuits match uniquely.`) |
| `quad_clk` | Verified | **0 errors** | **Passed** (`Circuits match uniquely.`) |
| `iq_lockin_core` (Top) | Verified (incl. PVT & Monte Carlo) | **0 errors** | **Passed** (`Circuits match uniquely.`) |

---

## Repository Structure

```text
.
├── xschem/
│   ├── Hierarchical schematics (.sch)
│   └── Symbols (.sym)
│
├── mag/
│   ├── Magic VLSI layouts (.mag)
│   └── LVS automation scripts (.sh)
│
└── lvs/
    └── Netgen LVS comparison reports (.rpt)
```

---

## Tools & PDK

- **PDK:** SkyWater 130nm (`sky130A`) via `iic-osic-tools`
- **Schematic Capture:** Xschem
- **Circuit Simulation:** Ngspice
- **Physical Layout & DRC:** Magic VLSI (`8.3`)
- **Layout vs. Schematic (LVS):** Netgen (`1.5`)
