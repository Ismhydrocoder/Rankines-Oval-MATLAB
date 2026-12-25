# Rankine Oval (MATLAB)

2D potential flow: uniform flow + source at (-a, 0) + equal sink at (+a, 0).

## Theory
- Stream function: `psi = U*y + (m/(2*pi))*(theta1 - theta2)`
- Closed body: the streamline `psi = 0`
- Half length: `sqrt(a^2 + m*a/(pi*U))`
- Half height h: solves `h = m/(2*pi*U) * (pi - 2*atan(h/a))`

Assumptions: steady, incompressible, inviscid, irrotational flow.

## Run
Run `animate_rankine_oval.m` in MATLAB (U = 1, m = 5, a = 1). It prints the body size and saves `rankine_oval.gif`.

![Animation](rankine_oval.gif)
