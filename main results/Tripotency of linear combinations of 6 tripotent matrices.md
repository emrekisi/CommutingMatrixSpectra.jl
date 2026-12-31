# Tripotency of linear combinations of six commuting tripotent matrices

## Problem

Let $A_1,\ldots,A_6\in\mathbb C^{n\times n}$ be nonzero pairwise commuting tripotent matrices. We determine all $(c_1,\ldots,c_6)\in(\mathbb C^\times)^6$ for which $c_1A_1+\cdots+c_6A_6$ is tripotent. For this purpose, we take $`\Lambda_1=\cdots=\Lambda_6=\Gamma=\{1,0,-1\}`$.

## Results

All positive-dimensional affine families and isolated coefficient vectors have been determined up to the symmetry described in Section 3.5. The grouping of all feasible systems remains incomplete.

We may permute all seven coordinates of $(c_1,\ldots,c_6,-1)$, including the target coordinate, and change the sign of each coordinate independently. We then normalize the last coordinate to $-1$.

See the catalogues of [affine families](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/backup/docs/affine_catalogue.md) and [isolated coefficient vectors](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/v1.0.0/backup/docs/tripotent_isolated.md). The [separate count](../supplementary%20material/counts/six_tripotent.jl) covers systems with 122 to 196 rows. The group numbers in that calculation refer only to this range.

## Finding the solutions

Take rows 122, 284, 338, 356, 362 and 364. They form the identity matrix of order 6. Thus, each $c_j$ belongs to $\Gamma$ and is nonzero.

Run the following command from the `julia codes` directory.

~~~sh
julia query.jl 6_tripotent 122 284 338 356 362 364
~~~

The program gives the $2^6=64$ solutions of system 2889900674186. They form the set $`\{1,-1\}^6`$.

