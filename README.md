# FDTD transmission line simulation

[Read the original project report](AWP.pdf)

Compare voltage and current pulses on a 10 m transmission line. The two MATLAB scripts reproduce Listings 1 and 2 from the AWP report with PDF spacing, quotes and scientific notation restored.

| Run in MATLAB | Model | Grid spacing | Steps | Output |
| --- | --- | --- | --- | --- |
| `lossless_new` | Ideal line | 0.02 m | 800 | lossless_wave.avi |
| `lossy` | R = 5 ohm/m, G = 0.001 S/m | 0.04 m | 600 | lossy_wave.avi |

## Run a comparison

1. Open this folder in desktop MATLAB. Save any workspace data first. Each script clears variables and closes figures.
2. Run one script at a time. Keep the figure visible during video capture. Each run writes an AVI file in the working folder. Rename it before another run to keep it.
3. Change `load_type` from `'short'` to `'open'` or `'matched'` and repeat. Compare the polarity of the returning voltage pulse. A short inverts the reflection and an open preserves its polarity.

Both models use 550 nH/m and 100 pF/m. Compare at equal physical times because the time steps differ. The matched boundary follows the report's discrete approximation. Some residual reflection is possible.

The scripts passed static MATLAB lint checks. Runtime and video capture have not been verified in MATLAB.
