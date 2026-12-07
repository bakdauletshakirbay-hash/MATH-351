# Final Exam Prediction — Fall 2026

These are practice materials, **not** the real exam. They are built from what showed up
on the two past finals we have (Fall 2022, Spring 2025), the Fall 2026 quizzes, and the
Fall 2026 midterm. Every file has the questions first and full worked solutions at the end.
I checked every numerical answer with a script.

| File | What it is | PDF |
|---|---|---|
| [`mock-final-A.tex`](mock-final-A.tex) | Full mock exam: 8 MC + 5 problems + bonus | [PDF](../pdf/final-prediction-mock-final-A.pdf) |
| [`mock-final-B.tex`](mock-final-B.tex) | Second mock exam with different problems on the same topics | [PDF](../pdf/final-prediction-mock-final-B.pdf) |
| [`practice-by-topic.tex`](practice-by-topic.tex) | 29 extra problems sorted by topic (differentiation, integration, ODEs, pre-midterm review) | [PDF](../pdf/final-prediction-practice-by-topic.pdf) |

**How to use them:** do Mock A under time (about 2 h), check it, then review your weak topics
in the practice set, then do Mock B.

## Why these topics: what repeated on past finals

| Question type | Fall 2022 final | Spring 2025 final | Fall 2026 quizzes | Prediction |
|---|---|---|---|---|
| Convert a 2nd-order ODE to/from a 1st-order system | Q5 | Q2 | — | **very likely** |
| Euler's method (single ODE or system) | Q4, Q7 | Q3 | Quiz 4 Q2 | **very likely** |
| Simpson's rule vs RK4 for ∫e^{-x²} (same wording both years!) | Q8 | Q6 | — | **very likely** (answer: A) |
| Cubic spline: find a, b, c from the given other piece | Q9 | Q7 | Midterm Q8 | **very likely** |
| Table of distances → forward/backward/centered velocity + acceleration | Q10 | Q8 | — | **very likely** |
| Quadrature formula exact for degree ≤ 2 → find weights/node, then apply | Q13 | Q9 | — | **very likely** |
| Newton's method, one or more steps | Q12(d) | Q4 | Midterm Q9 | likely |
| Lagrange interpolation (basis polynomial or error) | — | Q1, Q5 | Midterm Q3 | likely |
| Richardson extrapolation | Q6 | — | Quiz 3 Q1 | likely |
| Composite Simpson + error bound + n needed | Q11 | — | — | likely |
| RK4 step | — | — | Quiz 4 Q4 | likely |
| Gaussian quadrature | — | — | Quiz 3 Q2 | likely (new this year) |
| Romberg integration | — | — | Quiz 3 Q4 | likely (new this year) |
| Adams–Bashforth / multistep start-up | — | — | Quiz 4 Q3 | possible |
| Adaptive quadrature (concept) | — | — | Quiz 3 Q3 | possible (MC) |
| 2-D (double integral) midpoint rule | — | — | Quiz 4 Q1 | possible |
| Bisection / fixed-point / error & floating point | Q1–Q3, Q12 | — | Quiz 1, Midterm | possible (review) |

Six question types appeared on **both** past finals, often with nearly the same wording.
Both mock exams include all six. The topics that are new in Fall 2026 (Gauss, Romberg,
RK4, AB2, 2-D integration) are also covered, because the quizzes show they were taught.

## Expected format

The 2025 final had 6 MC (5 pts) + 3 problems (20 pts). The 2022 final had 8 MC (3 pts) + 5
problems. The Fall 2026 midterm had 6 MC + 3 problems + a bonus, with answers in
"five decimal places" boxes. So the mocks use **8 MC × 5 pts + 5 problems × 12 pts + a 10-pt bonus**.

## Formula sheet to memorize

- Centered difference: f'(x₀) ≈ [f(x₀+h) − f(x₀−h)] / 2h (error O(h²)). Second derivative: [f(x₀−h) − 2f(x₀) + f(x₀+h)] / h².
- Richardson: for an O(hᵖ) error, N ≈ N(h/2) + [N(h/2) − N(h)] / (2ᵖ − 1). So p=1 → 2N(h/2) − N(h), and p=2 → [4N(h/2) − N(h)]/3.
- Simpson error: (b−a)h⁴ f⁽⁴⁾(ξ)/180. Trapezoid error: (b−a)h² f''(ξ)/12.
- Gauss on [a,b]: x = (b−a)/2 · t + (a+b)/2 and dx = (b−a)/2 · dt. 2-point: t = ±1/√3, weights 1. 3-point: t = 0, ±√0.6, weights 8/9, 5/9.
- Romberg: R_{i,j} = R_{i,j−1} + (R_{i,j−1} − R_{i−1,j−1}) / (4^{j−1} − 1).
- RK4: k₁=f(t,w), k₂=f(t+h/2, w+hk₁/2), k₃=f(t+h/2, w+hk₂/2), k₄=f(t+h, w+hk₃), and w ← w + h(k₁+2k₂+2k₃+k₄)/6.
- AB2: w_{i+1} = w_i + h/2 · (3f_i − f_{i−1}). It needs w₁ from a one-step method first.
