# Quadripotency of linear combinations of five commuting quadripotent matrices

## Problem

Let $A_1,\ldots,A_5\in\mathbb C^{n\times n}$ be nonzero pairwise commuting quadripotent matrices. We determine all $(c_1,\ldots,c_5)\in(\mathbb C^\times)^5$ for which $c_1A_1+\cdots+c_5A_5$ is quadripotent. For this purpose, we take $`\Lambda_1=\cdots=\Lambda_5=\Gamma=\{\omega,\omega^2,1,0\}`$, where $\omega=e^{2\pi i/3}$.

## Results

All positive-dimensional affine families and isolated coefficient vectors have been determined up to the symmetry described in Section 3.5. The grouping of all feasible systems remains incomplete.

We may permute all six coordinates of $(c_1,\ldots,c_5,-1)$, including the target coordinate, and multiply each coordinate by a power of $\omega$. We then normalize the last coordinate to $-1$.

The [catalogue documentation](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/backup/docs/quadripotent_catalogues.md) gives the counts and the programs for computing the representatives.

## Finding the solutions

Take rows 256, 320, 336, 340 and 341. They form the identity matrix of order 5. Thus, each $c_j$ belongs to $\Gamma$ and is nonzero.

Run the following command from the `julia codes` directory.

~~~sh
julia query.jl 5_quadripotent 256 320 336 340 341
~~~

The program gives the $3^5=243$ solutions of system 37835017087. They form the set $`\{1,\omega,\omega^2\}^5`$.