[One-row equations](#one-row-equations) · [Groups](#groups) · [Statistics](#statistics) · [ZMC and NS](#zmc-and-ns) · [Julia implementation](#julia-implementation)

## One-row equations

Since $\Gamma=-\Gamma$, opposite rows yield the same condition on the coefficients. The zero row imposes no restriction. Of the 728 nonzero rows, we retain the 364 whose first nonzero entry is 1.

| $j$ | $r_j$ | Equation |
|---:|:---:|:---|
| 1 | $(1,1,1,1,1,1)$ | $c_1+c_2+c_3+c_4+c_5+c_6\in\Gamma$ |
| 2 | $(1,1,1,1,1,0)$ | $c_1+c_2+c_3+c_4+c_5\in\Gamma$ |
| 3 | $(1,1,1,1,1,-1)$ | $c_1+c_2+c_3+c_4+c_5-c_6\in\Gamma$ |
| 4 | $(1,1,1,1,0,1)$ | $c_1+c_2+c_3+c_4+c_6\in\Gamma$ |
| 5 | $(1,1,1,1,0,0)$ | $c_1+c_2+c_3+c_4\in\Gamma$ |
| 6 | $(1,1,1,1,0,-1)$ | $c_1+c_2+c_3+c_4-c_6\in\Gamma$ |
| 7 | $(1,1,1,1,-1,1)$ | $c_1+c_2+c_3+c_4-c_5+c_6\in\Gamma$ |
| 8 | $(1,1,1,1,-1,0)$ | $c_1+c_2+c_3+c_4-c_5\in\Gamma$ |
| 9 | $(1,1,1,1,-1,-1)$ | $c_1+c_2+c_3+c_4-c_5-c_6\in\Gamma$ |
| 10 | $(1,1,1,0,1,1)$ | $c_1+c_2+c_3+c_5+c_6\in\Gamma$ |
| 11 | $(1,1,1,0,1,0)$ | $c_1+c_2+c_3+c_5\in\Gamma$ |
| 12 | $(1,1,1,0,1,-1)$ | $c_1+c_2+c_3+c_5-c_6\in\Gamma$ |
| 13 | $(1,1,1,0,0,1)$ | $c_1+c_2+c_3+c_6\in\Gamma$ |
| 14 | $(1,1,1,0,0,0)$ | $c_1+c_2+c_3\in\Gamma$ |
| 15 | $(1,1,1,0,0,-1)$ | $c_1+c_2+c_3-c_6\in\Gamma$ |
| 16 | $(1,1,1,0,-1,1)$ | $c_1+c_2+c_3-c_5+c_6\in\Gamma$ |
| 17 | $(1,1,1,0,-1,0)$ | $c_1+c_2+c_3-c_5\in\Gamma$ |
| 18 | $(1,1,1,0,-1,-1)$ | $c_1+c_2+c_3-c_5-c_6\in\Gamma$ |
| 19 | $(1,1,1,-1,1,1)$ | $c_1+c_2+c_3-c_4+c_5+c_6\in\Gamma$ |
| 20 | $(1,1,1,-1,1,0)$ | $c_1+c_2+c_3-c_4+c_5\in\Gamma$ |
| 21 | $(1,1,1,-1,1,-1)$ | $c_1+c_2+c_3-c_4+c_5-c_6\in\Gamma$ |
| 22 | $(1,1,1,-1,0,1)$ | $c_1+c_2+c_3-c_4+c_6\in\Gamma$ |
| 23 | $(1,1,1,-1,0,0)$ | $c_1+c_2+c_3-c_4\in\Gamma$ |
| 24 | $(1,1,1,-1,0,-1)$ | $c_1+c_2+c_3-c_4-c_6\in\Gamma$ |
| 25 | $(1,1,1,-1,-1,1)$ | $c_1+c_2+c_3-c_4-c_5+c_6\in\Gamma$ |
| 26 | $(1,1,1,-1,-1,0)$ | $c_1+c_2+c_3-c_4-c_5\in\Gamma$ |
| 27 | $(1,1,1,-1,-1,-1)$ | $c_1+c_2+c_3-c_4-c_5-c_6\in\Gamma$ |
| 28 | $(1,1,0,1,1,1)$ | $c_1+c_2+c_4+c_5+c_6\in\Gamma$ |
| 29 | $(1,1,0,1,1,0)$ | $c_1+c_2+c_4+c_5\in\Gamma$ |
| 30 | $(1,1,0,1,1,-1)$ | $c_1+c_2+c_4+c_5-c_6\in\Gamma$ |
| 31 | $(1,1,0,1,0,1)$ | $c_1+c_2+c_4+c_6\in\Gamma$ |
| 32 | $(1,1,0,1,0,0)$ | $c_1+c_2+c_4\in\Gamma$ |
| 33 | $(1,1,0,1,0,-1)$ | $c_1+c_2+c_4-c_6\in\Gamma$ |
| 34 | $(1,1,0,1,-1,1)$ | $c_1+c_2+c_4-c_5+c_6\in\Gamma$ |
| 35 | $(1,1,0,1,-1,0)$ | $c_1+c_2+c_4-c_5\in\Gamma$ |
| 36 | $(1,1,0,1,-1,-1)$ | $c_1+c_2+c_4-c_5-c_6\in\Gamma$ |
| 37 | $(1,1,0,0,1,1)$ | $c_1+c_2+c_5+c_6\in\Gamma$ |
| 38 | $(1,1,0,0,1,0)$ | $c_1+c_2+c_5\in\Gamma$ |
| 39 | $(1,1,0,0,1,-1)$ | $c_1+c_2+c_5-c_6\in\Gamma$ |
| 40 | $(1,1,0,0,0,1)$ | $c_1+c_2+c_6\in\Gamma$ |
| 41 | $(1,1,0,0,0,0)$ | $c_1+c_2\in\Gamma$ |
| 42 | $(1,1,0,0,0,-1)$ | $c_1+c_2-c_6\in\Gamma$ |
| 43 | $(1,1,0,0,-1,1)$ | $c_1+c_2-c_5+c_6\in\Gamma$ |
| 44 | $(1,1,0,0,-1,0)$ | $c_1+c_2-c_5\in\Gamma$ |
| 45 | $(1,1,0,0,-1,-1)$ | $c_1+c_2-c_5-c_6\in\Gamma$ |
| 46 | $(1,1,0,-1,1,1)$ | $c_1+c_2-c_4+c_5+c_6\in\Gamma$ |
| 47 | $(1,1,0,-1,1,0)$ | $c_1+c_2-c_4+c_5\in\Gamma$ |
| 48 | $(1,1,0,-1,1,-1)$ | $c_1+c_2-c_4+c_5-c_6\in\Gamma$ |
| 49 | $(1,1,0,-1,0,1)$ | $c_1+c_2-c_4+c_6\in\Gamma$ |
| 50 | $(1,1,0,-1,0,0)$ | $c_1+c_2-c_4\in\Gamma$ |
| 51 | $(1,1,0,-1,0,-1)$ | $c_1+c_2-c_4-c_6\in\Gamma$ |
| 52 | $(1,1,0,-1,-1,1)$ | $c_1+c_2-c_4-c_5+c_6\in\Gamma$ |
| 53 | $(1,1,0,-1,-1,0)$ | $c_1+c_2-c_4-c_5\in\Gamma$ |
| 54 | $(1,1,0,-1,-1,-1)$ | $c_1+c_2-c_4-c_5-c_6\in\Gamma$ |
| 55 | $(1,1,-1,1,1,1)$ | $c_1+c_2-c_3+c_4+c_5+c_6\in\Gamma$ |
| 56 | $(1,1,-1,1,1,0)$ | $c_1+c_2-c_3+c_4+c_5\in\Gamma$ |
| 57 | $(1,1,-1,1,1,-1)$ | $c_1+c_2-c_3+c_4+c_5-c_6\in\Gamma$ |
| 58 | $(1,1,-1,1,0,1)$ | $c_1+c_2-c_3+c_4+c_6\in\Gamma$ |
| 59 | $(1,1,-1,1,0,0)$ | $c_1+c_2-c_3+c_4\in\Gamma$ |
| 60 | $(1,1,-1,1,0,-1)$ | $c_1+c_2-c_3+c_4-c_6\in\Gamma$ |
| 61 | $(1,1,-1,1,-1,1)$ | $c_1+c_2-c_3+c_4-c_5+c_6\in\Gamma$ |
| 62 | $(1,1,-1,1,-1,0)$ | $c_1+c_2-c_3+c_4-c_5\in\Gamma$ |
| 63 | $(1,1,-1,1,-1,-1)$ | $c_1+c_2-c_3+c_4-c_5-c_6\in\Gamma$ |
| 64 | $(1,1,-1,0,1,1)$ | $c_1+c_2-c_3+c_5+c_6\in\Gamma$ |
| 65 | $(1,1,-1,0,1,0)$ | $c_1+c_2-c_3+c_5\in\Gamma$ |
| 66 | $(1,1,-1,0,1,-1)$ | $c_1+c_2-c_3+c_5-c_6\in\Gamma$ |
| 67 | $(1,1,-1,0,0,1)$ | $c_1+c_2-c_3+c_6\in\Gamma$ |
| 68 | $(1,1,-1,0,0,0)$ | $c_1+c_2-c_3\in\Gamma$ |
| 69 | $(1,1,-1,0,0,-1)$ | $c_1+c_2-c_3-c_6\in\Gamma$ |
| 70 | $(1,1,-1,0,-1,1)$ | $c_1+c_2-c_3-c_5+c_6\in\Gamma$ |
| 71 | $(1,1,-1,0,-1,0)$ | $c_1+c_2-c_3-c_5\in\Gamma$ |
| 72 | $(1,1,-1,0,-1,-1)$ | $c_1+c_2-c_3-c_5-c_6\in\Gamma$ |
| 73 | $(1,1,-1,-1,1,1)$ | $c_1+c_2-c_3-c_4+c_5+c_6\in\Gamma$ |
| 74 | $(1,1,-1,-1,1,0)$ | $c_1+c_2-c_3-c_4+c_5\in\Gamma$ |
| 75 | $(1,1,-1,-1,1,-1)$ | $c_1+c_2-c_3-c_4+c_5-c_6\in\Gamma$ |
| 76 | $(1,1,-1,-1,0,1)$ | $c_1+c_2-c_3-c_4+c_6\in\Gamma$ |
| 77 | $(1,1,-1,-1,0,0)$ | $c_1+c_2-c_3-c_4\in\Gamma$ |
| 78 | $(1,1,-1,-1,0,-1)$ | $c_1+c_2-c_3-c_4-c_6\in\Gamma$ |
| 79 | $(1,1,-1,-1,-1,1)$ | $c_1+c_2-c_3-c_4-c_5+c_6\in\Gamma$ |
| 80 | $(1,1,-1,-1,-1,0)$ | $c_1+c_2-c_3-c_4-c_5\in\Gamma$ |
| 81 | $(1,1,-1,-1,-1,-1)$ | $c_1+c_2-c_3-c_4-c_5-c_6\in\Gamma$ |
| 82 | $(1,0,1,1,1,1)$ | $c_1+c_3+c_4+c_5+c_6\in\Gamma$ |
| 83 | $(1,0,1,1,1,0)$ | $c_1+c_3+c_4+c_5\in\Gamma$ |
| 84 | $(1,0,1,1,1,-1)$ | $c_1+c_3+c_4+c_5-c_6\in\Gamma$ |
| 85 | $(1,0,1,1,0,1)$ | $c_1+c_3+c_4+c_6\in\Gamma$ |
| 86 | $(1,0,1,1,0,0)$ | $c_1+c_3+c_4\in\Gamma$ |
| 87 | $(1,0,1,1,0,-1)$ | $c_1+c_3+c_4-c_6\in\Gamma$ |
| 88 | $(1,0,1,1,-1,1)$ | $c_1+c_3+c_4-c_5+c_6\in\Gamma$ |
| 89 | $(1,0,1,1,-1,0)$ | $c_1+c_3+c_4-c_5\in\Gamma$ |
| 90 | $(1,0,1,1,-1,-1)$ | $c_1+c_3+c_4-c_5-c_6\in\Gamma$ |
| 91 | $(1,0,1,0,1,1)$ | $c_1+c_3+c_5+c_6\in\Gamma$ |
| 92 | $(1,0,1,0,1,0)$ | $c_1+c_3+c_5\in\Gamma$ |
| 93 | $(1,0,1,0,1,-1)$ | $c_1+c_3+c_5-c_6\in\Gamma$ |
| 94 | $(1,0,1,0,0,1)$ | $c_1+c_3+c_6\in\Gamma$ |
| 95 | $(1,0,1,0,0,0)$ | $c_1+c_3\in\Gamma$ |
| 96 | $(1,0,1,0,0,-1)$ | $c_1+c_3-c_6\in\Gamma$ |
| 97 | $(1,0,1,0,-1,1)$ | $c_1+c_3-c_5+c_6\in\Gamma$ |
| 98 | $(1,0,1,0,-1,0)$ | $c_1+c_3-c_5\in\Gamma$ |
| 99 | $(1,0,1,0,-1,-1)$ | $c_1+c_3-c_5-c_6\in\Gamma$ |
| 100 | $(1,0,1,-1,1,1)$ | $c_1+c_3-c_4+c_5+c_6\in\Gamma$ |
| 101 | $(1,0,1,-1,1,0)$ | $c_1+c_3-c_4+c_5\in\Gamma$ |
| 102 | $(1,0,1,-1,1,-1)$ | $c_1+c_3-c_4+c_5-c_6\in\Gamma$ |
| 103 | $(1,0,1,-1,0,1)$ | $c_1+c_3-c_4+c_6\in\Gamma$ |
| 104 | $(1,0,1,-1,0,0)$ | $c_1+c_3-c_4\in\Gamma$ |
| 105 | $(1,0,1,-1,0,-1)$ | $c_1+c_3-c_4-c_6\in\Gamma$ |
| 106 | $(1,0,1,-1,-1,1)$ | $c_1+c_3-c_4-c_5+c_6\in\Gamma$ |
| 107 | $(1,0,1,-1,-1,0)$ | $c_1+c_3-c_4-c_5\in\Gamma$ |
| 108 | $(1,0,1,-1,-1,-1)$ | $c_1+c_3-c_4-c_5-c_6\in\Gamma$ |
| 109 | $(1,0,0,1,1,1)$ | $c_1+c_4+c_5+c_6\in\Gamma$ |
| 110 | $(1,0,0,1,1,0)$ | $c_1+c_4+c_5\in\Gamma$ |
| 111 | $(1,0,0,1,1,-1)$ | $c_1+c_4+c_5-c_6\in\Gamma$ |
| 112 | $(1,0,0,1,0,1)$ | $c_1+c_4+c_6\in\Gamma$ |
| 113 | $(1,0,0,1,0,0)$ | $c_1+c_4\in\Gamma$ |
| 114 | $(1,0,0,1,0,-1)$ | $c_1+c_4-c_6\in\Gamma$ |
| 115 | $(1,0,0,1,-1,1)$ | $c_1+c_4-c_5+c_6\in\Gamma$ |
| 116 | $(1,0,0,1,-1,0)$ | $c_1+c_4-c_5\in\Gamma$ |
| 117 | $(1,0,0,1,-1,-1)$ | $c_1+c_4-c_5-c_6\in\Gamma$ |
| 118 | $(1,0,0,0,1,1)$ | $c_1+c_5+c_6\in\Gamma$ |
| 119 | $(1,0,0,0,1,0)$ | $c_1+c_5\in\Gamma$ |
| 120 | $(1,0,0,0,1,-1)$ | $c_1+c_5-c_6\in\Gamma$ |
| 121 | $(1,0,0,0,0,1)$ | $c_1+c_6\in\Gamma$ |
| 122 | $(1,0,0,0,0,0)$ | $c_1\in\Gamma$ |
| 123 | $(1,0,0,0,0,-1)$ | $c_1-c_6\in\Gamma$ |
| 124 | $(1,0,0,0,-1,1)$ | $c_1-c_5+c_6\in\Gamma$ |
| 125 | $(1,0,0,0,-1,0)$ | $c_1-c_5\in\Gamma$ |
| 126 | $(1,0,0,0,-1,-1)$ | $c_1-c_5-c_6\in\Gamma$ |
| 127 | $(1,0,0,-1,1,1)$ | $c_1-c_4+c_5+c_6\in\Gamma$ |
| 128 | $(1,0,0,-1,1,0)$ | $c_1-c_4+c_5\in\Gamma$ |
| 129 | $(1,0,0,-1,1,-1)$ | $c_1-c_4+c_5-c_6\in\Gamma$ |
| 130 | $(1,0,0,-1,0,1)$ | $c_1-c_4+c_6\in\Gamma$ |
| 131 | $(1,0,0,-1,0,0)$ | $c_1-c_4\in\Gamma$ |
| 132 | $(1,0,0,-1,0,-1)$ | $c_1-c_4-c_6\in\Gamma$ |
| 133 | $(1,0,0,-1,-1,1)$ | $c_1-c_4-c_5+c_6\in\Gamma$ |
| 134 | $(1,0,0,-1,-1,0)$ | $c_1-c_4-c_5\in\Gamma$ |
| 135 | $(1,0,0,-1,-1,-1)$ | $c_1-c_4-c_5-c_6\in\Gamma$ |
| 136 | $(1,0,-1,1,1,1)$ | $c_1-c_3+c_4+c_5+c_6\in\Gamma$ |
| 137 | $(1,0,-1,1,1,0)$ | $c_1-c_3+c_4+c_5\in\Gamma$ |
| 138 | $(1,0,-1,1,1,-1)$ | $c_1-c_3+c_4+c_5-c_6\in\Gamma$ |
| 139 | $(1,0,-1,1,0,1)$ | $c_1-c_3+c_4+c_6\in\Gamma$ |
| 140 | $(1,0,-1,1,0,0)$ | $c_1-c_3+c_4\in\Gamma$ |
| 141 | $(1,0,-1,1,0,-1)$ | $c_1-c_3+c_4-c_6\in\Gamma$ |
| 142 | $(1,0,-1,1,-1,1)$ | $c_1-c_3+c_4-c_5+c_6\in\Gamma$ |
| 143 | $(1,0,-1,1,-1,0)$ | $c_1-c_3+c_4-c_5\in\Gamma$ |
| 144 | $(1,0,-1,1,-1,-1)$ | $c_1-c_3+c_4-c_5-c_6\in\Gamma$ |
| 145 | $(1,0,-1,0,1,1)$ | $c_1-c_3+c_5+c_6\in\Gamma$ |
| 146 | $(1,0,-1,0,1,0)$ | $c_1-c_3+c_5\in\Gamma$ |
| 147 | $(1,0,-1,0,1,-1)$ | $c_1-c_3+c_5-c_6\in\Gamma$ |
| 148 | $(1,0,-1,0,0,1)$ | $c_1-c_3+c_6\in\Gamma$ |
| 149 | $(1,0,-1,0,0,0)$ | $c_1-c_3\in\Gamma$ |
| 150 | $(1,0,-1,0,0,-1)$ | $c_1-c_3-c_6\in\Gamma$ |
| 151 | $(1,0,-1,0,-1,1)$ | $c_1-c_3-c_5+c_6\in\Gamma$ |
| 152 | $(1,0,-1,0,-1,0)$ | $c_1-c_3-c_5\in\Gamma$ |
| 153 | $(1,0,-1,0,-1,-1)$ | $c_1-c_3-c_5-c_6\in\Gamma$ |
| 154 | $(1,0,-1,-1,1,1)$ | $c_1-c_3-c_4+c_5+c_6\in\Gamma$ |
| 155 | $(1,0,-1,-1,1,0)$ | $c_1-c_3-c_4+c_5\in\Gamma$ |
| 156 | $(1,0,-1,-1,1,-1)$ | $c_1-c_3-c_4+c_5-c_6\in\Gamma$ |
| 157 | $(1,0,-1,-1,0,1)$ | $c_1-c_3-c_4+c_6\in\Gamma$ |
| 158 | $(1,0,-1,-1,0,0)$ | $c_1-c_3-c_4\in\Gamma$ |
| 159 | $(1,0,-1,-1,0,-1)$ | $c_1-c_3-c_4-c_6\in\Gamma$ |
| 160 | $(1,0,-1,-1,-1,1)$ | $c_1-c_3-c_4-c_5+c_6\in\Gamma$ |
| 161 | $(1,0,-1,-1,-1,0)$ | $c_1-c_3-c_4-c_5\in\Gamma$ |
| 162 | $(1,0,-1,-1,-1,-1)$ | $c_1-c_3-c_4-c_5-c_6\in\Gamma$ |
| 163 | $(1,-1,1,1,1,1)$ | $c_1-c_2+c_3+c_4+c_5+c_6\in\Gamma$ |
| 164 | $(1,-1,1,1,1,0)$ | $c_1-c_2+c_3+c_4+c_5\in\Gamma$ |
| 165 | $(1,-1,1,1,1,-1)$ | $c_1-c_2+c_3+c_4+c_5-c_6\in\Gamma$ |
| 166 | $(1,-1,1,1,0,1)$ | $c_1-c_2+c_3+c_4+c_6\in\Gamma$ |
| 167 | $(1,-1,1,1,0,0)$ | $c_1-c_2+c_3+c_4\in\Gamma$ |
| 168 | $(1,-1,1,1,0,-1)$ | $c_1-c_2+c_3+c_4-c_6\in\Gamma$ |
| 169 | $(1,-1,1,1,-1,1)$ | $c_1-c_2+c_3+c_4-c_5+c_6\in\Gamma$ |
| 170 | $(1,-1,1,1,-1,0)$ | $c_1-c_2+c_3+c_4-c_5\in\Gamma$ |
| 171 | $(1,-1,1,1,-1,-1)$ | $c_1-c_2+c_3+c_4-c_5-c_6\in\Gamma$ |
| 172 | $(1,-1,1,0,1,1)$ | $c_1-c_2+c_3+c_5+c_6\in\Gamma$ |
| 173 | $(1,-1,1,0,1,0)$ | $c_1-c_2+c_3+c_5\in\Gamma$ |
| 174 | $(1,-1,1,0,1,-1)$ | $c_1-c_2+c_3+c_5-c_6\in\Gamma$ |
| 175 | $(1,-1,1,0,0,1)$ | $c_1-c_2+c_3+c_6\in\Gamma$ |
| 176 | $(1,-1,1,0,0,0)$ | $c_1-c_2+c_3\in\Gamma$ |
| 177 | $(1,-1,1,0,0,-1)$ | $c_1-c_2+c_3-c_6\in\Gamma$ |
| 178 | $(1,-1,1,0,-1,1)$ | $c_1-c_2+c_3-c_5+c_6\in\Gamma$ |
| 179 | $(1,-1,1,0,-1,0)$ | $c_1-c_2+c_3-c_5\in\Gamma$ |
| 180 | $(1,-1,1,0,-1,-1)$ | $c_1-c_2+c_3-c_5-c_6\in\Gamma$ |
| 181 | $(1,-1,1,-1,1,1)$ | $c_1-c_2+c_3-c_4+c_5+c_6\in\Gamma$ |
| 182 | $(1,-1,1,-1,1,0)$ | $c_1-c_2+c_3-c_4+c_5\in\Gamma$ |
| 183 | $(1,-1,1,-1,1,-1)$ | $c_1-c_2+c_3-c_4+c_5-c_6\in\Gamma$ |
| 184 | $(1,-1,1,-1,0,1)$ | $c_1-c_2+c_3-c_4+c_6\in\Gamma$ |
| 185 | $(1,-1,1,-1,0,0)$ | $c_1-c_2+c_3-c_4\in\Gamma$ |
| 186 | $(1,-1,1,-1,0,-1)$ | $c_1-c_2+c_3-c_4-c_6\in\Gamma$ |
| 187 | $(1,-1,1,-1,-1,1)$ | $c_1-c_2+c_3-c_4-c_5+c_6\in\Gamma$ |
| 188 | $(1,-1,1,-1,-1,0)$ | $c_1-c_2+c_3-c_4-c_5\in\Gamma$ |
| 189 | $(1,-1,1,-1,-1,-1)$ | $c_1-c_2+c_3-c_4-c_5-c_6\in\Gamma$ |
| 190 | $(1,-1,0,1,1,1)$ | $c_1-c_2+c_4+c_5+c_6\in\Gamma$ |
| 191 | $(1,-1,0,1,1,0)$ | $c_1-c_2+c_4+c_5\in\Gamma$ |
| 192 | $(1,-1,0,1,1,-1)$ | $c_1-c_2+c_4+c_5-c_6\in\Gamma$ |
| 193 | $(1,-1,0,1,0,1)$ | $c_1-c_2+c_4+c_6\in\Gamma$ |
| 194 | $(1,-1,0,1,0,0)$ | $c_1-c_2+c_4\in\Gamma$ |
| 195 | $(1,-1,0,1,0,-1)$ | $c_1-c_2+c_4-c_6\in\Gamma$ |
| 196 | $(1,-1,0,1,-1,1)$ | $c_1-c_2+c_4-c_5+c_6\in\Gamma$ |
| 197 | $(1,-1,0,1,-1,0)$ | $c_1-c_2+c_4-c_5\in\Gamma$ |
| 198 | $(1,-1,0,1,-1,-1)$ | $c_1-c_2+c_4-c_5-c_6\in\Gamma$ |
| 199 | $(1,-1,0,0,1,1)$ | $c_1-c_2+c_5+c_6\in\Gamma$ |
| 200 | $(1,-1,0,0,1,0)$ | $c_1-c_2+c_5\in\Gamma$ |
| 201 | $(1,-1,0,0,1,-1)$ | $c_1-c_2+c_5-c_6\in\Gamma$ |
| 202 | $(1,-1,0,0,0,1)$ | $c_1-c_2+c_6\in\Gamma$ |
| 203 | $(1,-1,0,0,0,0)$ | $c_1-c_2\in\Gamma$ |
| 204 | $(1,-1,0,0,0,-1)$ | $c_1-c_2-c_6\in\Gamma$ |
| 205 | $(1,-1,0,0,-1,1)$ | $c_1-c_2-c_5+c_6\in\Gamma$ |
| 206 | $(1,-1,0,0,-1,0)$ | $c_1-c_2-c_5\in\Gamma$ |
| 207 | $(1,-1,0,0,-1,-1)$ | $c_1-c_2-c_5-c_6\in\Gamma$ |
| 208 | $(1,-1,0,-1,1,1)$ | $c_1-c_2-c_4+c_5+c_6\in\Gamma$ |
| 209 | $(1,-1,0,-1,1,0)$ | $c_1-c_2-c_4+c_5\in\Gamma$ |
| 210 | $(1,-1,0,-1,1,-1)$ | $c_1-c_2-c_4+c_5-c_6\in\Gamma$ |
| 211 | $(1,-1,0,-1,0,1)$ | $c_1-c_2-c_4+c_6\in\Gamma$ |
| 212 | $(1,-1,0,-1,0,0)$ | $c_1-c_2-c_4\in\Gamma$ |
| 213 | $(1,-1,0,-1,0,-1)$ | $c_1-c_2-c_4-c_6\in\Gamma$ |
| 214 | $(1,-1,0,-1,-1,1)$ | $c_1-c_2-c_4-c_5+c_6\in\Gamma$ |
| 215 | $(1,-1,0,-1,-1,0)$ | $c_1-c_2-c_4-c_5\in\Gamma$ |
| 216 | $(1,-1,0,-1,-1,-1)$ | $c_1-c_2-c_4-c_5-c_6\in\Gamma$ |
| 217 | $(1,-1,-1,1,1,1)$ | $c_1-c_2-c_3+c_4+c_5+c_6\in\Gamma$ |
| 218 | $(1,-1,-1,1,1,0)$ | $c_1-c_2-c_3+c_4+c_5\in\Gamma$ |
| 219 | $(1,-1,-1,1,1,-1)$ | $c_1-c_2-c_3+c_4+c_5-c_6\in\Gamma$ |
| 220 | $(1,-1,-1,1,0,1)$ | $c_1-c_2-c_3+c_4+c_6\in\Gamma$ |
| 221 | $(1,-1,-1,1,0,0)$ | $c_1-c_2-c_3+c_4\in\Gamma$ |
| 222 | $(1,-1,-1,1,0,-1)$ | $c_1-c_2-c_3+c_4-c_6\in\Gamma$ |
| 223 | $(1,-1,-1,1,-1,1)$ | $c_1-c_2-c_3+c_4-c_5+c_6\in\Gamma$ |
| 224 | $(1,-1,-1,1,-1,0)$ | $c_1-c_2-c_3+c_4-c_5\in\Gamma$ |
| 225 | $(1,-1,-1,1,-1,-1)$ | $c_1-c_2-c_3+c_4-c_5-c_6\in\Gamma$ |
| 226 | $(1,-1,-1,0,1,1)$ | $c_1-c_2-c_3+c_5+c_6\in\Gamma$ |
| 227 | $(1,-1,-1,0,1,0)$ | $c_1-c_2-c_3+c_5\in\Gamma$ |
| 228 | $(1,-1,-1,0,1,-1)$ | $c_1-c_2-c_3+c_5-c_6\in\Gamma$ |
| 229 | $(1,-1,-1,0,0,1)$ | $c_1-c_2-c_3+c_6\in\Gamma$ |
| 230 | $(1,-1,-1,0,0,0)$ | $c_1-c_2-c_3\in\Gamma$ |
| 231 | $(1,-1,-1,0,0,-1)$ | $c_1-c_2-c_3-c_6\in\Gamma$ |
| 232 | $(1,-1,-1,0,-1,1)$ | $c_1-c_2-c_3-c_5+c_6\in\Gamma$ |
| 233 | $(1,-1,-1,0,-1,0)$ | $c_1-c_2-c_3-c_5\in\Gamma$ |
| 234 | $(1,-1,-1,0,-1,-1)$ | $c_1-c_2-c_3-c_5-c_6\in\Gamma$ |
| 235 | $(1,-1,-1,-1,1,1)$ | $c_1-c_2-c_3-c_4+c_5+c_6\in\Gamma$ |
| 236 | $(1,-1,-1,-1,1,0)$ | $c_1-c_2-c_3-c_4+c_5\in\Gamma$ |
| 237 | $(1,-1,-1,-1,1,-1)$ | $c_1-c_2-c_3-c_4+c_5-c_6\in\Gamma$ |
| 238 | $(1,-1,-1,-1,0,1)$ | $c_1-c_2-c_3-c_4+c_6\in\Gamma$ |
| 239 | $(1,-1,-1,-1,0,0)$ | $c_1-c_2-c_3-c_4\in\Gamma$ |
| 240 | $(1,-1,-1,-1,0,-1)$ | $c_1-c_2-c_3-c_4-c_6\in\Gamma$ |
| 241 | $(1,-1,-1,-1,-1,1)$ | $c_1-c_2-c_3-c_4-c_5+c_6\in\Gamma$ |
| 242 | $(1,-1,-1,-1,-1,0)$ | $c_1-c_2-c_3-c_4-c_5\in\Gamma$ |
| 243 | $(1,-1,-1,-1,-1,-1)$ | $c_1-c_2-c_3-c_4-c_5-c_6\in\Gamma$ |
| 244 | $(0,1,1,1,1,1)$ | $c_2+c_3+c_4+c_5+c_6\in\Gamma$ |
| 245 | $(0,1,1,1,1,0)$ | $c_2+c_3+c_4+c_5\in\Gamma$ |
| 246 | $(0,1,1,1,1,-1)$ | $c_2+c_3+c_4+c_5-c_6\in\Gamma$ |
| 247 | $(0,1,1,1,0,1)$ | $c_2+c_3+c_4+c_6\in\Gamma$ |
| 248 | $(0,1,1,1,0,0)$ | $c_2+c_3+c_4\in\Gamma$ |
| 249 | $(0,1,1,1,0,-1)$ | $c_2+c_3+c_4-c_6\in\Gamma$ |
| 250 | $(0,1,1,1,-1,1)$ | $c_2+c_3+c_4-c_5+c_6\in\Gamma$ |
| 251 | $(0,1,1,1,-1,0)$ | $c_2+c_3+c_4-c_5\in\Gamma$ |
| 252 | $(0,1,1,1,-1,-1)$ | $c_2+c_3+c_4-c_5-c_6\in\Gamma$ |
| 253 | $(0,1,1,0,1,1)$ | $c_2+c_3+c_5+c_6\in\Gamma$ |
| 254 | $(0,1,1,0,1,0)$ | $c_2+c_3+c_5\in\Gamma$ |
| 255 | $(0,1,1,0,1,-1)$ | $c_2+c_3+c_5-c_6\in\Gamma$ |
| 256 | $(0,1,1,0,0,1)$ | $c_2+c_3+c_6\in\Gamma$ |
| 257 | $(0,1,1,0,0,0)$ | $c_2+c_3\in\Gamma$ |
| 258 | $(0,1,1,0,0,-1)$ | $c_2+c_3-c_6\in\Gamma$ |
| 259 | $(0,1,1,0,-1,1)$ | $c_2+c_3-c_5+c_6\in\Gamma$ |
| 260 | $(0,1,1,0,-1,0)$ | $c_2+c_3-c_5\in\Gamma$ |
| 261 | $(0,1,1,0,-1,-1)$ | $c_2+c_3-c_5-c_6\in\Gamma$ |
| 262 | $(0,1,1,-1,1,1)$ | $c_2+c_3-c_4+c_5+c_6\in\Gamma$ |
| 263 | $(0,1,1,-1,1,0)$ | $c_2+c_3-c_4+c_5\in\Gamma$ |
| 264 | $(0,1,1,-1,1,-1)$ | $c_2+c_3-c_4+c_5-c_6\in\Gamma$ |
| 265 | $(0,1,1,-1,0,1)$ | $c_2+c_3-c_4+c_6\in\Gamma$ |
| 266 | $(0,1,1,-1,0,0)$ | $c_2+c_3-c_4\in\Gamma$ |
| 267 | $(0,1,1,-1,0,-1)$ | $c_2+c_3-c_4-c_6\in\Gamma$ |
| 268 | $(0,1,1,-1,-1,1)$ | $c_2+c_3-c_4-c_5+c_6\in\Gamma$ |
| 269 | $(0,1,1,-1,-1,0)$ | $c_2+c_3-c_4-c_5\in\Gamma$ |
| 270 | $(0,1,1,-1,-1,-1)$ | $c_2+c_3-c_4-c_5-c_6\in\Gamma$ |
| 271 | $(0,1,0,1,1,1)$ | $c_2+c_4+c_5+c_6\in\Gamma$ |
| 272 | $(0,1,0,1,1,0)$ | $c_2+c_4+c_5\in\Gamma$ |
| 273 | $(0,1,0,1,1,-1)$ | $c_2+c_4+c_5-c_6\in\Gamma$ |
| 274 | $(0,1,0,1,0,1)$ | $c_2+c_4+c_6\in\Gamma$ |
| 275 | $(0,1,0,1,0,0)$ | $c_2+c_4\in\Gamma$ |
| 276 | $(0,1,0,1,0,-1)$ | $c_2+c_4-c_6\in\Gamma$ |
| 277 | $(0,1,0,1,-1,1)$ | $c_2+c_4-c_5+c_6\in\Gamma$ |
| 278 | $(0,1,0,1,-1,0)$ | $c_2+c_4-c_5\in\Gamma$ |
| 279 | $(0,1,0,1,-1,-1)$ | $c_2+c_4-c_5-c_6\in\Gamma$ |
| 280 | $(0,1,0,0,1,1)$ | $c_2+c_5+c_6\in\Gamma$ |
| 281 | $(0,1,0,0,1,0)$ | $c_2+c_5\in\Gamma$ |
| 282 | $(0,1,0,0,1,-1)$ | $c_2+c_5-c_6\in\Gamma$ |
| 283 | $(0,1,0,0,0,1)$ | $c_2+c_6\in\Gamma$ |
| 284 | $(0,1,0,0,0,0)$ | $c_2\in\Gamma$ |
| 285 | $(0,1,0,0,0,-1)$ | $c_2-c_6\in\Gamma$ |
| 286 | $(0,1,0,0,-1,1)$ | $c_2-c_5+c_6\in\Gamma$ |
| 287 | $(0,1,0,0,-1,0)$ | $c_2-c_5\in\Gamma$ |
| 288 | $(0,1,0,0,-1,-1)$ | $c_2-c_5-c_6\in\Gamma$ |
| 289 | $(0,1,0,-1,1,1)$ | $c_2-c_4+c_5+c_6\in\Gamma$ |
| 290 | $(0,1,0,-1,1,0)$ | $c_2-c_4+c_5\in\Gamma$ |
| 291 | $(0,1,0,-1,1,-1)$ | $c_2-c_4+c_5-c_6\in\Gamma$ |
| 292 | $(0,1,0,-1,0,1)$ | $c_2-c_4+c_6\in\Gamma$ |
| 293 | $(0,1,0,-1,0,0)$ | $c_2-c_4\in\Gamma$ |
| 294 | $(0,1,0,-1,0,-1)$ | $c_2-c_4-c_6\in\Gamma$ |
| 295 | $(0,1,0,-1,-1,1)$ | $c_2-c_4-c_5+c_6\in\Gamma$ |
| 296 | $(0,1,0,-1,-1,0)$ | $c_2-c_4-c_5\in\Gamma$ |
| 297 | $(0,1,0,-1,-1,-1)$ | $c_2-c_4-c_5-c_6\in\Gamma$ |
| 298 | $(0,1,-1,1,1,1)$ | $c_2-c_3+c_4+c_5+c_6\in\Gamma$ |
| 299 | $(0,1,-1,1,1,0)$ | $c_2-c_3+c_4+c_5\in\Gamma$ |
| 300 | $(0,1,-1,1,1,-1)$ | $c_2-c_3+c_4+c_5-c_6\in\Gamma$ |
| 301 | $(0,1,-1,1,0,1)$ | $c_2-c_3+c_4+c_6\in\Gamma$ |
| 302 | $(0,1,-1,1,0,0)$ | $c_2-c_3+c_4\in\Gamma$ |
| 303 | $(0,1,-1,1,0,-1)$ | $c_2-c_3+c_4-c_6\in\Gamma$ |
| 304 | $(0,1,-1,1,-1,1)$ | $c_2-c_3+c_4-c_5+c_6\in\Gamma$ |
| 305 | $(0,1,-1,1,-1,0)$ | $c_2-c_3+c_4-c_5\in\Gamma$ |
| 306 | $(0,1,-1,1,-1,-1)$ | $c_2-c_3+c_4-c_5-c_6\in\Gamma$ |
| 307 | $(0,1,-1,0,1,1)$ | $c_2-c_3+c_5+c_6\in\Gamma$ |
| 308 | $(0,1,-1,0,1,0)$ | $c_2-c_3+c_5\in\Gamma$ |
| 309 | $(0,1,-1,0,1,-1)$ | $c_2-c_3+c_5-c_6\in\Gamma$ |
| 310 | $(0,1,-1,0,0,1)$ | $c_2-c_3+c_6\in\Gamma$ |
| 311 | $(0,1,-1,0,0,0)$ | $c_2-c_3\in\Gamma$ |
| 312 | $(0,1,-1,0,0,-1)$ | $c_2-c_3-c_6\in\Gamma$ |
| 313 | $(0,1,-1,0,-1,1)$ | $c_2-c_3-c_5+c_6\in\Gamma$ |
| 314 | $(0,1,-1,0,-1,0)$ | $c_2-c_3-c_5\in\Gamma$ |
| 315 | $(0,1,-1,0,-1,-1)$ | $c_2-c_3-c_5-c_6\in\Gamma$ |
| 316 | $(0,1,-1,-1,1,1)$ | $c_2-c_3-c_4+c_5+c_6\in\Gamma$ |
| 317 | $(0,1,-1,-1,1,0)$ | $c_2-c_3-c_4+c_5\in\Gamma$ |
| 318 | $(0,1,-1,-1,1,-1)$ | $c_2-c_3-c_4+c_5-c_6\in\Gamma$ |
| 319 | $(0,1,-1,-1,0,1)$ | $c_2-c_3-c_4+c_6\in\Gamma$ |
| 320 | $(0,1,-1,-1,0,0)$ | $c_2-c_3-c_4\in\Gamma$ |
| 321 | $(0,1,-1,-1,0,-1)$ | $c_2-c_3-c_4-c_6\in\Gamma$ |
| 322 | $(0,1,-1,-1,-1,1)$ | $c_2-c_3-c_4-c_5+c_6\in\Gamma$ |
| 323 | $(0,1,-1,-1,-1,0)$ | $c_2-c_3-c_4-c_5\in\Gamma$ |
| 324 | $(0,1,-1,-1,-1,-1)$ | $c_2-c_3-c_4-c_5-c_6\in\Gamma$ |
| 325 | $(0,0,1,1,1,1)$ | $c_3+c_4+c_5+c_6\in\Gamma$ |
| 326 | $(0,0,1,1,1,0)$ | $c_3+c_4+c_5\in\Gamma$ |
| 327 | $(0,0,1,1,1,-1)$ | $c_3+c_4+c_5-c_6\in\Gamma$ |
| 328 | $(0,0,1,1,0,1)$ | $c_3+c_4+c_6\in\Gamma$ |
| 329 | $(0,0,1,1,0,0)$ | $c_3+c_4\in\Gamma$ |
| 330 | $(0,0,1,1,0,-1)$ | $c_3+c_4-c_6\in\Gamma$ |
| 331 | $(0,0,1,1,-1,1)$ | $c_3+c_4-c_5+c_6\in\Gamma$ |
| 332 | $(0,0,1,1,-1,0)$ | $c_3+c_4-c_5\in\Gamma$ |
| 333 | $(0,0,1,1,-1,-1)$ | $c_3+c_4-c_5-c_6\in\Gamma$ |
| 334 | $(0,0,1,0,1,1)$ | $c_3+c_5+c_6\in\Gamma$ |
| 335 | $(0,0,1,0,1,0)$ | $c_3+c_5\in\Gamma$ |
| 336 | $(0,0,1,0,1,-1)$ | $c_3+c_5-c_6\in\Gamma$ |
| 337 | $(0,0,1,0,0,1)$ | $c_3+c_6\in\Gamma$ |
| 338 | $(0,0,1,0,0,0)$ | $c_3\in\Gamma$ |
| 339 | $(0,0,1,0,0,-1)$ | $c_3-c_6\in\Gamma$ |
| 340 | $(0,0,1,0,-1,1)$ | $c_3-c_5+c_6\in\Gamma$ |
| 341 | $(0,0,1,0,-1,0)$ | $c_3-c_5\in\Gamma$ |
| 342 | $(0,0,1,0,-1,-1)$ | $c_3-c_5-c_6\in\Gamma$ |
| 343 | $(0,0,1,-1,1,1)$ | $c_3-c_4+c_5+c_6\in\Gamma$ |
| 344 | $(0,0,1,-1,1,0)$ | $c_3-c_4+c_5\in\Gamma$ |
| 345 | $(0,0,1,-1,1,-1)$ | $c_3-c_4+c_5-c_6\in\Gamma$ |
| 346 | $(0,0,1,-1,0,1)$ | $c_3-c_4+c_6\in\Gamma$ |
| 347 | $(0,0,1,-1,0,0)$ | $c_3-c_4\in\Gamma$ |
| 348 | $(0,0,1,-1,0,-1)$ | $c_3-c_4-c_6\in\Gamma$ |
| 349 | $(0,0,1,-1,-1,1)$ | $c_3-c_4-c_5+c_6\in\Gamma$ |
| 350 | $(0,0,1,-1,-1,0)$ | $c_3-c_4-c_5\in\Gamma$ |
| 351 | $(0,0,1,-1,-1,-1)$ | $c_3-c_4-c_5-c_6\in\Gamma$ |
| 352 | $(0,0,0,1,1,1)$ | $c_4+c_5+c_6\in\Gamma$ |
| 353 | $(0,0,0,1,1,0)$ | $c_4+c_5\in\Gamma$ |
| 354 | $(0,0,0,1,1,-1)$ | $c_4+c_5-c_6\in\Gamma$ |
| 355 | $(0,0,0,1,0,1)$ | $c_4+c_6\in\Gamma$ |
| 356 | $(0,0,0,1,0,0)$ | $c_4\in\Gamma$ |
| 357 | $(0,0,0,1,0,-1)$ | $c_4-c_6\in\Gamma$ |
| 358 | $(0,0,0,1,-1,1)$ | $c_4-c_5+c_6\in\Gamma$ |
| 359 | $(0,0,0,1,-1,0)$ | $c_4-c_5\in\Gamma$ |
| 360 | $(0,0,0,1,-1,-1)$ | $c_4-c_5-c_6\in\Gamma$ |
| 361 | $(0,0,0,0,1,1)$ | $c_5+c_6\in\Gamma$ |
| 362 | $(0,0,0,0,1,0)$ | $c_5\in\Gamma$ |
| 363 | $(0,0,0,0,1,-1)$ | $c_5-c_6\in\Gamma$ |
| 364 | $(0,0,0,0,0,1)$ | $c_6\in\Gamma$ |

Let $S$ be the set of indices $j$ for which $r_j$ or $-r_j$ belongs to the joint support. The required condition holds if and only if the equations indexed by $S$ hold simultaneously. We denote the set of admissible coefficient vectors by $F(S)$.

## Groups

For example, changing the sign of the last coefficient takes the solutions of system 1 to those of system 3.

The Julia query gives the complete solution set for each specified system. The following one-row systems illustrate the grouping by signed permutations. Global group numbers have not been assigned. The problem identifier is `6_tripotent`.

### One-row systems with no zero column

**Representative** $1_{(1)}$

```math
F(\{1\})=\left\{\left(b-(t_2+\cdots+t_6),t_2,\ldots,t_6\right)\mid b\in\Gamma,\ t_j\in\mathbb C^\times\ (2\le j\le 6),\ (t_2+\cdots+t_6)\ne b\right\}.
```

| Member | $\tau$ |
|:---|:---:|
| $3_{(3)}$ | $(1,2,3,4,5,-6)$ |
| $7_{(7)}$ | $(1,2,3,4,-5,6)$ |
| $9_{(9)}$ | $(1,2,3,4,-5,-6)$ |
| $19_{(19)}$ | $(1,2,3,-4,5,6)$ |
| $21_{(21)}$ | $(1,2,3,-4,5,-6)$ |
| $25_{(25)}$ | $(1,2,3,-4,-5,6)$ |
| $27_{(27)}$ | $(1,2,3,-4,-5,-6)$ |
| $55_{(55)}$ | $(1,2,-3,4,5,6)$ |
| $57_{(57)}$ | $(1,2,-3,4,5,-6)$ |
| $61_{(61)}$ | $(1,2,-3,4,-5,6)$ |
| $63_{(63)}$ | $(1,2,-3,4,-5,-6)$ |
| $73_{(73)}$ | $(1,2,-3,-4,5,6)$ |
| $75_{(75)}$ | $(1,2,-3,-4,5,-6)$ |
| $79_{(79)}$ | $(1,2,-3,-4,-5,6)$ |
| $81_{(81)}$ | $(1,2,-3,-4,-5,-6)$ |
| $163_{(163)}$ | $(1,-2,3,4,5,6)$ |
| $165_{(165)}$ | $(1,-2,3,4,5,-6)$ |
| $169_{(169)}$ | $(1,-2,3,4,-5,6)$ |
| $171_{(171)}$ | $(1,-2,3,4,-5,-6)$ |
| $181_{(181)}$ | $(1,-2,3,-4,5,6)$ |
| $183_{(183)}$ | $(1,-2,3,-4,5,-6)$ |
| $187_{(187)}$ | $(1,-2,3,-4,-5,6)$ |
| $189_{(189)}$ | $(1,-2,3,-4,-5,-6)$ |
| $217_{(217)}$ | $(1,-2,-3,4,5,6)$ |
| $219_{(219)}$ | $(1,-2,-3,4,5,-6)$ |
| $223_{(223)}$ | $(1,-2,-3,4,-5,6)$ |
| $225_{(225)}$ | $(1,-2,-3,4,-5,-6)$ |
| $235_{(235)}$ | $(1,-2,-3,-4,5,6)$ |
| $237_{(237)}$ | $(1,-2,-3,-4,5,-6)$ |
| $241_{(241)}$ | $(1,-2,-3,-4,-5,6)$ |
| $243_{(243)}$ | $(1,-2,-3,-4,-5,-6)$ |

## Statistics

<details>
<summary>System counts and group statistics</summary>

| Quantity | Count |
| :--- | ---: |
| One-row equations | 364 |
| All systems | $2^{364}-1$ |
| Systems requiring RREF in Algorithm 1 | 3,152,005,017,525 |
| Intersections | Not counted |
| Feasible systems | Not enumerated |
| Groups | Not enumerated |
| Groups consisting entirely of overdetermined systems | Not enumerated |
| Groups containing at least one overdetermined system | Not enumerated |

The RREF count is $\sum_{k=1}^6\binom{364}{k}$ for a full run of Algorithm 1. Here we solve specified systems individually.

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
