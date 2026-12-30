# Query the two catalogues for Example 3.12. Only the Julia standard library is needed.
# julia example_3_12.jl a 132862266
# julia example_3_12.jl b 3,5,6,12
using LinearAlgebra

integers(s) = parse.(Int, split(s, ','))
positions(s) = [Int(ch - '0') for ch in s]
rowmask(ids) = sum(1 << (i - 1) for i in ids)
const N = 27

# System numbers use increasing size, then lexicographic order within a size.
function system_rows(n)
    1 <= n < 2^N || error("Use a system number from 1 to $(2^N-1).")
    k = 1
    while n > binomial(N,k)
        n -= binomial(N,k)
        k += 1
    end
    ids = Int[]
    for i in 1:N
        block = binomial(N-i, k-1)
        if n <= block
            push!(ids, i)
            k -= 1
            k == 0 && break
        else
            n -= block
        end
    end
    ids
end

function system_number(ids)
    k = length(ids)
    n = 1 + sum((binomial(N,j) for j in 1:k-1); init=0)
    prev = 0
    for (j, i) in enumerate(ids)
        for t in prev+1:i-1
            n += binomial(N-t,k-j)
        end
        prev = i
    end
    n
end

function data(case)
    case in ("a","b") || error("Use a for the first case or b for the second.")
    shift = case == "a" ? 0 : 56
    G = [52,56,60] .- shift
    rows = [(x,y,z-shift) for x in 1:3 for y in (10,12,14) for z in (20,24,28)]
    [rows[i][j] for i in 1:N, j in 1:3], G
end

function catalogue(case)
    file = joinpath(@__DIR__, "example_3_12_" * case * ".tsv")
    lines = readlines(file)
    map(lines[2:end]) do line
        v = split(line, '\t')
        (group=parse(Int,v[1]), rep=parse(Int,v[2]), rows=integers(v[3]),
         kmin=parse(Int,v[4]), members=parse(Int,v[5]), closure=rowmask(integers(v[6])),
         per_k=integers(v[7]), B=positions(v[8]), P=positions(v[9]), words=split(v[10]))
    end
end

# Each group has a single closure. The closure of a feasible support is the
# least of the listed closures containing it.
function lookup(groups, ids)
    s = rowmask(ids)
    best = nothing
    for g in groups
        (s & g.closure) == s || continue
        if isnothing(best) || count_ones(g.closure) < count_ones(best.closure)
            best = g
        end
    end
    best
end

# The equation for pivot i is c[P[i]] + sum(R[i,j] * c[j] for j in J) = b[i].
function coefficients(g, A, G)
    M = Rational{BigInt}.(A[g.rows[g.B], :])
    L = inv(M[:,g.P])
    R = L * M
    rhs = [L * G[positions(w)] for w in g.words]
    R, rhs
end

frac(x) = denominator(x)==1 ? string(numerator(x)) : string(numerator(x),"/",denominator(x))
function query(case, input)
    A, G = data(case)
    ids = occursin(',',input) ? sort(integers(input)) : system_rows(parse(Int,input))
    all(i -> 1 <= i <= N, ids) && allunique(ids) || error("Give distinct row IDs from 1 to 27.")
    println("System ",system_number(ids),"   rows ",join(ids,","))
    g = lookup(catalogue(case),ids)
    if isnothing(g)
        println("NS. There is no admissible coefficient triple.")
        return
    end
    println("Group ",g.group,"   representative ",g.rep,"   rows ",join(g.rows,","))
    println("Members ",g.members,"   transformation identity")
    println("Closure ",join([i for i in 1:N if !iszero(g.closure & (1 << (i-1)))],","))
    println("Counts starting at k=1   ",join(g.per_k,","))
    R, rhs = coefficients(g,A,G)
    J = setdiff(1:3,g.P)
    if isempty(J)
        println("Admissible triples")
        for b in rhs
            println("(",join(frac.(b),", "),")")
        end
    else
        println("Choose one b below and solve R*c = b. Free coordinates are ",join(J,", "),".")
        println("Use all complex parameters for which every entry of c is nonzero.")
        println("Rows of R")
        for r in eachrow(R)
            println(join(frac.(r),"  "))
        end
        println("Right-hand sides")
        for b in rhs
            println("(",join(frac.(b),", "),")")
        end
    end
end

if abspath(PROGRAM_FILE) == @__FILE__
    length(ARGS)==2 || error("Usage  julia example_3_12.jl a|b SYSTEM_NUMBER_OR_COMMA_SEPARATED_ROWS")
    query(lowercase(ARGS[1]), ARGS[2])
end
