# Aeronautical Systems Integration Project (ASIP)

An educational MATLAB-based course focusing on signal processing, digital filtering,
and state estimation. This project provides hands-on laboratory
exercises and comprehensive documentation for learning fundamental concepts in systems integration.

## Quick Start

### Prerequisites
- **MATLAB R2020b or later** with Signal Processing Toolbox
- **LaTeX distribution** (TeX Live, MiKTeX, or MacTeX) for building documentation
- **Make** utility for building documentation

### Setup
1. Clone the repository:
   ```bash
   git clone https://github.com/kenanmajewski/ASIP
   cd ASIP
   ```

2. Open MATLAB and set the path:
   ```matlab
   cd('path/to/ASIP/src')
   addpath(pwd)
   ```

3. Run a simple example:
   ```matlab
   % Generate and plot a sine wave
   run('src/session2/sine_wave.m')
   ```

## Project Structure

```
ASIP/
├── src/                          # MATLAB source code
├── sessions/                     # LaTeX documentation for each session
├── exercises/                    # Student exercises
├── figures/                      # Generated figures and diagrams
├── projects/                     # Final project documentation
└── Makefile                      # LaTeX build automation
```

## Getting Started

### Running MATLAB Scripts
Each session contains multiple MATLAB scripts demonstrating key concepts:

```matlab
% Example: Signal analysis
cd('src/session1')
simple_signal_analysis  % Analyze noisy sine wave
single_first_order_ODE  % Solve differential equations
```

### Building Documentation
The project uses LaTeX for documentation:

```bash
# Build all session documents
make build

# Build and view a specific session
make view sessions/session1

# Create archive of all PDFs
make zip

# Clean temporary files
make clean
```

### Available Make Targets
- `make build` - Compile all LaTeX documents
- `make view <dir>` - Build and open specific document
- `make zip` - Create PDF archive
- `make clean` - Remove temporary LaTeX files
- `make deepclean` - Remove all LaTeX artifacts
- `make distclean` - Remove all PDFs and artifacts

## Course Content

### Learning Objectives
Upon completion, students will be able to:
- Navigate MATLAB environment and perform basic operations
- Generate various signal types (sinusoidal, pulse, noise)
- Perform spectral analysis using FFT tools
- Implement digital filters for signal processing
- Understand state estimation and Kalman filtering
- Apply Kalman filters to dynamic systems

### Session Overview

| Session | Topic | Key Concepts | Duration |
|---------|-------|--------------|----------|
| 1 | MATLAB Basics | Environment, variables, plotting, scripts | 2h |
| 2 | Signal Generation | Waveforms, noise, sensor simulation | 2h |
| 3 | Spectral Analysis | FFT, frequency domain, power spectra | 2h |
| 4 | Digital Filtering | FIR/IIR filters, moving averages | 2h |
| 5 | State Estimation | Kalman filter basics, 1D estimation | 2h |
| 6 | Dynamic Systems | Kalman filter for multi-dimensional systems | 2h |
| 7 | Final Project | Practical assessment | 2h |
| 8 | Optional Redo | Reassessment opportunity | 1h |

### Recommended MATLAB Onramps
- **MATLAB Onramp** - Basic MATLAB operations and workflows
- **Signal Processing Onramp** - Practical signal processing techniques
- **Core Signal Processing Techniques** - Advanced methods and applications

## Building Documentation

### LaTeX Compilation
The project uses custom LaTeX styles for consistent formatting:

- **session_style.sty** - Main session documents
- **exercise_style.sty** - Student exercises
- **project_style.sty** - Project documentation

### Figure Integration
Figures are automatically generated from MATLAB scripts and integrated into LaTeX documents. Update figures by running the corresponding MATLAB scripts before rebuilding documentation.

### PDF Generation
```bash
# Build individual session
pdflatex -interaction=nonstopmode sessions/session1/session1.tex

# Or use Makefile for automated builds
make build
```
## Additional Resources

### MATLAB Documentation
- [MATLAB Official Documentation](https://www.mathworks.com/help/matlab/)
- [Signal Processing Toolbox](https://www.mathworks.com/products/signal.html)

### Recommended Textbooks
- "Digital Signal Processing using MATLAB" by Proakis & Ingle
- "Kalman Filtering: Theory and Practice" by Grewal & Andrews

