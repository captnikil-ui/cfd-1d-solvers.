# cfd-1d-solvers.-
# 1D CFD Solvers in MATLAB
Finite-difference solvers for 1D linear convection, nonlinear convection, diffusion, and Burgers' equation, written while following Lorena Barba's "12 Steps to Navier-Stokes" course.

## Contents
- step1 to step4: the four solvers
- grid_vs_error_plot.m: plots error against grid size
- summary PDF: grid refinement study of the Burgers' solver

## Result
On four grids (20 to 201 points), the average error against the exact solution fell from 0.406 to 0.099. The max error improved more slowly because it comes from the steep drop in the wave.

## Credit
Based on the course by Prof. Lorena Barba (Boston University).

