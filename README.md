# Modeling Pakistan's Water Crisis using RK4

A coupled system of ordinary differential equations for Pakistan's population and available water, solved numerically with the fourth-order Runge–Kutta (RK4) method in MATLAB.

**Authors:** Muqaddas Jameel (first author), Ayesha Eman

Poster presented at the Department of Mathematics, Quaid-i-Azam University, Islamabad (Dec 2025).

## Model

$$\frac{dP}{dt} = rP, \qquad \frac{dW}{dt} = R - cP - sW$$

| Symbol | Meaning | Value |
|---|---|---|
| P | Population | 255.2 million (2025) |
| W | Available water (m³) | 250 × 10⁹ (2025) |
| r | Population growth rate (per year) | 0.015 |
| R | Annual renewable water inflow (m³/year) | 250 × 10⁹ |
| c | Water use per person (m³/person/year) | 950 |
| s | Loss rate of available water (per year) | 0.005 |

Per-capita availability is q = W/P. The code finds the year in which q falls to **500 m³ per person**, the threshold for absolute water scarcity.

## Result

With these parameters and step size h = 0.1, per-capita availability reaches 500 m³ in **2034**.

## How to run

Open `water_crisis_rk4.m` in MATLAB and click **Run**. The script prints the scarcity year and saves the plot as `water_crisis_plot.png`.
