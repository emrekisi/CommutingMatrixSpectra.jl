# Supplementary material

The links below follow the order of the paper. To solve a coefficient system, see the [Julia implementation](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/julia%20codes/README.md). The solver can be used independently of the supplementary files.

| In the paper | What to look up | Programs and data |
|---|---|---|
| Lemma 2.4 | Stopping levels for 16 problems | [Explanation](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/benchmark/README.md#stopping-levels) · [Counts](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/data/benchmark/stopping_levels.tsv) · [Program](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/benchmark/stopping_levels.jl) |
| Example 3.5 | Two cubic matrices | [Generate the catalogue](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/data/2_cubic/example_3_5.jl) |
| Example 3.12 | Three cubic matrices | [Look up a system](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/data/3_cubic/example_3_12.jl) · [Case (a)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/data/3_cubic/example_3_12_a.tsv) · [Case (b)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/data/3_cubic/example_3_12_b.tsv) |
| Section 3.2 | Four quadripotent matrices | [Look up a group, a system or a set of rows](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/data/4_quadripotent/lookup.jl) · [Group tables](https://github.com/emrekisi/CommutingMatrixSpectra.jl/tree/main/supplementary%20material/data/4_quadripotent/groups) |
| Section 3.3 | Five tripotent matrices, all feasible sizes (1–70 rows) | [Counts by size](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/data/5_tripotent/levels.tsv) · [Program](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/counts/five_tripotent.jl) |
| Section 3.3 | Six tripotent matrices, 122–196 rows only | [Count systems in this range](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/counts/six_tripotent.jl) |
| Section 3.4, Table 1 | Additional results for selected problems | [Comparison with 20 papers](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/README.md) · [Two essentially cubic matrices](#two-essentially-cubic-matrices) |
| Section 3.5, Table 2 | Running time and peak memory usage | [Algorithms 1 and 2](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/benchmark/README.md#algorithms-1-and-2) |
| Section 3.5, Table 3 | Determination of the admissible coefficients | [Coefficient catalogues without grouping](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/benchmark/README.md#coefficient-catalogues-without-grouping) |
| Section 4, Tables 4 and 5 | Coefficient values in isolated solutions and scaling factors | [Results, programs and verification records](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/coordinate-patterns/README.md) |

## Using the programs

Keep the directory structure of the repository intact. Run the commands on this page from the repository root.

**Example 3.12(b).** Take rows 3, 5, 6 and 12.

~~~sh
julia "supplementary material/data/3_cubic/example_3_12.jl" b 3,5,6,12
~~~

We obtain system 8462 in Group 4071. Its only admissible triples are $(4,2,1)$ and $(-4,-2,-1)$.

<details>
<summary>Example 3.5 and four quadripotent matrices</summary>

**Example 3.5.** The following command prints the catalogue for two cubic matrices. System 494 belongs to Group 52 and has the unique admissible pair $(1,1)$.

~~~sh
julia "supplementary material/data/2_cubic/example_3_5.jl"
~~~

**Four quadripotent matrices.** To find the representative of Group 4029 and its solutions, run

~~~sh
julia "supplementary material/data/4_quadripotent/lookup.jl" group 4029
~~~

The representative is system 2135528 with rows 1, 2, 5, 32 and 60.

</details>

<details>
<summary>Counting systems for five and six tripotent matrices</summary>

**Five tripotent matrices.** The program counts all feasible systems by size. The `feasible` column in the [table](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/data/5_tripotent/levels.tsv) includes systems with a zero column. Summing this column gives the total number of feasible systems in Section 3.3. The program also reports the number of feasible systems with no zero column.

~~~sh
julia --startup-file=no -t 8,0 "supplementary material/counts/five_tripotent.jl"
~~~

**Six tripotent matrices.** The program counts systems with 122 to 196 rows. The group numbers refer only to this range. The total number of groups over all sizes is still unknown.

~~~sh
julia --startup-file=no "supplementary material/counts/six_tripotent.jl"
~~~

Append `--closures` to list each labelled closure and the signed permutation that maps its representative to it.

</details>

## Two essentially cubic matrices

In our [comparison with Demirkol and Ünlütürk (2025)](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/2025,%20On%20quadraticity%20of%20linear%20combinations%20of%20two%20essentially%20cubic%20matrices%20that%20commute.md), we use $c_2$ from equation (7) of [their paper](https://www.mdpi.com/2075-1680/14/11/848). With this choice, items (2), (1), (5) and (8) of Theorem 8 cover all admissible pairs after independent permutations of the two root lists. The calculation does not establish sufficiency.

### Four path types

The [program](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/supplementary%20material/verify_cubic_2025.py) checks 212 polynomial identities arising from 18 alternating assignments of the target values. It does not count solutions.

<details>
<summary>Root orders, assignments and verification command</summary>

| Type | Path lengths | Edges | Root orders | Item of Theorem 8 | Assignments | Zero residuals |
|---|---|---|---|---|---:|---:|
| C3 | 1+1+1 | 11,22,33 | 123 / 231 | (2) | 8 | 96 |
| C4a | 3+1 | 11,21,22,33 | 213 / 231 | (1) | 4 | 48 |
| C4b | 2+2 | 11,12,23,33 | 231 / 312 | (5) | 4 | 48 |
| C5 | 5 | 11,21,22,32,33 | 213 / 132 | (8) | 2 | 20 |

For each type, we use the same two root orders for all edges. For instance, `231` denotes the second, third and first roots, in this order. For each alternating assignment of the target values, the program checks the scalar identities and evaluates the matrix identities on every joint row.

The program uses exact Laurent polynomial arithmetic and requires only the Python standard library.

~~~sh
python -I -B -S "supplementary material/verify_cubic_2025.py"
~~~

The four lines of output give 96, 48, 48 and 20 identically zero residuals, respectively.

</details>

[Main Results](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/main%20results/README.md) · [Literature Comparison](https://github.com/emrekisi/CommutingMatrixSpectra.jl/blob/main/literature%20results%20comparison/README.md) · [Repository](https://github.com/emrekisi/CommutingMatrixSpectra.jl)
