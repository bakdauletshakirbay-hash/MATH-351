# MATH 351 — Numerical Methods with Applications

Exam and quiz questions typeset in LaTeX. In every file the questions come first and
**full worked solutions are at the end**, so you can solve the problems first and then check.

## Final exam prediction (Fall 2026)

Mock finals and a topic-by-topic practice set, based on what repeated on past finals:
see [`final-prediction/`](final-prediction/README.md).

| Document | PDF |
|---|---|
| Mock Final A | [PDF](pdf/final-prediction-mock-final-A.pdf) |
| Mock Final B | [PDF](pdf/final-prediction-mock-final-B.pdf) |
| Practice problems by topic | [PDF](pdf/final-prediction-practice-by-topic.pdf) |

## Contents

| Document | LaTeX source | PDF |
|---|---|---|
| Fall 2026 — Quizzes 1–4 | [`fall-2026/quizzes.tex`](fall-2026/quizzes.tex) | [PDF](pdf/fall-2026-quizzes.pdf) |
| Fall 2026 — Midterm (2 Oct 2026) | [`fall-2026/midterm.tex`](fall-2026/midterm.tex) | [PDF](pdf/fall-2026-midterm.pdf) |
| Spring 2025 — Final | [`past-exams/spring-2025-final.tex`](past-exams/spring-2025-final.tex) | [PDF](pdf/past-exams-spring-2025-final.pdf) |
| Spring 2025 — Midterm | [`past-exams/spring-2025-midterm.tex`](past-exams/spring-2025-midterm.tex) | [PDF](pdf/past-exams-spring-2025-midterm.pdf) |
| Fall 2024 — Midterm | [`past-exams/fall-2024-midterm.tex`](past-exams/fall-2024-midterm.tex) | [PDF](pdf/past-exams-fall-2024-midterm.pdf) |
| Fall 2022 — Final | [`past-exams/fall-2022-final.tex`](past-exams/fall-2022-final.tex) | [PDF](pdf/past-exams-fall-2022-final.pdf) |

`originals/` holds the original PDFs that contain no personal information.

## Topics covered

- Number systems, floating point, absolute/relative error, rounding vs. chopping
- Root finding: bisection, fixed-point iteration, Newton, secant, false position; order of convergence, multiple roots
- Interpolation: Lagrange (and error bound), Newton forward differences, natural and clamped cubic splines
- Numerical differentiation, Richardson extrapolation
- Quadrature: trapezoidal, Simpson, Romberg, Gaussian, adaptive, custom rules, 2-D midpoint
- ODEs: Euler, RK4, Adams–Bashforth, systems / reduction of order

## Corrections to circulated keys

While solving, a few problems in the older materials turned out to have issues:

- **Spring 2025 Final, Q3** — the circulated key says C, but one Euler step with h = 0.1 gives
  x(0.1) = 2.4, y(0.1) = 0, i.e. **B**.
- **Spring 2025 Final, Q7** — the spline is called *natural*, but S₁''(2) = 24 ≠ 0. The answer
  (a = 6, b = 3, c = 2) uses only the continuity conditions at x = 1.
- **Spring 2025 Midterm, Q3** — key says B (I and II), but iteration II, x = arccos x, has
  |g'(p)| ≈ 1.48 > 1 at the fixed point, so it does not actually converge.

## Building

Requires a TeX distribution (`pdflatex`, packages `amsmath`, `enumitem`, `fancyhdr`, `hyperref`).

```bash
./build.sh
```
