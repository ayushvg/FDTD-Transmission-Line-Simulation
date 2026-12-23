# FDTD transmission line simulation

[Read the project report (AWP.pdf)](AWP.pdf)

This MATLAB project uses the finite-difference time-domain (FDTD) method to compare voltage and current propagation on lossless and lossy transmission lines.

## How to interpret the simulation

FDTD divides the line into short sections and updates voltage and current at alternating positions and time steps. Compare the waveform amplitude at successive positions to see how losses affect the travelling wave. Reflections also depend on the load at the end of the line.

## Files and reproducibility

The repository contains the report and this README. No standalone MATLAB script or live script is included, so there is no file to run directly in MATLAB from this checkout.
