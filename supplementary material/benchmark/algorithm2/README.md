# Algorithm 2

[Algorithm 2](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/algorithm2.jl) groups feasible systems by their closures. The program [run_a2.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/benchmark/algorithm2/run_a2.jl) writes a table to `A2.tsv` showing how many systems of each size belong to each group. For the individual systems and their solutions, see [Main Results](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/README.md).

## Three tripotent matrices

Run the following command from the repository root. We used Julia 1.12.1 with four computation threads.

~~~sh
julia --startup-file=no --history-file=no -t 4,0 "supplementary material/benchmark/algorithm2/run_a2.jl" 3_tripotent results_3T
~~~

The program creates `results_3T/A2.tsv`. If the file already exists, choose another output directory.

The constant `CASES` in [algorithm2.jl](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/algorithm2.jl) lists the problem names accepted by `run_a2.jl`. For five tripotent matrices, we use a [separate program](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/counts/five_tripotent.jl).

## Reading A2.tsv

Each row corresponds to one orbit of closures. Since the input matrices in Section 3.3 are nonzero, we retain only systems with no zero column.

| Systems considered | Groups | Feasible systems |
|---|---:|---:|
| All feasible systems | 53 | 1,899 |
| Systems with no zero column (`listed = 1`) | 47 | 1,866 |

Count the rows with `listed = 1` to obtain the number of groups. Sum `members` over these rows to obtain the number of systems. In 18 of the 47 groups, `min_k > 3`. Every system in such a group is overdetermined. We mark these groups with an asterisk.

The file lists the closures in increasing order of size. For closures of the same size, it uses the numerical order of the row masks. The group numbers in [the catalogue](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/Tripotency%20of%20linear%20combinations%20of%203%20tripotent%20matrices.md) follow the order of the representative systems.

### Group 46

| closure_rows_hex | closure_size | orbit | listed | min_k | members | per_k |
|---|---:|---:|---:|---:|---:|---|
| `aaa` | 6 | 1 | 1 | 4 | 10 | `0,0,0,3,6,1` |

The 51st data row corresponds to [Group 46](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/Tripotency%20of%20linear%20combinations%20of%203%20tripotent%20matrices.md#group-46). The closure consists of rows 2, 4, 6, 8, 10 and 12. Of the ten systems in this group, three have four equations, six have five equations and one has six equations.

<details>
<summary>Meaning of the columns</summary>

| Column | Meaning |
|---|---|
| `closure_rows_hex` | Hexadecimal representation of a closure. The least significant bit corresponds to row 1. |
| `closure_size` | Number of rows in the closure. |
| `orbit` | Number of distinct closures in the orbit. |
| `listed` | 1 if each input column contains a nonzero entry, and 0 otherwise. |
| `min_k` | Smallest number of equations in a system in the group. |
| `members` | Total number of systems in the group. |
| `per_k` | The $k$th entry counts the systems with $k$ equations, starting with $k=1$. |

</details>

## Running time

The time printed by `run_a2.jl` is for a single run. It includes writing `A2.tsv` and may include compilation. The program omits the separate calculation of the transformations by `closure_maps`.

For [Table 2](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/benchmark/README.md#algorithms-1-and-2), we included the calculation of the transformations and excluded file output. We report the median of ten runs after one warm-up run.

[Julia Implementation](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/README.md) · [Computational Results](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/benchmark/README.md) · [Supplementary Material](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/README.md)
