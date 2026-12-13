
# A 28-nm CMOS Phase Detector with Pulse-Amplitude-Based Fine Phase Detection

## Submission Information
- **Manuscript Title:** A 28-nm CMOS Phase Detector with Pulse-Amplitude-Based Fine Phase Detection
- **Submission ID:** 11261
- **Authors:** 
  - Eder Esteban-Reyes, Instituto Nacional de Astrofísica, Óptica y Electrónica, Puebla, Mexico
  - Guillermo Espinosa Flores-Verdad, Instituto Nacional de Astrofísica, Óptica y Electrónica, Puebla, Mexico

## Overview
This repository provides the simulation datasets (.csv) and MATLAB post-processing scripts (.m) required to reproduce the quantitative results and plots reported in the paper.

## Repository Structure and File Description
- plotEdition.m: Utility function used across all plotting scripts to format figure axes, typography, line styles, and legends for publication-quality visualization.

## Repository Structure and File Description
- `plotEdition.m`: Utility function used across all plotting scripts to format figure axes, typography, line styles, and legends for publication-quality visualization.
- `plotEditionHisto.m`: Utility function used across all Monte Carlo plotting scripts to format figure axes, typography, line styles, and legends for publication-quality visualization.
- 
- `fig04/`: Contains `fig04.csv` (post-layout transient simulation waveforms of the proposed PD for $\Delta t = 80\text{ ps}$, $0$, and $-80\text{ ps}$), `fig04.m` (plots $CK_{ref}$, $CK_{out}$, $\overline{UP}_R$, and $DN_R$), and `fig04.txt` (configuration file defining axis labels, tick positions/labels, figure dimensions, and styling parameters in structure `s`).
- `fig05/`: Contains `fig05.csv` (post-layout transient simulation data near zero phase difference at $\Delta t = 1\text{ ps}$), `fig05.m` (plots $CK_{ref}$, $CK_{out}$, internal dynamic node $x$, and the attenuated $\overline{UP}$ pulse), and `fig05.txt` (configuration file defining axis labels, tick positions/labels, figure dimensions, and styling parameters in structure `s`).
- `fig06/`: Contains `fig06.csv` (parametric transient simulation dataset for small phase differences $|\Delta t|$ from $0$ to $5\text{ ps}$), `fig06.m` (plots the pulse-amplitude modulation of $\overline{UP}$ and $DN$ for positive and negative phase offsets), and `fig06.txt` (configuration file defining axis labels, tick positions/labels, legends, figure dimensions, and styling parameters in structure `s`).
- `fig07/`: Contains `fig07.csv` (1000-run post-layout Monte Carlo dataset of minimum output pulse amplitudes at $\Delta t = 0\text{ ps}$), `fig07.m` (generates Gaussian-fitted histograms and computes mean $\mu$ and standard deviation $\sigma$ for $\overline{UP}$ and $DN$ across rising and falling paths), and `fig07.txt` (configuration file defining axis labels, tick positions/labels, annotations, figure dimensions, and styling parameters in structure `s`).
- `fig09/`: Contains `fig09.csv` (post-layout average charge-pump current $I_{\text{avg}}$ across 24 PVT corners over $[-\pi, \pi]\text{ rad}$), `fig09.m` (plots the transfer characteristic with near-zero inset and computes piecewise linear $K_{PD/CP}$ gains for $|\Delta\phi| \le 0.005\pi\text{ rad}$ and $|\Delta\phi| > 0.005\pi\text{ rad}$), and `fig09.txt` (configuration file defining axis labels, tick positions/labels, figure dimensions, and styling parameters in structure `s`).
- `fig10/`: Contains `fig10.csv` (closed-loop $1.25\text{ GHz}$ DLL settling simulation data at schematic level), `fig10.m` (compares transient phase-error convergence and steady-state error for single-edge, dual-edge, conventional PFD, and reference [16], including near-lock inset), and `fig10.txt` (configuration file defining axis labels, tick positions/labels, legends, figure dimensions, and styling parameters in structure `s`).
- `fig11/`: Contains `fig11.csv` (closed-loop DLL transient locking waveforms for the dual-edge PD and charge pump), `fig11.m` (plots $DN_R$, $DN_F$, and the charge-pump output current $I_{CP}$ during acquisition and lock), and `fig11.txt` (configuration file defining axis labels, tick positions/labels, legends, figure dimensions, and styling parameters in structure `s`).
- `fig12/`: Contains `fig12.csv` (1000-run Monte Carlo dataset of steady-state static phase errors for rising $\phi_{e,r}$ and falling $\phi_{e,f}$ edges), `fig12.m` (generates Gaussian-fitted histograms comparing single-ended and pseudo-differential implementations), and `fig12.txt` (configuration file defining axis labels, tick positions/labels, annotations, figure dimensions, and styling parameters in structure `s`).
- `fig13/`: Contains `fig13.csv` (steady-state charge-pump residual current frequency spectrum $|I_{CP}|$ at schematic level), `fig13.m` (plots the spectral harmonics from DC to $6.25\text{ GHz}$ comparing single-edge, dual-edge, conventional PFD, and reference [16]), and `fig13.txt` (configuration file defining axis labels, tick positions/labels, annotations, legends, figure dimensions, and styling parameters in structure `s`).
- `fig14/`: Contains `fig14.csv` (static phase error dataset across complementary-clock skew $\Delta t_{\text{skew}}$ from $-5\text{ ps}$ to $+5\text{ ps}$), `fig14.m` (plots rising and falling static phase errors versus $\Delta t_{\text{skew}}$), and `fig14.txt` (configuration file defining axis labels, tick positions/labels, legends, figure dimensions, and styling parameters in structure `s`).

## How to Run
1. Clone or download this repository.
2. Open MATLAB (R2020a or later recommended) and navigate to the folder of the desired figure (e.g., `fig09/`).
3. Run the corresponding `.m` script (e.g., `run('fig09.m')`). All paths are relative and no external toolboxes or third-party dependencies are required.

## Note on Figure Post-Processing and Foundry PDK Files
- **Final Figure Layout:** The MATLAB scripts generate the underlying data plots and compute all numerical metrics reported in the paper. Final layout assembly, callout annotations, and inset compositions were performed in Microsoft PowerPoint.
- **Foundry PDK Files:** Transistor-level schematics, netlists, and physical layout files (Figs. 3, 8, and 15) are omitted in compliance with the foundry non-disclosure agreement (NDA) for the UMC 28-nm CMOS process.
