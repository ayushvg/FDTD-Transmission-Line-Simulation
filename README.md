# Reflections on a 10 m transmission line

`MATLAB` · `FDTD` · `Computational electromagnetics`

A Gaussian voltage pulse travels down a line. What comes back depends on the load. The plots show the same ideal line with different terminations. Compare the sign of the blue voltage trace with the red current trace.

| Short circuit | Open circuit |
| --- | --- |
| ![Negative reflected voltage for a short](assets/lossless-short.png) | ![Positive reflected voltage for an open load](assets/lossless-open.png) |

[Project report](AWP.pdf) · [Lossless model](lossless_new.m) · [Lossy model](lossy.m)

## Reproduce the experiment

1. Extract the repository and open its folder in desktop MATLAB. Save your work first. Both scripts clear variables and close figures.
2. Run `lossless_new` in the Command Window. Keep the figure visible while MATLAB captures frames with `getframe` and writes `lossless_wave.avi`.
3. Rename the output before repeating. In a working copy, set `load_type` to `'open'` or `'matched'` and repeat. Both scripts start with `'short'`.
4. Run `lossy` to create `lossy_wave.avi`. Compare pulse amplitudes at equivalent physical times because the grids and pulse widths differ.

## Six reference frames

These images come from Figures 3–8 in the report. The ideal voltage reflection coefficient is $\Gamma_V=(Z_L-Z_0)/(Z_L+Z_0)$.

| Termination | Ideal voltage reflection | Lossless | Lossy |
| --- | --- | --- | --- |
| Short | −1, inverted | [Frame](assets/lossless-short.png) | [Frame](assets/lossy-short.png) |
| Open | +1, same polarity | [Frame](assets/lossless-open.png) | [Frame](assets/lossy-open.png) |
| Matched | 0, no ideal return | [Frame](assets/lossless-matched.png) | [Frame](assets/lossy-matched.png) |

## Numerical model

The finite-difference time-domain method updates current between adjacent voltage nodes, then updates interior voltages using the new currents. The transmission line equations are

$$
\frac{\partial V}{\partial z}=-L\frac{\partial I}{\partial t}-RI,\qquad
\frac{\partial I}{\partial z}=-C\frac{\partial V}{\partial t}-GV.
$$

Both models use 550 nH/m and 100 pF/m. For the ideal line, $Z_0=\sqrt{L/C}\approx74.2$ Ω and $v_p=1/\sqrt{LC}$. One transit takes about 74 ns. The Courant number $v_p\Delta t/\Delta z$ controls the time step.

| Model | R and G per metre | Grid step | Courant number | Steps |
| --- | --- | ---: | ---: | ---: |
| Lossless | Both zero | 0.02 m | 1.00 | 800 |
| Lossy | 5 Ω and 0.001 S | 0.04 m | 0.99 | 600 |

## Limits and next check

Both scripts use the same nominal resistive match. A discrete boundary can leave residual reflections, especially on a lossy line. The imposed source voltage also affects returning waves. A useful next check is to measure reflected amplitude at a fixed probe across several grid spacings.

The MATLAB files reproduce Listings 1 and 2 from the report with PDF formatting corrected. Figures come from the report. Video export has not been independently verified.

## Project team

Assir Thota, Ayush Vaibhav Gond, Parth Sidhu, Shreya Mohanty and Srijan Gupta · Gati Shakti Vishwavidyalaya
