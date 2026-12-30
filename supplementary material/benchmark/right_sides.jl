# Time only lines 10–15. A control uses the same reduction and feasibility
# test, enumerating the full product. No catalogue, grouping or file I/O.
include(joinpath(@__DIR__, "..", "..", "julia codes", "catalogue.jl"))
using .SpectralCatalogue
const SC = SpectralCatalogue

function full_product(A::Matrix{T}, D) where T
    k = size(A,1)
    R,E,P = SC.elimination(A)
    fixed = SC.fixed_pivots(R)
    r = length(P)
    v = Vector{T}(undef,k)
    rhs = Vector{T}[]
    for b in Iterators.product(ntuple(_ -> D,k)...)
        SC.apply_rows!(v, E, b)
        all(iszero,view(v,r+1:k)) && SC.admissible(v,fixed) && push!(rhs, v[1:r])
    end
    SC.Families(R,P,rhs)
end

function direct(data, ::Val{reduced}) where reduced
    n = length(data.rows)
    cols = 0
    for k in 1:min(n,data.m)
        plan = reduced ? SC.rhs_plan(data.target, data.units, k) : nothing
        SC.each_subset(n,k) do ids
            A = [data.rows[i][j] for i in ids, j in 1:data.m]
            f = reduced ? SC.multiple_rhs(A,plan) : full_product(A,data.target)
            cols += length(f.rhs)
        end
    end
    cols
end

function counts(data)
    raw = reps = homogeneous = kept = 0
    n = length(data.rows)
    for k in 1:min(n,data.m)
        plan = SC.rhs_plan(data.target,data.units,k)
        per_system = 0
        SC.each_rhs(plan) do b
            per_system += 1
        end
        SC.each_subset(n,k) do s
            A = [data.rows[i][j] for i in s, j in 1:data.m]
            f = SC.multiple_rhs(A,plan)
            g = full_product(A,data.target)
            @assert f.R == g.R && f.pivots == g.pivots && Set(f.rhs) == Set(g.rhs)
            @assert length(f.rhs) == length(g.rhs)
            raw += length(data.target)^k
            reps += per_system
            homogeneous += plan.allow_zero && length(f.pivots) < data.m
            kept += count(v -> all(iszero,v), f.rhs)
        end
    end
    raw, reps, homogeneous, kept
end

function measure(data, option, repeats, expected)
    GC.gc()
    t = time_ns()
    for _ in 1:repeats
        @assert direct(data, option) == expected
    end
    (time_ns()-t) / (1e6*repeats)
end

function benchmark(name)
    data = SC.prepare_problem(problem(name; with_units=true)...)
    raw,reps,homogeneous,kept = counts(data)
    expected = direct(data,Val(false))
    @assert direct(data,Val(true)) == expected
    repeats = max(1,cld(10000,raw))
    full,reduced = Float64[],Float64[]
    for trial in 1:9
        for option in (isodd(trial) ? (false,true) : (true,false))
            t = measure(data,Val(option),repeats,expected)
            push!(option ? reduced : full,t)
        end
    end
    println(join((name,raw,reps,homogeneous,kept,reps+homogeneous,repeats,
                  round(sort(full)[5],digits=5),round(sort(reduced)[5],digits=5)),'\t'))
    flush(stdout)
end

if abspath(PROGRAM_FILE) == (@__FILE__)
    println("problem\tfull\trepresentatives\thomogeneous\tkept_zero\ttested\trepeats\tfull_ms\torbit_ms")
    for name in ("2_cubic","2_quadripotent","3_tripotent","4_involutive","3_quadripotent")
        benchmark(name)
    end
end
