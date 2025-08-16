# Numerical Methods Programs (Fortran)

This repository contains a collection of small Fortran programs demonstrating classic numerical algorithms. Each program
lives in its own folder under `projects/` and can be built independently with CMake or compiled directly with
`gfortran`.

## Prerequisites

- CMake ≥ 3.16
- A Fortran compiler (e.g., GNU Fortran `gfortran`)
- A build tool such as Make or Ninja

## Programs

| Program               | Directory                        | Description                                                       | Build (CMake)                                                                                       | Run (Unix-like)                           |
|-----------------------|----------------------------------|-------------------------------------------------------------------|-----------------------------------------------------------------------------------------------------|-------------------------------------------|
| trapezes              | `projects/trapezes`              | Numerical integration using the trapezoidal rule on a fixed grid. | `cmake -S projects/trapezes -B build/trapezes && cmake --build build/trapezes`                      | `./build/trapezes/trapezes`               |
| bisection             | `projects/bisection`             | Root finding via the bisection method.                            | `cmake -S projects/bisection -B build/bisection && cmake --build build/bisection`                   | `./build/bisection/bisection`             |
| newton                | `projects/newton`                | Root finding via the Newton–Raphson method.                       | `cmake -S projects/newton -B build/newton && cmake --build build/newton`                            | `./build/newton/newton`                   |
| euler (secant method) | `projects/euler`                 | Root finding via the secant method (named "euler" in code).       | `cmake -S projects/euler -B build/euler && cmake --build build/euler`                               | `./build/euler/euler`                     |
| pascal-triangle       | `projects/pascal-triangle`       | Prints Pascal’s triangle for a user-provided number of levels.    | `cmake -S projects/pascal-triangle -B build/pascal-triangle && cmake --build build/pascal-triangle` | `./build/pascal-triangle/pascal-triangle` |
| matrix-multiplication | `projects/matrix-multiplication` | Multiplies matrices; reads input from `data.in`.                  | `cmake -S projects/matrix-multiplication -B build/matrix && cmake --build build/matrix`             | `./build/matrix/matrix-multiplication`    |

Notes:

- On Windows, append `.exe` to the executable names (e.g., `trapezes.exe`).
- You can change build directories (e.g., `build/trapezes`) to suit your workflow.
