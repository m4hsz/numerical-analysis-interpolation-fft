# Numerical Analysis — Trajectory Interpolation, Radix-3 FFT & Phase Vocoder

Computational Project (Part I) for **Análise Numérica** (*Numerical Analysis*), 3rd Year · Semester 1 (2026/2027), BSc in Applied Mathematics and Computation (LMAC), Instituto Superior Técnico (IST), University of Lisbon.  
**Project grade: 19.07 / 20.**

> **Status note:** Course from Fall 2026 / Jan 2027 semester. Full report (`report/AN_Parte_1.pdf`) is written in Portuguese; methodology and quantitative results are summarized here in English.

## Course Context
*Análise Numérica* covers the mathematical theory, implementation, stability, and error analysis of core numerical algorithms for continuous problems (polynomial/spline interpolation, Fourier transforms, quadrature, and differential equations).

## Part 1 — Car Trajectory Interpolation & Curvature Stability
Compared degree-15 global **Hermite interpolation** (Newton divided differences with repeated nodes) against a manually implemented **natural cubic spline** over 8 equidistant nodes ($t \in [0, 7]$, $x(t) = 2t$) within a safety corridor $y_r \pm 0.75$:

- **Implementations:** `hermite_newton`, `avaliar_newton`, `difdiv`, `Implementacao_splines`, and `curvatura` (computing $\kappa(t) = \frac{2|y''(t)|}{(4 + y'(t)^2)^{3/2}}$).
- **Validation:** Hermite node/derivative residuals on the order of $10^{-12}$; manual cubic spline matched MATLAB's `spline`/`ppval` on a 7,001-point mesh to $\|s - \text{pp}\|_\infty = 1.776 \times 10^{-15}$ and $\|s - \text{pp}\|_2 = 8.075 \times 10^{-16}$.
- **Key results:**
  - Max deviation from piecewise-linear reference $y_r$: **Hermite $D_H = 4.84764$** ($t = 6.68$, exiting the corridor near both ends due to the Runge phenomenon) vs. **Cubic Spline $D_S \approx 0.3109$** (over 15× smaller).
  - Peak absolute curvature: **Hermite $\kappa_{\max} = 126.9379$** ($t = 6.995$) vs. **Cubic Spline $\kappa_{\max} = 0.9867$** ($t = 2.860$) — over 128× lower.
  - **Perturbation sensitivity** (perturbing the 5th data point at $t = 4$ to $y = 2.0513$): Hermite propagated a global change of $\|\tilde{H}-H\|_\infty = 2.073$ peaking far away at $t = 0.325$, whereas the cubic spline stayed localized at $\|\tilde{S}-S\|_\infty = 0.5$ right at $t = 4$.

## Part 2 — Audio Denoising, Phase Vocoder & Fast Trigonometric Interpolation
Processed a piano rehearsal recording sampled at $f_s = 44{,}100\text{ Hz}$ of length $N = 531{,}441 = 3^{12}$:

- **Recursive Radix-3 Cooley–Tukey FFT & Denoising:** Adapted decimation-in-time FFT from radix-2 to radix-3 (`FFT-base3`, `FFT-base3inv`) achieving $O(N \log N)$ complexity instead of $O(N^2)$. Used `sinalizador`, `findM`, and `silenciador` to zero frequency components below $M = 0.0025 \max_k \sqrt{c_k^2 + b_k^2}$, deferring the $1/N$ scaling until after the inverse transform to limit rounding loss.
- **Phase Vocoder (4.1× Time-Scale Modification):** Implemented analysis (Hann window, DFT matrix $U$, window size $N = 2039$), phase-difference unwrapping/accumulation, and overlap-add resynthesis to speed up audio 4.1× without pitch shifting. Proved conjugate symmetry preservation ensuring real-valued time-domain outputs.
- **Fast Trigonometric Interpolation ($K = 6$ refined mesh):** Reformulated sub-sample evaluation via frequency-shifted inverse FFTs (radix-3 for the original signal and radix-2 for the $2^{17}$-sample accelerated output), reducing estimated memory from **~4,000 GB** (naive direct sum) to running comfortably within **4 GB**.

## How to Run
1. Requires **MATLAB** `[version, e.g. R2024b]`.
2. Open and run `[src/main_parte1.m or LiveScript]` for Part 1 and `[src/main_parte2.m]` for Part 2.

## Collaboration
Group project (4 LMAC students). My contributions: `[list your specific parts/functions]`. *(Add teammates' names with permission.)*
