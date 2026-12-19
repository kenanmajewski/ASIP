# Aeronautical Systems Integration Project (ASIP)

MATLAB labs on signal processing, digital filtering and state estimation.

| Lab | Laboratory Instructions |
| --- | --- |
| 1 | [MATLAB Basics](sessions/session1/session1.pdf) |
| 2 | [Signal Generation](sessions/session2/session2.pdf) |
| 3 | [Spectral and Time-Frequency Analysis](sessions/session3/session3.pdf) |
| 4 | [Digital Filtering](sessions/session4/session4.pdf) |
| 5 | [State Estimation](sessions/session5/session5.pdf) |
| 6 | [Extended Kalman Filter](sessions/session6/session6.pdf) |

[MATLAB scripts](src/) · [Midterm](exercises/midterm.pdf) · [Final project topics](projects/projects/projects.pdf)

## Run an example

From the repository root in MATLAB:

```matlab
run('src/session1/simple_plot.m')
```

Some scripts require the Signal Processing Toolbox.

## Rebuild the PDFs

Run `make build` with `pdflatex` installed. Use `make clean` to remove temporary files.