[One-row equations](#one-row-equations) · [Groups](#groups) · [Statistics](#statistics) · [ZMC and NS](#zmc-and-ns) · [Julia implementation](#julia-implementation)

## One-row equations

Put $`U=\{1,\omega,\omega^2\}`$. Since $u\Gamma=\Gamma$ for every $u\in U$, the rows $r,\omega r,\omega^2r$ yield the same condition on the coefficients. The zero row imposes no restriction. We take the 341 rows whose first nonzero entry is 1 as representatives.

| $j$ | $r_j$ | Equation |
|---:|:---:|:---|
| 1 | $(1,\omega,\omega,\omega,\omega)$ | $c_1+\omega c_2+\omega c_3+\omega c_4+\omega c_5\in\Gamma$ |
| 2 | $(1,\omega,\omega,\omega,\omega^2)$ | $c_1+\omega c_2+\omega c_3+\omega c_4+\omega^2c_5\in\Gamma$ |
| 3 | $(1,\omega,\omega,\omega,1)$ | $c_1+\omega c_2+\omega c_3+\omega c_4+c_5\in\Gamma$ |
| 4 | $(1,\omega,\omega,\omega,0)$ | $c_1+\omega c_2+\omega c_3+\omega c_4\in\Gamma$ |
| 5 | $(1,\omega,\omega,\omega^2,\omega)$ | $c_1+\omega c_2+\omega c_3+\omega^2c_4+\omega c_5\in\Gamma$ |
| 6 | $(1,\omega,\omega,\omega^2,\omega^2)$ | $c_1+\omega c_2+\omega c_3+\omega^2c_4+\omega^2c_5\in\Gamma$ |
| 7 | $(1,\omega,\omega,\omega^2,1)$ | $c_1+\omega c_2+\omega c_3+\omega^2c_4+c_5\in\Gamma$ |
| 8 | $(1,\omega,\omega,\omega^2,0)$ | $c_1+\omega c_2+\omega c_3+\omega^2c_4\in\Gamma$ |
| 9 | $(1,\omega,\omega,1,\omega)$ | $c_1+\omega c_2+\omega c_3+c_4+\omega c_5\in\Gamma$ |
| 10 | $(1,\omega,\omega,1,\omega^2)$ | $c_1+\omega c_2+\omega c_3+c_4+\omega^2c_5\in\Gamma$ |
| 11 | $(1,\omega,\omega,1,1)$ | $c_1+\omega c_2+\omega c_3+c_4+c_5\in\Gamma$ |
| 12 | $(1,\omega,\omega,1,0)$ | $c_1+\omega c_2+\omega c_3+c_4\in\Gamma$ |
| 13 | $(1,\omega,\omega,0,\omega)$ | $c_1+\omega c_2+\omega c_3+\omega c_5\in\Gamma$ |
| 14 | $(1,\omega,\omega,0,\omega^2)$ | $c_1+\omega c_2+\omega c_3+\omega^2c_5\in\Gamma$ |
| 15 | $(1,\omega,\omega,0,1)$ | $c_1+\omega c_2+\omega c_3+c_5\in\Gamma$ |
| 16 | $(1,\omega,\omega,0,0)$ | $c_1+\omega c_2+\omega c_3\in\Gamma$ |
| 17 | $(1,\omega,\omega^2,\omega,\omega)$ | $c_1+\omega c_2+\omega^2c_3+\omega c_4+\omega c_5\in\Gamma$ |
| 18 | $(1,\omega,\omega^2,\omega,\omega^2)$ | $c_1+\omega c_2+\omega^2c_3+\omega c_4+\omega^2c_5\in\Gamma$ |
| 19 | $(1,\omega,\omega^2,\omega,1)$ | $c_1+\omega c_2+\omega^2c_3+\omega c_4+c_5\in\Gamma$ |
| 20 | $(1,\omega,\omega^2,\omega,0)$ | $c_1+\omega c_2+\omega^2c_3+\omega c_4\in\Gamma$ |
| 21 | $(1,\omega,\omega^2,\omega^2,\omega)$ | $c_1+\omega c_2+\omega^2c_3+\omega^2c_4+\omega c_5\in\Gamma$ |
| 22 | $(1,\omega,\omega^2,\omega^2,\omega^2)$ | $c_1+\omega c_2+\omega^2c_3+\omega^2c_4+\omega^2c_5\in\Gamma$ |
| 23 | $(1,\omega,\omega^2,\omega^2,1)$ | $c_1+\omega c_2+\omega^2c_3+\omega^2c_4+c_5\in\Gamma$ |
| 24 | $(1,\omega,\omega^2,\omega^2,0)$ | $c_1+\omega c_2+\omega^2c_3+\omega^2c_4\in\Gamma$ |
| 25 | $(1,\omega,\omega^2,1,\omega)$ | $c_1+\omega c_2+\omega^2c_3+c_4+\omega c_5\in\Gamma$ |
| 26 | $(1,\omega,\omega^2,1,\omega^2)$ | $c_1+\omega c_2+\omega^2c_3+c_4+\omega^2c_5\in\Gamma$ |
| 27 | $(1,\omega,\omega^2,1,1)$ | $c_1+\omega c_2+\omega^2c_3+c_4+c_5\in\Gamma$ |
| 28 | $(1,\omega,\omega^2,1,0)$ | $c_1+\omega c_2+\omega^2c_3+c_4\in\Gamma$ |
| 29 | $(1,\omega,\omega^2,0,\omega)$ | $c_1+\omega c_2+\omega^2c_3+\omega c_5\in\Gamma$ |
| 30 | $(1,\omega,\omega^2,0,\omega^2)$ | $c_1+\omega c_2+\omega^2c_3+\omega^2c_5\in\Gamma$ |
| 31 | $(1,\omega,\omega^2,0,1)$ | $c_1+\omega c_2+\omega^2c_3+c_5\in\Gamma$ |
| 32 | $(1,\omega,\omega^2,0,0)$ | $c_1+\omega c_2+\omega^2c_3\in\Gamma$ |
| 33 | $(1,\omega,1,\omega,\omega)$ | $c_1+\omega c_2+c_3+\omega c_4+\omega c_5\in\Gamma$ |
| 34 | $(1,\omega,1,\omega,\omega^2)$ | $c_1+\omega c_2+c_3+\omega c_4+\omega^2c_5\in\Gamma$ |
| 35 | $(1,\omega,1,\omega,1)$ | $c_1+\omega c_2+c_3+\omega c_4+c_5\in\Gamma$ |
| 36 | $(1,\omega,1,\omega,0)$ | $c_1+\omega c_2+c_3+\omega c_4\in\Gamma$ |
| 37 | $(1,\omega,1,\omega^2,\omega)$ | $c_1+\omega c_2+c_3+\omega^2c_4+\omega c_5\in\Gamma$ |
| 38 | $(1,\omega,1,\omega^2,\omega^2)$ | $c_1+\omega c_2+c_3+\omega^2c_4+\omega^2c_5\in\Gamma$ |
| 39 | $(1,\omega,1,\omega^2,1)$ | $c_1+\omega c_2+c_3+\omega^2c_4+c_5\in\Gamma$ |
| 40 | $(1,\omega,1,\omega^2,0)$ | $c_1+\omega c_2+c_3+\omega^2c_4\in\Gamma$ |
| 41 | $(1,\omega,1,1,\omega)$ | $c_1+\omega c_2+c_3+c_4+\omega c_5\in\Gamma$ |
| 42 | $(1,\omega,1,1,\omega^2)$ | $c_1+\omega c_2+c_3+c_4+\omega^2c_5\in\Gamma$ |
| 43 | $(1,\omega,1,1,1)$ | $c_1+\omega c_2+c_3+c_4+c_5\in\Gamma$ |
| 44 | $(1,\omega,1,1,0)$ | $c_1+\omega c_2+c_3+c_4\in\Gamma$ |
| 45 | $(1,\omega,1,0,\omega)$ | $c_1+\omega c_2+c_3+\omega c_5\in\Gamma$ |
| 46 | $(1,\omega,1,0,\omega^2)$ | $c_1+\omega c_2+c_3+\omega^2c_5\in\Gamma$ |
| 47 | $(1,\omega,1,0,1)$ | $c_1+\omega c_2+c_3+c_5\in\Gamma$ |
| 48 | $(1,\omega,1,0,0)$ | $c_1+\omega c_2+c_3\in\Gamma$ |
| 49 | $(1,\omega,0,\omega,\omega)$ | $c_1+\omega c_2+\omega c_4+\omega c_5\in\Gamma$ |
| 50 | $(1,\omega,0,\omega,\omega^2)$ | $c_1+\omega c_2+\omega c_4+\omega^2c_5\in\Gamma$ |
| 51 | $(1,\omega,0,\omega,1)$ | $c_1+\omega c_2+\omega c_4+c_5\in\Gamma$ |
| 52 | $(1,\omega,0,\omega,0)$ | $c_1+\omega c_2+\omega c_4\in\Gamma$ |
| 53 | $(1,\omega,0,\omega^2,\omega)$ | $c_1+\omega c_2+\omega^2c_4+\omega c_5\in\Gamma$ |
| 54 | $(1,\omega,0,\omega^2,\omega^2)$ | $c_1+\omega c_2+\omega^2c_4+\omega^2c_5\in\Gamma$ |
| 55 | $(1,\omega,0,\omega^2,1)$ | $c_1+\omega c_2+\omega^2c_4+c_5\in\Gamma$ |
| 56 | $(1,\omega,0,\omega^2,0)$ | $c_1+\omega c_2+\omega^2c_4\in\Gamma$ |
| 57 | $(1,\omega,0,1,\omega)$ | $c_1+\omega c_2+c_4+\omega c_5\in\Gamma$ |
| 58 | $(1,\omega,0,1,\omega^2)$ | $c_1+\omega c_2+c_4+\omega^2c_5\in\Gamma$ |
| 59 | $(1,\omega,0,1,1)$ | $c_1+\omega c_2+c_4+c_5\in\Gamma$ |
| 60 | $(1,\omega,0,1,0)$ | $c_1+\omega c_2+c_4\in\Gamma$ |
| 61 | $(1,\omega,0,0,\omega)$ | $c_1+\omega c_2+\omega c_5\in\Gamma$ |
| 62 | $(1,\omega,0,0,\omega^2)$ | $c_1+\omega c_2+\omega^2c_5\in\Gamma$ |
| 63 | $(1,\omega,0,0,1)$ | $c_1+\omega c_2+c_5\in\Gamma$ |
| 64 | $(1,\omega,0,0,0)$ | $c_1+\omega c_2\in\Gamma$ |
| 65 | $(1,\omega^2,\omega,\omega,\omega)$ | $c_1+\omega^2c_2+\omega c_3+\omega c_4+\omega c_5\in\Gamma$ |
| 66 | $(1,\omega^2,\omega,\omega,\omega^2)$ | $c_1+\omega^2c_2+\omega c_3+\omega c_4+\omega^2c_5\in\Gamma$ |
| 67 | $(1,\omega^2,\omega,\omega,1)$ | $c_1+\omega^2c_2+\omega c_3+\omega c_4+c_5\in\Gamma$ |
| 68 | $(1,\omega^2,\omega,\omega,0)$ | $c_1+\omega^2c_2+\omega c_3+\omega c_4\in\Gamma$ |
| 69 | $(1,\omega^2,\omega,\omega^2,\omega)$ | $c_1+\omega^2c_2+\omega c_3+\omega^2c_4+\omega c_5\in\Gamma$ |
| 70 | $(1,\omega^2,\omega,\omega^2,\omega^2)$ | $c_1+\omega^2c_2+\omega c_3+\omega^2c_4+\omega^2c_5\in\Gamma$ |
| 71 | $(1,\omega^2,\omega,\omega^2,1)$ | $c_1+\omega^2c_2+\omega c_3+\omega^2c_4+c_5\in\Gamma$ |
| 72 | $(1,\omega^2,\omega,\omega^2,0)$ | $c_1+\omega^2c_2+\omega c_3+\omega^2c_4\in\Gamma$ |
| 73 | $(1,\omega^2,\omega,1,\omega)$ | $c_1+\omega^2c_2+\omega c_3+c_4+\omega c_5\in\Gamma$ |
| 74 | $(1,\omega^2,\omega,1,\omega^2)$ | $c_1+\omega^2c_2+\omega c_3+c_4+\omega^2c_5\in\Gamma$ |
| 75 | $(1,\omega^2,\omega,1,1)$ | $c_1+\omega^2c_2+\omega c_3+c_4+c_5\in\Gamma$ |
| 76 | $(1,\omega^2,\omega,1,0)$ | $c_1+\omega^2c_2+\omega c_3+c_4\in\Gamma$ |
| 77 | $(1,\omega^2,\omega,0,\omega)$ | $c_1+\omega^2c_2+\omega c_3+\omega c_5\in\Gamma$ |
| 78 | $(1,\omega^2,\omega,0,\omega^2)$ | $c_1+\omega^2c_2+\omega c_3+\omega^2c_5\in\Gamma$ |
| 79 | $(1,\omega^2,\omega,0,1)$ | $c_1+\omega^2c_2+\omega c_3+c_5\in\Gamma$ |
| 80 | $(1,\omega^2,\omega,0,0)$ | $c_1+\omega^2c_2+\omega c_3\in\Gamma$ |
| 81 | $(1,\omega^2,\omega^2,\omega,\omega)$ | $c_1+\omega^2c_2+\omega^2c_3+\omega c_4+\omega c_5\in\Gamma$ |
| 82 | $(1,\omega^2,\omega^2,\omega,\omega^2)$ | $c_1+\omega^2c_2+\omega^2c_3+\omega c_4+\omega^2c_5\in\Gamma$ |
| 83 | $(1,\omega^2,\omega^2,\omega,1)$ | $c_1+\omega^2c_2+\omega^2c_3+\omega c_4+c_5\in\Gamma$ |
| 84 | $(1,\omega^2,\omega^2,\omega,0)$ | $c_1+\omega^2c_2+\omega^2c_3+\omega c_4\in\Gamma$ |
| 85 | $(1,\omega^2,\omega^2,\omega^2,\omega)$ | $c_1+\omega^2c_2+\omega^2c_3+\omega^2c_4+\omega c_5\in\Gamma$ |
| 86 | $(1,\omega^2,\omega^2,\omega^2,\omega^2)$ | $c_1+\omega^2c_2+\omega^2c_3+\omega^2c_4+\omega^2c_5\in\Gamma$ |
| 87 | $(1,\omega^2,\omega^2,\omega^2,1)$ | $c_1+\omega^2c_2+\omega^2c_3+\omega^2c_4+c_5\in\Gamma$ |
| 88 | $(1,\omega^2,\omega^2,\omega^2,0)$ | $c_1+\omega^2c_2+\omega^2c_3+\omega^2c_4\in\Gamma$ |
| 89 | $(1,\omega^2,\omega^2,1,\omega)$ | $c_1+\omega^2c_2+\omega^2c_3+c_4+\omega c_5\in\Gamma$ |
| 90 | $(1,\omega^2,\omega^2,1,\omega^2)$ | $c_1+\omega^2c_2+\omega^2c_3+c_4+\omega^2c_5\in\Gamma$ |
| 91 | $(1,\omega^2,\omega^2,1,1)$ | $c_1+\omega^2c_2+\omega^2c_3+c_4+c_5\in\Gamma$ |
| 92 | $(1,\omega^2,\omega^2,1,0)$ | $c_1+\omega^2c_2+\omega^2c_3+c_4\in\Gamma$ |
| 93 | $(1,\omega^2,\omega^2,0,\omega)$ | $c_1+\omega^2c_2+\omega^2c_3+\omega c_5\in\Gamma$ |
| 94 | $(1,\omega^2,\omega^2,0,\omega^2)$ | $c_1+\omega^2c_2+\omega^2c_3+\omega^2c_5\in\Gamma$ |
| 95 | $(1,\omega^2,\omega^2,0,1)$ | $c_1+\omega^2c_2+\omega^2c_3+c_5\in\Gamma$ |
| 96 | $(1,\omega^2,\omega^2,0,0)$ | $c_1+\omega^2c_2+\omega^2c_3\in\Gamma$ |
| 97 | $(1,\omega^2,1,\omega,\omega)$ | $c_1+\omega^2c_2+c_3+\omega c_4+\omega c_5\in\Gamma$ |
| 98 | $(1,\omega^2,1,\omega,\omega^2)$ | $c_1+\omega^2c_2+c_3+\omega c_4+\omega^2c_5\in\Gamma$ |
| 99 | $(1,\omega^2,1,\omega,1)$ | $c_1+\omega^2c_2+c_3+\omega c_4+c_5\in\Gamma$ |
| 100 | $(1,\omega^2,1,\omega,0)$ | $c_1+\omega^2c_2+c_3+\omega c_4\in\Gamma$ |
| 101 | $(1,\omega^2,1,\omega^2,\omega)$ | $c_1+\omega^2c_2+c_3+\omega^2c_4+\omega c_5\in\Gamma$ |
| 102 | $(1,\omega^2,1,\omega^2,\omega^2)$ | $c_1+\omega^2c_2+c_3+\omega^2c_4+\omega^2c_5\in\Gamma$ |
| 103 | $(1,\omega^2,1,\omega^2,1)$ | $c_1+\omega^2c_2+c_3+\omega^2c_4+c_5\in\Gamma$ |
| 104 | $(1,\omega^2,1,\omega^2,0)$ | $c_1+\omega^2c_2+c_3+\omega^2c_4\in\Gamma$ |
| 105 | $(1,\omega^2,1,1,\omega)$ | $c_1+\omega^2c_2+c_3+c_4+\omega c_5\in\Gamma$ |
| 106 | $(1,\omega^2,1,1,\omega^2)$ | $c_1+\omega^2c_2+c_3+c_4+\omega^2c_5\in\Gamma$ |
| 107 | $(1,\omega^2,1,1,1)$ | $c_1+\omega^2c_2+c_3+c_4+c_5\in\Gamma$ |
| 108 | $(1,\omega^2,1,1,0)$ | $c_1+\omega^2c_2+c_3+c_4\in\Gamma$ |
| 109 | $(1,\omega^2,1,0,\omega)$ | $c_1+\omega^2c_2+c_3+\omega c_5\in\Gamma$ |
| 110 | $(1,\omega^2,1,0,\omega^2)$ | $c_1+\omega^2c_2+c_3+\omega^2c_5\in\Gamma$ |
| 111 | $(1,\omega^2,1,0,1)$ | $c_1+\omega^2c_2+c_3+c_5\in\Gamma$ |
| 112 | $(1,\omega^2,1,0,0)$ | $c_1+\omega^2c_2+c_3\in\Gamma$ |
| 113 | $(1,\omega^2,0,\omega,\omega)$ | $c_1+\omega^2c_2+\omega c_4+\omega c_5\in\Gamma$ |
| 114 | $(1,\omega^2,0,\omega,\omega^2)$ | $c_1+\omega^2c_2+\omega c_4+\omega^2c_5\in\Gamma$ |
| 115 | $(1,\omega^2,0,\omega,1)$ | $c_1+\omega^2c_2+\omega c_4+c_5\in\Gamma$ |
| 116 | $(1,\omega^2,0,\omega,0)$ | $c_1+\omega^2c_2+\omega c_4\in\Gamma$ |
| 117 | $(1,\omega^2,0,\omega^2,\omega)$ | $c_1+\omega^2c_2+\omega^2c_4+\omega c_5\in\Gamma$ |
| 118 | $(1,\omega^2,0,\omega^2,\omega^2)$ | $c_1+\omega^2c_2+\omega^2c_4+\omega^2c_5\in\Gamma$ |
| 119 | $(1,\omega^2,0,\omega^2,1)$ | $c_1+\omega^2c_2+\omega^2c_4+c_5\in\Gamma$ |
| 120 | $(1,\omega^2,0,\omega^2,0)$ | $c_1+\omega^2c_2+\omega^2c_4\in\Gamma$ |
| 121 | $(1,\omega^2,0,1,\omega)$ | $c_1+\omega^2c_2+c_4+\omega c_5\in\Gamma$ |
| 122 | $(1,\omega^2,0,1,\omega^2)$ | $c_1+\omega^2c_2+c_4+\omega^2c_5\in\Gamma$ |
| 123 | $(1,\omega^2,0,1,1)$ | $c_1+\omega^2c_2+c_4+c_5\in\Gamma$ |
| 124 | $(1,\omega^2,0,1,0)$ | $c_1+\omega^2c_2+c_4\in\Gamma$ |
| 125 | $(1,\omega^2,0,0,\omega)$ | $c_1+\omega^2c_2+\omega c_5\in\Gamma$ |
| 126 | $(1,\omega^2,0,0,\omega^2)$ | $c_1+\omega^2c_2+\omega^2c_5\in\Gamma$ |
| 127 | $(1,\omega^2,0,0,1)$ | $c_1+\omega^2c_2+c_5\in\Gamma$ |
| 128 | $(1,\omega^2,0,0,0)$ | $c_1+\omega^2c_2\in\Gamma$ |
| 129 | $(1,1,\omega,\omega,\omega)$ | $c_1+c_2+\omega c_3+\omega c_4+\omega c_5\in\Gamma$ |
| 130 | $(1,1,\omega,\omega,\omega^2)$ | $c_1+c_2+\omega c_3+\omega c_4+\omega^2c_5\in\Gamma$ |
| 131 | $(1,1,\omega,\omega,1)$ | $c_1+c_2+\omega c_3+\omega c_4+c_5\in\Gamma$ |
| 132 | $(1,1,\omega,\omega,0)$ | $c_1+c_2+\omega c_3+\omega c_4\in\Gamma$ |
| 133 | $(1,1,\omega,\omega^2,\omega)$ | $c_1+c_2+\omega c_3+\omega^2c_4+\omega c_5\in\Gamma$ |
| 134 | $(1,1,\omega,\omega^2,\omega^2)$ | $c_1+c_2+\omega c_3+\omega^2c_4+\omega^2c_5\in\Gamma$ |
| 135 | $(1,1,\omega,\omega^2,1)$ | $c_1+c_2+\omega c_3+\omega^2c_4+c_5\in\Gamma$ |
| 136 | $(1,1,\omega,\omega^2,0)$ | $c_1+c_2+\omega c_3+\omega^2c_4\in\Gamma$ |
| 137 | $(1,1,\omega,1,\omega)$ | $c_1+c_2+\omega c_3+c_4+\omega c_5\in\Gamma$ |
| 138 | $(1,1,\omega,1,\omega^2)$ | $c_1+c_2+\omega c_3+c_4+\omega^2c_5\in\Gamma$ |
| 139 | $(1,1,\omega,1,1)$ | $c_1+c_2+\omega c_3+c_4+c_5\in\Gamma$ |
| 140 | $(1,1,\omega,1,0)$ | $c_1+c_2+\omega c_3+c_4\in\Gamma$ |
| 141 | $(1,1,\omega,0,\omega)$ | $c_1+c_2+\omega c_3+\omega c_5\in\Gamma$ |
| 142 | $(1,1,\omega,0,\omega^2)$ | $c_1+c_2+\omega c_3+\omega^2c_5\in\Gamma$ |
| 143 | $(1,1,\omega,0,1)$ | $c_1+c_2+\omega c_3+c_5\in\Gamma$ |
| 144 | $(1,1,\omega,0,0)$ | $c_1+c_2+\omega c_3\in\Gamma$ |
| 145 | $(1,1,\omega^2,\omega,\omega)$ | $c_1+c_2+\omega^2c_3+\omega c_4+\omega c_5\in\Gamma$ |
| 146 | $(1,1,\omega^2,\omega,\omega^2)$ | $c_1+c_2+\omega^2c_3+\omega c_4+\omega^2c_5\in\Gamma$ |
| 147 | $(1,1,\omega^2,\omega,1)$ | $c_1+c_2+\omega^2c_3+\omega c_4+c_5\in\Gamma$ |
| 148 | $(1,1,\omega^2,\omega,0)$ | $c_1+c_2+\omega^2c_3+\omega c_4\in\Gamma$ |
| 149 | $(1,1,\omega^2,\omega^2,\omega)$ | $c_1+c_2+\omega^2c_3+\omega^2c_4+\omega c_5\in\Gamma$ |
| 150 | $(1,1,\omega^2,\omega^2,\omega^2)$ | $c_1+c_2+\omega^2c_3+\omega^2c_4+\omega^2c_5\in\Gamma$ |
| 151 | $(1,1,\omega^2,\omega^2,1)$ | $c_1+c_2+\omega^2c_3+\omega^2c_4+c_5\in\Gamma$ |
| 152 | $(1,1,\omega^2,\omega^2,0)$ | $c_1+c_2+\omega^2c_3+\omega^2c_4\in\Gamma$ |
| 153 | $(1,1,\omega^2,1,\omega)$ | $c_1+c_2+\omega^2c_3+c_4+\omega c_5\in\Gamma$ |
| 154 | $(1,1,\omega^2,1,\omega^2)$ | $c_1+c_2+\omega^2c_3+c_4+\omega^2c_5\in\Gamma$ |
| 155 | $(1,1,\omega^2,1,1)$ | $c_1+c_2+\omega^2c_3+c_4+c_5\in\Gamma$ |
| 156 | $(1,1,\omega^2,1,0)$ | $c_1+c_2+\omega^2c_3+c_4\in\Gamma$ |
| 157 | $(1,1,\omega^2,0,\omega)$ | $c_1+c_2+\omega^2c_3+\omega c_5\in\Gamma$ |
| 158 | $(1,1,\omega^2,0,\omega^2)$ | $c_1+c_2+\omega^2c_3+\omega^2c_5\in\Gamma$ |
| 159 | $(1,1,\omega^2,0,1)$ | $c_1+c_2+\omega^2c_3+c_5\in\Gamma$ |
| 160 | $(1,1,\omega^2,0,0)$ | $c_1+c_2+\omega^2c_3\in\Gamma$ |
| 161 | $(1,1,1,\omega,\omega)$ | $c_1+c_2+c_3+\omega c_4+\omega c_5\in\Gamma$ |
| 162 | $(1,1,1,\omega,\omega^2)$ | $c_1+c_2+c_3+\omega c_4+\omega^2c_5\in\Gamma$ |
| 163 | $(1,1,1,\omega,1)$ | $c_1+c_2+c_3+\omega c_4+c_5\in\Gamma$ |
| 164 | $(1,1,1,\omega,0)$ | $c_1+c_2+c_3+\omega c_4\in\Gamma$ |
| 165 | $(1,1,1,\omega^2,\omega)$ | $c_1+c_2+c_3+\omega^2c_4+\omega c_5\in\Gamma$ |
| 166 | $(1,1,1,\omega^2,\omega^2)$ | $c_1+c_2+c_3+\omega^2c_4+\omega^2c_5\in\Gamma$ |
| 167 | $(1,1,1,\omega^2,1)$ | $c_1+c_2+c_3+\omega^2c_4+c_5\in\Gamma$ |
| 168 | $(1,1,1,\omega^2,0)$ | $c_1+c_2+c_3+\omega^2c_4\in\Gamma$ |
| 169 | $(1,1,1,1,\omega)$ | $c_1+c_2+c_3+c_4+\omega c_5\in\Gamma$ |
| 170 | $(1,1,1,1,\omega^2)$ | $c_1+c_2+c_3+c_4+\omega^2c_5\in\Gamma$ |
| 171 | $(1,1,1,1,1)$ | $c_1+c_2+c_3+c_4+c_5\in\Gamma$ |
| 172 | $(1,1,1,1,0)$ | $c_1+c_2+c_3+c_4\in\Gamma$ |
| 173 | $(1,1,1,0,\omega)$ | $c_1+c_2+c_3+\omega c_5\in\Gamma$ |
| 174 | $(1,1,1,0,\omega^2)$ | $c_1+c_2+c_3+\omega^2c_5\in\Gamma$ |
| 175 | $(1,1,1,0,1)$ | $c_1+c_2+c_3+c_5\in\Gamma$ |
| 176 | $(1,1,1,0,0)$ | $c_1+c_2+c_3\in\Gamma$ |
| 177 | $(1,1,0,\omega,\omega)$ | $c_1+c_2+\omega c_4+\omega c_5\in\Gamma$ |
| 178 | $(1,1,0,\omega,\omega^2)$ | $c_1+c_2+\omega c_4+\omega^2c_5\in\Gamma$ |
| 179 | $(1,1,0,\omega,1)$ | $c_1+c_2+\omega c_4+c_5\in\Gamma$ |
| 180 | $(1,1,0,\omega,0)$ | $c_1+c_2+\omega c_4\in\Gamma$ |
| 181 | $(1,1,0,\omega^2,\omega)$ | $c_1+c_2+\omega^2c_4+\omega c_5\in\Gamma$ |
| 182 | $(1,1,0,\omega^2,\omega^2)$ | $c_1+c_2+\omega^2c_4+\omega^2c_5\in\Gamma$ |
| 183 | $(1,1,0,\omega^2,1)$ | $c_1+c_2+\omega^2c_4+c_5\in\Gamma$ |
| 184 | $(1,1,0,\omega^2,0)$ | $c_1+c_2+\omega^2c_4\in\Gamma$ |
| 185 | $(1,1,0,1,\omega)$ | $c_1+c_2+c_4+\omega c_5\in\Gamma$ |
| 186 | $(1,1,0,1,\omega^2)$ | $c_1+c_2+c_4+\omega^2c_5\in\Gamma$ |
| 187 | $(1,1,0,1,1)$ | $c_1+c_2+c_4+c_5\in\Gamma$ |
| 188 | $(1,1,0,1,0)$ | $c_1+c_2+c_4\in\Gamma$ |
| 189 | $(1,1,0,0,\omega)$ | $c_1+c_2+\omega c_5\in\Gamma$ |
| 190 | $(1,1,0,0,\omega^2)$ | $c_1+c_2+\omega^2c_5\in\Gamma$ |
| 191 | $(1,1,0,0,1)$ | $c_1+c_2+c_5\in\Gamma$ |
| 192 | $(1,1,0,0,0)$ | $c_1+c_2\in\Gamma$ |
| 193 | $(1,0,\omega,\omega,\omega)$ | $c_1+\omega c_3+\omega c_4+\omega c_5\in\Gamma$ |
| 194 | $(1,0,\omega,\omega,\omega^2)$ | $c_1+\omega c_3+\omega c_4+\omega^2c_5\in\Gamma$ |
| 195 | $(1,0,\omega,\omega,1)$ | $c_1+\omega c_3+\omega c_4+c_5\in\Gamma$ |
| 196 | $(1,0,\omega,\omega,0)$ | $c_1+\omega c_3+\omega c_4\in\Gamma$ |
| 197 | $(1,0,\omega,\omega^2,\omega)$ | $c_1+\omega c_3+\omega^2c_4+\omega c_5\in\Gamma$ |
| 198 | $(1,0,\omega,\omega^2,\omega^2)$ | $c_1+\omega c_3+\omega^2c_4+\omega^2c_5\in\Gamma$ |
| 199 | $(1,0,\omega,\omega^2,1)$ | $c_1+\omega c_3+\omega^2c_4+c_5\in\Gamma$ |
| 200 | $(1,0,\omega,\omega^2,0)$ | $c_1+\omega c_3+\omega^2c_4\in\Gamma$ |
| 201 | $(1,0,\omega,1,\omega)$ | $c_1+\omega c_3+c_4+\omega c_5\in\Gamma$ |
| 202 | $(1,0,\omega,1,\omega^2)$ | $c_1+\omega c_3+c_4+\omega^2c_5\in\Gamma$ |
| 203 | $(1,0,\omega,1,1)$ | $c_1+\omega c_3+c_4+c_5\in\Gamma$ |
| 204 | $(1,0,\omega,1,0)$ | $c_1+\omega c_3+c_4\in\Gamma$ |
| 205 | $(1,0,\omega,0,\omega)$ | $c_1+\omega c_3+\omega c_5\in\Gamma$ |
| 206 | $(1,0,\omega,0,\omega^2)$ | $c_1+\omega c_3+\omega^2c_5\in\Gamma$ |
| 207 | $(1,0,\omega,0,1)$ | $c_1+\omega c_3+c_5\in\Gamma$ |
| 208 | $(1,0,\omega,0,0)$ | $c_1+\omega c_3\in\Gamma$ |
| 209 | $(1,0,\omega^2,\omega,\omega)$ | $c_1+\omega^2c_3+\omega c_4+\omega c_5\in\Gamma$ |
| 210 | $(1,0,\omega^2,\omega,\omega^2)$ | $c_1+\omega^2c_3+\omega c_4+\omega^2c_5\in\Gamma$ |
| 211 | $(1,0,\omega^2,\omega,1)$ | $c_1+\omega^2c_3+\omega c_4+c_5\in\Gamma$ |
| 212 | $(1,0,\omega^2,\omega,0)$ | $c_1+\omega^2c_3+\omega c_4\in\Gamma$ |
| 213 | $(1,0,\omega^2,\omega^2,\omega)$ | $c_1+\omega^2c_3+\omega^2c_4+\omega c_5\in\Gamma$ |
| 214 | $(1,0,\omega^2,\omega^2,\omega^2)$ | $c_1+\omega^2c_3+\omega^2c_4+\omega^2c_5\in\Gamma$ |
| 215 | $(1,0,\omega^2,\omega^2,1)$ | $c_1+\omega^2c_3+\omega^2c_4+c_5\in\Gamma$ |
| 216 | $(1,0,\omega^2,\omega^2,0)$ | $c_1+\omega^2c_3+\omega^2c_4\in\Gamma$ |
| 217 | $(1,0,\omega^2,1,\omega)$ | $c_1+\omega^2c_3+c_4+\omega c_5\in\Gamma$ |
| 218 | $(1,0,\omega^2,1,\omega^2)$ | $c_1+\omega^2c_3+c_4+\omega^2c_5\in\Gamma$ |
| 219 | $(1,0,\omega^2,1,1)$ | $c_1+\omega^2c_3+c_4+c_5\in\Gamma$ |
| 220 | $(1,0,\omega^2,1,0)$ | $c_1+\omega^2c_3+c_4\in\Gamma$ |
| 221 | $(1,0,\omega^2,0,\omega)$ | $c_1+\omega^2c_3+\omega c_5\in\Gamma$ |
| 222 | $(1,0,\omega^2,0,\omega^2)$ | $c_1+\omega^2c_3+\omega^2c_5\in\Gamma$ |
| 223 | $(1,0,\omega^2,0,1)$ | $c_1+\omega^2c_3+c_5\in\Gamma$ |
| 224 | $(1,0,\omega^2,0,0)$ | $c_1+\omega^2c_3\in\Gamma$ |
| 225 | $(1,0,1,\omega,\omega)$ | $c_1+c_3+\omega c_4+\omega c_5\in\Gamma$ |
| 226 | $(1,0,1,\omega,\omega^2)$ | $c_1+c_3+\omega c_4+\omega^2c_5\in\Gamma$ |
| 227 | $(1,0,1,\omega,1)$ | $c_1+c_3+\omega c_4+c_5\in\Gamma$ |
| 228 | $(1,0,1,\omega,0)$ | $c_1+c_3+\omega c_4\in\Gamma$ |
| 229 | $(1,0,1,\omega^2,\omega)$ | $c_1+c_3+\omega^2c_4+\omega c_5\in\Gamma$ |
| 230 | $(1,0,1,\omega^2,\omega^2)$ | $c_1+c_3+\omega^2c_4+\omega^2c_5\in\Gamma$ |
| 231 | $(1,0,1,\omega^2,1)$ | $c_1+c_3+\omega^2c_4+c_5\in\Gamma$ |
| 232 | $(1,0,1,\omega^2,0)$ | $c_1+c_3+\omega^2c_4\in\Gamma$ |
| 233 | $(1,0,1,1,\omega)$ | $c_1+c_3+c_4+\omega c_5\in\Gamma$ |
| 234 | $(1,0,1,1,\omega^2)$ | $c_1+c_3+c_4+\omega^2c_5\in\Gamma$ |
| 235 | $(1,0,1,1,1)$ | $c_1+c_3+c_4+c_5\in\Gamma$ |
| 236 | $(1,0,1,1,0)$ | $c_1+c_3+c_4\in\Gamma$ |
| 237 | $(1,0,1,0,\omega)$ | $c_1+c_3+\omega c_5\in\Gamma$ |
| 238 | $(1,0,1,0,\omega^2)$ | $c_1+c_3+\omega^2c_5\in\Gamma$ |
| 239 | $(1,0,1,0,1)$ | $c_1+c_3+c_5\in\Gamma$ |
| 240 | $(1,0,1,0,0)$ | $c_1+c_3\in\Gamma$ |
| 241 | $(1,0,0,\omega,\omega)$ | $c_1+\omega c_4+\omega c_5\in\Gamma$ |
| 242 | $(1,0,0,\omega,\omega^2)$ | $c_1+\omega c_4+\omega^2c_5\in\Gamma$ |
| 243 | $(1,0,0,\omega,1)$ | $c_1+\omega c_4+c_5\in\Gamma$ |
| 244 | $(1,0,0,\omega,0)$ | $c_1+\omega c_4\in\Gamma$ |
| 245 | $(1,0,0,\omega^2,\omega)$ | $c_1+\omega^2c_4+\omega c_5\in\Gamma$ |
| 246 | $(1,0,0,\omega^2,\omega^2)$ | $c_1+\omega^2c_4+\omega^2c_5\in\Gamma$ |
| 247 | $(1,0,0,\omega^2,1)$ | $c_1+\omega^2c_4+c_5\in\Gamma$ |
| 248 | $(1,0,0,\omega^2,0)$ | $c_1+\omega^2c_4\in\Gamma$ |
| 249 | $(1,0,0,1,\omega)$ | $c_1+c_4+\omega c_5\in\Gamma$ |
| 250 | $(1,0,0,1,\omega^2)$ | $c_1+c_4+\omega^2c_5\in\Gamma$ |
| 251 | $(1,0,0,1,1)$ | $c_1+c_4+c_5\in\Gamma$ |
| 252 | $(1,0,0,1,0)$ | $c_1+c_4\in\Gamma$ |
| 253 | $(1,0,0,0,\omega)$ | $c_1+\omega c_5\in\Gamma$ |
| 254 | $(1,0,0,0,\omega^2)$ | $c_1+\omega^2c_5\in\Gamma$ |
| 255 | $(1,0,0,0,1)$ | $c_1+c_5\in\Gamma$ |
| 256 | $(1,0,0,0,0)$ | $c_1\in\Gamma$ |
| 257 | $(0,1,\omega,\omega,\omega)$ | $c_2+\omega c_3+\omega c_4+\omega c_5\in\Gamma$ |
| 258 | $(0,1,\omega,\omega,\omega^2)$ | $c_2+\omega c_3+\omega c_4+\omega^2c_5\in\Gamma$ |
| 259 | $(0,1,\omega,\omega,1)$ | $c_2+\omega c_3+\omega c_4+c_5\in\Gamma$ |
| 260 | $(0,1,\omega,\omega,0)$ | $c_2+\omega c_3+\omega c_4\in\Gamma$ |
| 261 | $(0,1,\omega,\omega^2,\omega)$ | $c_2+\omega c_3+\omega^2c_4+\omega c_5\in\Gamma$ |
| 262 | $(0,1,\omega,\omega^2,\omega^2)$ | $c_2+\omega c_3+\omega^2c_4+\omega^2c_5\in\Gamma$ |
| 263 | $(0,1,\omega,\omega^2,1)$ | $c_2+\omega c_3+\omega^2c_4+c_5\in\Gamma$ |
| 264 | $(0,1,\omega,\omega^2,0)$ | $c_2+\omega c_3+\omega^2c_4\in\Gamma$ |
| 265 | $(0,1,\omega,1,\omega)$ | $c_2+\omega c_3+c_4+\omega c_5\in\Gamma$ |
| 266 | $(0,1,\omega,1,\omega^2)$ | $c_2+\omega c_3+c_4+\omega^2c_5\in\Gamma$ |
| 267 | $(0,1,\omega,1,1)$ | $c_2+\omega c_3+c_4+c_5\in\Gamma$ |
| 268 | $(0,1,\omega,1,0)$ | $c_2+\omega c_3+c_4\in\Gamma$ |
| 269 | $(0,1,\omega,0,\omega)$ | $c_2+\omega c_3+\omega c_5\in\Gamma$ |
| 270 | $(0,1,\omega,0,\omega^2)$ | $c_2+\omega c_3+\omega^2c_5\in\Gamma$ |
| 271 | $(0,1,\omega,0,1)$ | $c_2+\omega c_3+c_5\in\Gamma$ |
| 272 | $(0,1,\omega,0,0)$ | $c_2+\omega c_3\in\Gamma$ |
| 273 | $(0,1,\omega^2,\omega,\omega)$ | $c_2+\omega^2c_3+\omega c_4+\omega c_5\in\Gamma$ |
| 274 | $(0,1,\omega^2,\omega,\omega^2)$ | $c_2+\omega^2c_3+\omega c_4+\omega^2c_5\in\Gamma$ |
| 275 | $(0,1,\omega^2,\omega,1)$ | $c_2+\omega^2c_3+\omega c_4+c_5\in\Gamma$ |
| 276 | $(0,1,\omega^2,\omega,0)$ | $c_2+\omega^2c_3+\omega c_4\in\Gamma$ |
| 277 | $(0,1,\omega^2,\omega^2,\omega)$ | $c_2+\omega^2c_3+\omega^2c_4+\omega c_5\in\Gamma$ |
| 278 | $(0,1,\omega^2,\omega^2,\omega^2)$ | $c_2+\omega^2c_3+\omega^2c_4+\omega^2c_5\in\Gamma$ |
| 279 | $(0,1,\omega^2,\omega^2,1)$ | $c_2+\omega^2c_3+\omega^2c_4+c_5\in\Gamma$ |
| 280 | $(0,1,\omega^2,\omega^2,0)$ | $c_2+\omega^2c_3+\omega^2c_4\in\Gamma$ |
| 281 | $(0,1,\omega^2,1,\omega)$ | $c_2+\omega^2c_3+c_4+\omega c_5\in\Gamma$ |
| 282 | $(0,1,\omega^2,1,\omega^2)$ | $c_2+\omega^2c_3+c_4+\omega^2c_5\in\Gamma$ |
| 283 | $(0,1,\omega^2,1,1)$ | $c_2+\omega^2c_3+c_4+c_5\in\Gamma$ |
| 284 | $(0,1,\omega^2,1,0)$ | $c_2+\omega^2c_3+c_4\in\Gamma$ |
| 285 | $(0,1,\omega^2,0,\omega)$ | $c_2+\omega^2c_3+\omega c_5\in\Gamma$ |
| 286 | $(0,1,\omega^2,0,\omega^2)$ | $c_2+\omega^2c_3+\omega^2c_5\in\Gamma$ |
| 287 | $(0,1,\omega^2,0,1)$ | $c_2+\omega^2c_3+c_5\in\Gamma$ |
| 288 | $(0,1,\omega^2,0,0)$ | $c_2+\omega^2c_3\in\Gamma$ |
| 289 | $(0,1,1,\omega,\omega)$ | $c_2+c_3+\omega c_4+\omega c_5\in\Gamma$ |
| 290 | $(0,1,1,\omega,\omega^2)$ | $c_2+c_3+\omega c_4+\omega^2c_5\in\Gamma$ |
| 291 | $(0,1,1,\omega,1)$ | $c_2+c_3+\omega c_4+c_5\in\Gamma$ |
| 292 | $(0,1,1,\omega,0)$ | $c_2+c_3+\omega c_4\in\Gamma$ |
| 293 | $(0,1,1,\omega^2,\omega)$ | $c_2+c_3+\omega^2c_4+\omega c_5\in\Gamma$ |
| 294 | $(0,1,1,\omega^2,\omega^2)$ | $c_2+c_3+\omega^2c_4+\omega^2c_5\in\Gamma$ |
| 295 | $(0,1,1,\omega^2,1)$ | $c_2+c_3+\omega^2c_4+c_5\in\Gamma$ |
| 296 | $(0,1,1,\omega^2,0)$ | $c_2+c_3+\omega^2c_4\in\Gamma$ |
| 297 | $(0,1,1,1,\omega)$ | $c_2+c_3+c_4+\omega c_5\in\Gamma$ |
| 298 | $(0,1,1,1,\omega^2)$ | $c_2+c_3+c_4+\omega^2c_5\in\Gamma$ |
| 299 | $(0,1,1,1,1)$ | $c_2+c_3+c_4+c_5\in\Gamma$ |
| 300 | $(0,1,1,1,0)$ | $c_2+c_3+c_4\in\Gamma$ |
| 301 | $(0,1,1,0,\omega)$ | $c_2+c_3+\omega c_5\in\Gamma$ |
| 302 | $(0,1,1,0,\omega^2)$ | $c_2+c_3+\omega^2c_5\in\Gamma$ |
| 303 | $(0,1,1,0,1)$ | $c_2+c_3+c_5\in\Gamma$ |
| 304 | $(0,1,1,0,0)$ | $c_2+c_3\in\Gamma$ |
| 305 | $(0,1,0,\omega,\omega)$ | $c_2+\omega c_4+\omega c_5\in\Gamma$ |
| 306 | $(0,1,0,\omega,\omega^2)$ | $c_2+\omega c_4+\omega^2c_5\in\Gamma$ |
| 307 | $(0,1,0,\omega,1)$ | $c_2+\omega c_4+c_5\in\Gamma$ |
| 308 | $(0,1,0,\omega,0)$ | $c_2+\omega c_4\in\Gamma$ |
| 309 | $(0,1,0,\omega^2,\omega)$ | $c_2+\omega^2c_4+\omega c_5\in\Gamma$ |
| 310 | $(0,1,0,\omega^2,\omega^2)$ | $c_2+\omega^2c_4+\omega^2c_5\in\Gamma$ |
| 311 | $(0,1,0,\omega^2,1)$ | $c_2+\omega^2c_4+c_5\in\Gamma$ |
| 312 | $(0,1,0,\omega^2,0)$ | $c_2+\omega^2c_4\in\Gamma$ |
| 313 | $(0,1,0,1,\omega)$ | $c_2+c_4+\omega c_5\in\Gamma$ |
| 314 | $(0,1,0,1,\omega^2)$ | $c_2+c_4+\omega^2c_5\in\Gamma$ |
| 315 | $(0,1,0,1,1)$ | $c_2+c_4+c_5\in\Gamma$ |
| 316 | $(0,1,0,1,0)$ | $c_2+c_4\in\Gamma$ |
| 317 | $(0,1,0,0,\omega)$ | $c_2+\omega c_5\in\Gamma$ |
| 318 | $(0,1,0,0,\omega^2)$ | $c_2+\omega^2c_5\in\Gamma$ |
| 319 | $(0,1,0,0,1)$ | $c_2+c_5\in\Gamma$ |
| 320 | $(0,1,0,0,0)$ | $c_2\in\Gamma$ |
| 321 | $(0,0,1,\omega,\omega)$ | $c_3+\omega c_4+\omega c_5\in\Gamma$ |
| 322 | $(0,0,1,\omega,\omega^2)$ | $c_3+\omega c_4+\omega^2c_5\in\Gamma$ |
| 323 | $(0,0,1,\omega,1)$ | $c_3+\omega c_4+c_5\in\Gamma$ |
| 324 | $(0,0,1,\omega,0)$ | $c_3+\omega c_4\in\Gamma$ |
| 325 | $(0,0,1,\omega^2,\omega)$ | $c_3+\omega^2c_4+\omega c_5\in\Gamma$ |
| 326 | $(0,0,1,\omega^2,\omega^2)$ | $c_3+\omega^2c_4+\omega^2c_5\in\Gamma$ |
| 327 | $(0,0,1,\omega^2,1)$ | $c_3+\omega^2c_4+c_5\in\Gamma$ |
| 328 | $(0,0,1,\omega^2,0)$ | $c_3+\omega^2c_4\in\Gamma$ |
| 329 | $(0,0,1,1,\omega)$ | $c_3+c_4+\omega c_5\in\Gamma$ |
| 330 | $(0,0,1,1,\omega^2)$ | $c_3+c_4+\omega^2c_5\in\Gamma$ |
| 331 | $(0,0,1,1,1)$ | $c_3+c_4+c_5\in\Gamma$ |
| 332 | $(0,0,1,1,0)$ | $c_3+c_4\in\Gamma$ |
| 333 | $(0,0,1,0,\omega)$ | $c_3+\omega c_5\in\Gamma$ |
| 334 | $(0,0,1,0,\omega^2)$ | $c_3+\omega^2c_5\in\Gamma$ |
| 335 | $(0,0,1,0,1)$ | $c_3+c_5\in\Gamma$ |
| 336 | $(0,0,1,0,0)$ | $c_3\in\Gamma$ |
| 337 | $(0,0,0,1,\omega)$ | $c_4+\omega c_5\in\Gamma$ |
| 338 | $(0,0,0,1,\omega^2)$ | $c_4+\omega^2c_5\in\Gamma$ |
| 339 | $(0,0,0,1,1)$ | $c_4+c_5\in\Gamma$ |
| 340 | $(0,0,0,1,0)$ | $c_4\in\Gamma$ |
| 341 | $(0,0,0,0,1)$ | $c_5\in\Gamma$ |

Let $S$ be the set of indices $j$ for which $ur_j$ belongs to the joint support for some $u\in U$. The required condition holds if and only if the equations indexed by $S$ hold simultaneously. We denote the set of admissible coefficient vectors by $F(S)$.

## Groups

For example, multiplying the last coefficient of a solution of system 1 by $\omega^2$ gives a solution of system 2.

The Julia query gives the complete solution set for each specified system. The following one-row systems illustrate the grouping by permutations and powers of $\omega$. Global group numbers have not been assigned. The problem identifier is `5_quadripotent`. See the [results index](README.md#groups-and-transformations) for the notation.

### One-row systems with no zero column

**Representative** $1_{(1)}$

```math
F(\{1\})=\left\{\left(b-\omega(t_2+\cdots+t_5),t_2,\ldots,t_5\right)\mid b\in\Gamma,\ t_j\in\mathbb C^\times\ (2\le j\le 5),\ \omega(t_2+\cdots+t_5)\ne b\right\}.
```

<details>
<summary>Show 80 members and their transformations</summary>

| Member | $\tau$ |
|:---|:---:|
| $2_{(2)}$ | $(12345,00002)$ |
| $3_{(3)}$ | $(12345,00001)$ |
| $5_{(5)}$ | $(12345,00020)$ |
| $6_{(6)}$ | $(12345,00022)$ |
| $7_{(7)}$ | $(12345,00021)$ |
| $9_{(9)}$ | $(12345,00010)$ |
| $10_{(10)}$ | $(12345,00012)$ |
| $11_{(11)}$ | $(12345,00011)$ |
| $17_{(17)}$ | $(12345,00200)$ |
| $18_{(18)}$ | $(12345,00202)$ |
| $19_{(19)}$ | $(12345,00201)$ |
| $21_{(21)}$ | $(12345,00220)$ |
| $22_{(22)}$ | $(12345,00222)$ |
| $23_{(23)}$ | $(12345,00221)$ |
| $25_{(25)}$ | $(12345,00210)$ |
| $26_{(26)}$ | $(12345,00212)$ |
| $27_{(27)}$ | $(12345,00211)$ |
| $33_{(33)}$ | $(12345,00100)$ |
| $34_{(34)}$ | $(12345,00102)$ |
| $35_{(35)}$ | $(12345,00101)$ |
| $37_{(37)}$ | $(12345,00120)$ |
| $38_{(38)}$ | $(12345,00122)$ |
| $39_{(39)}$ | $(12345,00121)$ |
| $41_{(41)}$ | $(12345,00110)$ |
| $42_{(42)}$ | $(12345,00112)$ |
| $43_{(43)}$ | $(12345,00111)$ |
| $65_{(65)}$ | $(12345,02000)$ |
| $66_{(66)}$ | $(12345,02002)$ |
| $67_{(67)}$ | $(12345,02001)$ |
| $69_{(69)}$ | $(12345,02020)$ |
| $70_{(70)}$ | $(12345,02022)$ |
| $71_{(71)}$ | $(12345,02021)$ |
| $73_{(73)}$ | $(12345,02010)$ |
| $74_{(74)}$ | $(12345,02012)$ |
| $75_{(75)}$ | $(12345,02011)$ |
| $81_{(81)}$ | $(12345,02200)$ |
| $82_{(82)}$ | $(12345,02202)$ |
| $83_{(83)}$ | $(12345,02201)$ |
| $85_{(85)}$ | $(12345,02220)$ |
| $86_{(86)}$ | $(12345,02222)$ |
| $87_{(87)}$ | $(12345,02221)$ |
| $89_{(89)}$ | $(12345,02210)$ |
| $90_{(90)}$ | $(12345,02212)$ |
| $91_{(91)}$ | $(12345,02211)$ |
| $97_{(97)}$ | $(12345,02100)$ |
| $98_{(98)}$ | $(12345,02102)$ |
| $99_{(99)}$ | $(12345,02101)$ |
| $101_{(101)}$ | $(12345,02120)$ |
| $102_{(102)}$ | $(12345,02122)$ |
| $103_{(103)}$ | $(12345,02121)$ |
| $105_{(105)}$ | $(12345,02110)$ |
| $106_{(106)}$ | $(12345,02112)$ |
| $107_{(107)}$ | $(12345,02111)$ |
| $129_{(129)}$ | $(12345,01000)$ |
| $130_{(130)}$ | $(12345,01002)$ |
| $131_{(131)}$ | $(12345,01001)$ |
| $133_{(133)}$ | $(12345,01020)$ |
| $134_{(134)}$ | $(12345,01022)$ |
| $135_{(135)}$ | $(12345,01021)$ |
| $137_{(137)}$ | $(12345,01010)$ |
| $138_{(138)}$ | $(12345,01012)$ |
| $139_{(139)}$ | $(12345,01011)$ |
| $145_{(145)}$ | $(12345,01200)$ |
| $146_{(146)}$ | $(12345,01202)$ |
| $147_{(147)}$ | $(12345,01201)$ |
| $149_{(149)}$ | $(12345,01220)$ |
| $150_{(150)}$ | $(12345,01222)$ |
| $151_{(151)}$ | $(12345,01221)$ |
| $153_{(153)}$ | $(12345,01210)$ |
| $154_{(154)}$ | $(12345,01212)$ |
| $155_{(155)}$ | $(12345,01211)$ |
| $161_{(161)}$ | $(12345,01100)$ |
| $162_{(162)}$ | $(12345,01102)$ |
| $163_{(163)}$ | $(12345,01101)$ |
| $165_{(165)}$ | $(12345,01120)$ |
| $166_{(166)}$ | $(12345,01122)$ |
| $167_{(167)}$ | $(12345,01121)$ |
| $169_{(169)}$ | $(12345,01110)$ |
| $170_{(170)}$ | $(12345,01112)$ |
| $171_{(171)}$ | $(12345,01111)$ |

</details>

## Statistics

<details>
<summary>System counts and group statistics</summary>

| Quantity | Count |
| :--- | ---: |
| One-row equations | 341 |
| All systems | $2^{341}-1$ |
| Systems requiring RREF in Algorithm 1 | 37,867,824,599 |
| Intersections | Not counted |
| Feasible systems | Not enumerated |
| Groups | Not enumerated |
| Groups consisting entirely of overdetermined systems | Not enumerated |
| Groups containing at least one overdetermined system | Not enumerated |

The RREF count is $\sum_{k=1}^5\binom{341}{k}$ for a full run of Algorithm 1. Here we solve specified systems individually.

</details>

## ZMC and NS

<details>
<summary>Systems with a zero column and systems with no admissible solution</summary>

See the [definitions of ZMC and NS](README.md#zmc-and-ns). The two sets may intersect.

### ZMC

The system indexed by $S$ has a zero column if and only if some coordinate vanishes in every row $r_j$ with $j\in S$. Such a system cannot represent nonzero input matrices.

### NS

A system belongs to $\mathrm{NS}$ if and only if $F(S)=\varnothing$. The Julia query returns the empty set for each such system.

</details>

## Julia implementation

[query.jl](../julia%20codes/query.jl)

[Main Results](README.md) · [Julia Implementation](../julia%20codes/README.md) · [Interactive Solver](https://emrekisi.github.io/CommutingMatrixSpectra.jl/)
