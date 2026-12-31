# Supplementary material

The [Julia solver](../julia%20codes/README.md) runs independently of these files. Keep both directories together to run the supplementary programs. Run the commands below from the repository root.

## Tables and examples

| Result | Programs and data |
|---|---|
| Stopping levels for 16 test problems (Lemma 2.4) | [Exact counts](data/benchmark/stopping_levels.tsv) and [calculation](benchmark/stopping_levels.jl) |
| Example 3.5 | [Two cubic matrices](data/2_cubic/example_3_5.jl) |
| Example 3.12 | [Lookup](data/3_cubic/example_3_12.jl) and tables for [case (a)](data/3_cubic/example_3_12_a.tsv) and [case (b)](data/3_cubic/example_3_12_b.tsv) |
| Four quadripotents | [Lookup by group, system or row indices](data/4_quadripotent/lookup.jl) and [group tables](data/4_quadripotent/groups) |
| Five tripotents | [Enumeration](counts/five_tripotent.jl) and [counts by size](data/5_tripotent/levels.tsv) |
| Six tripotents | [Enumeration for 122 through 196 rows](counts/six_tripotent.jl) |
| Tables 2 and 3 (Section 3.5) | [Algorithms 1 and 2, estimates and coefficient catalogues](benchmark/README.md) |
| Tables 4 and 5 and the scaling factors (Section 4) | [Programs, instructions and run logs](coordinate-patterns/README.md) |

## Selected commands

~~~sh
julia "supplementary material/data/3_cubic/example_3_12.jl" b 3,5,6,12
julia "supplementary material/data/4_quadripotent/lookup.jl" group 4029
julia --startup-file=no -t 8,0 "supplementary material/counts/five_tripotent.jl"
julia --startup-file=no "supplementary material/counts/six_tripotent.jl"
~~~

The five-tripotent program counts all feasible systems by size. The six-tripotent program assigns group numbers only within the stated range. Append `--closures` to list its labelled closures and the signed permutations from the representatives.

## Two essentially cubic matrices

The program [verify_cubic_2025.py](verify_cubic_2025.py) checks the [four path types](#four-path-types) in the comparison with Demirkol and Ünlütürk (2025). In the indicated items of [Theorem 8](https://www.mdpi.com/2075-1680/14/11/848), it uses $c_2$ as given by equation (7) of the same paper. The program uses exact Laurent polynomial arithmetic and requires only the Python standard library. Run it from the repository root.

~~~sh
python -I -B -S "supplementary material/verify_cubic_2025.py"
~~~

### Four path types

| Path lengths | Edges | Root orders | Item | Assignments | Zero residuals |
|---|---|---|---|---:|---:|
| 1+1+1 | 11,22,33 | 123 / 231 | (2) | 8 | 96 |
| 3+1 | 11,21,22,33 | 213 / 231 | (1) | 4 | 48 |
| 2+2 | 11,12,23,33 | 231 / 312 | (5) | 4 | 48 |
| 5 | 11,21,22,32,33 | 213 / 132 | (8) | 2 | 20 |

Each row uses the same two root orders for all edges of the support. For example, `231` orders the roots as the second, third and first. For each alternating assignment of the target values, the program verifies the scalar identities and evaluates each matrix identity on every joint row.

The four output lines give 96, 48, 48 and 20 identically zero residuals, respectively. These 212 checks do not count solutions. The calculation establishes that the four items cover all admissible pairs after independent permutations of the two root lists. It does not establish sufficiency.
