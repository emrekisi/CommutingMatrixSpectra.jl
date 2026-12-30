# Exact solution of a selected support, using the same steps as Algorithm 1.
if !isdefined(@__MODULE__, :SpectralCatalogue)
    include(joinpath(@__DIR__, "catalogue.jl"))
end

module RowQueries
using ..SpectralCatalogue
const SC = SpectralCatalogue
export row_problem, row_solution, write_solution, group_queries

row_problem(name) = SC.prepare_problem(problem(name; with_units=true)...)

function indices(ids, n)
    rows = collect(ids)
    isempty(rows) && throw(ArgumentError("supply at least one row"))
    all(i -> i isa Integer && !(i isa Bool) && 1 <= i <= n, rows) ||
        throw(ArgumentError("expected integers in 1:$n"))
    allunique(rows) || throw(ArgumentError("repeated row number"))
    sort!(Int.(rows))
end

# The only required systems at size h are (s₁,...,s_{h-1},sⱼ), j ≥ h.
# At the next size each of them is joined with the first one. No other
# supports are enumerated or assigned a solution status.
function solve(data, s, plan=SC.rhs_plan(data.target, data.units, min(data.m,length(s))))
    T = eltype(data.target)
    h = plan.k
    level = SC.Families{T}[]
    for j in h:length(s)
        ids = (s[1:h-1]..., s[j])
        A = [data.rows[i][t] for i in ids, t in 1:data.m]
        f = SC.multiple_rhs(A, plan)
        isempty(f.rhs) && return f
        push!(level, f)
    end
    while length(level) > 1
        left = first(level)
        for i in 2:length(level)
            f = SC.meet(left, level[i])
            isempty(f.rhs) && return f
            level[i-1] = f
        end
        pop!(level)
    end
    only(level)
end

"""Return (R, pivots, rhs) in the input coefficient coordinates.
An empty rhs list certifies infeasibility, possibly through a subsystem."""
function row_solution(name, ids)
    data = row_problem(name)
    solve(data, indices(ids, length(data.rows)))
end

function write_solution(io::IO, name, ids)
    data = row_problem(name)
    s = indices(ids, length(data.rows))
    f = solve(data, s)
    println(io, SC.mathwrap(SC.idtex(system_number(length(data.rows), s), s)), "\n")
    if isempty(f.rhs)
        println(io, SC.mathwrap("\\varnothing"))
    else
        SC.print_families(io, f; representative=false)
    end
    nothing
end

"""Group only the requested collection. System numbers remain global."""
function group_queries(name, systems)
    name in ("4_tripotent","5_tripotent","4_quadripotent") ||
        throw(ArgumentError("use write_solution for individual requests"))
    data = row_problem(name)
    n = length(data.rows)
    selected = unique([Tuple(indices(ids,n)) for ids in systems])
    sort!(selected, by=s -> (length(s),s))
    acts = SC.actions(data.alph, data.units)
    groups = SC.Group{eltype(data.target)}[]
    index = SC.GroupIndex()
    zerosets = SC.zero_columns(data.rows, data.m)
    zmc, ns = BigInt[], BigInt[]
    plans = Dict{Int,SC.RHSPlan{eltype(data.target)}}()
    for ids in selected
        q = system_number(n, ids)
        z = SC.has_zero_column(zerosets, ids)
        z && push!(zmc, q)
        k = min(length(ids), data.m)
        plan = get!(plans, k) do
            SC.rhs_plan(data.target, data.units, k)
        end
        f = solve(data, ids, plan)
        isempty(f.rhs) && push!(ns, q)
        (z || isempty(f.rhs)) && continue
        SC.group_member!(groups, index, acts, f, false, ids, q)
    end
    (; groups, acts, zmc, ns)
end

end
using .RowQueries

if abspath(PROGRAM_FILE) == (@__FILE__)
    length(ARGS) >= 2 || error("usage: julia query.jl PROBLEM ROW [ROW ...]")
    write_solution(stdout, ARGS[1], parse.(Int, ARGS[2:end]))
end
