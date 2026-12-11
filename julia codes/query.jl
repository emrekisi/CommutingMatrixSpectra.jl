# From the repository root, use
# julia --startup-file=no "julia codes/query.jl" 6_tripotent 1 2 3
# or include this file and call row_solution(name, ids) for the reduced data.
if !isdefined(@__MODULE__, :SpectralCatalogue)
    include(joinpath(@__DIR__, "catalogue.jl"))
end

module RowQueries
using ..SpectralCatalogue
const SC = SpectralCatalogue
export row_problem, row_solution, write_solution, group_queries

function row_problem(name)
    if name in ("2_tripotent","3_tripotent","4_tripotent","5_tripotent","6_tripotent")
        m = parse(Int, first(split(name, '_')))
        target = Rational{BigInt}[1,0,-1]
        units = Rational{BigInt}[1,-1]
    elseif name in ("2_quadripotent","3_quadripotent","4_quadripotent","5_quadripotent")
        m = parse(Int, first(split(name, '_')))
        target = Eis[ω,ω^2,1,0]
        units = Eis[1,ω,ω^2]
    else
        throw(ArgumentError("choose 2–6 tripotent or 2–5 quadripotent inputs"))
    end
    alph = fill(target,m)
    rows,_ = SC.directions(alph,target,SC.checked_multipliers(units,alph,target))
    (; rows, m, alph, target, units)
end

function indices(ids,N)
    v = collect(ids)
    isempty(v) && throw(ArgumentError("supply one or more row numbers"))
    all(i -> i isa Integer && !(i isa Bool) && 1 <= i <= N,v) ||
        throw(ArgumentError("row numbers must be integers in 1:$N"))
    allunique(v) || throw(ArgumentError("a row number occurs twice"))
    sort!(Int.(v))
end

# At level h only the subsets (s₁,...,s_{h−1},sⱼ), j ≥ h, are needed.
# Intersect the first sibling with each later sibling. Their union adds one row.
# Infeasibility of any required subset already settles the requested system.
function solve(data,s)
    m = data.m
    h = min(length(s), m)
    T = eltype(data.target)
    level = SC.Families{T}[]
    for j in h:length(s)
        A = [data.rows[s[i == h ? j : i]][a] for i in 1:h, a in 1:m]
        f = SC.multiple_rhs(A, data.target)
        isempty(f.rhs) && return f
        push!(level,f)
    end
    while length(level) > 1
        left = first(level)
        for j in 2:length(level)
            f = SC.meet(left,level[j])
            isempty(f.rhs) && return f
            level[j-1] = f
        end
        pop!(level)
    end
    only(level)
end

"""Exact solution of the specified row system, including systems with free columns.
An empty rhs list means no solution. Otherwise R*c = d for each d in rhs,
with all cᵢ nonzero. In the empty case R and pivots can certify a subsystem."""
function row_solution(name,ids)
    data = row_problem(name)
    s = indices(ids,length(data.rows))
    solve(data,s)
end

function write_solution(io::IO,name,ids)
    data = row_problem(name)
    s = indices(ids,length(data.rows))
    f = solve(data,s)
    println(io,SC.mathwrap(SC.idtex(SC.system_number(length(data.rows),s),s)),"\n")
    if isempty(f.rhs)
        println(io,SC.mathwrap("\\varnothing"))
    else
        text = sprint(SC.print_families,f)
        print(io,replace(text,"The representative consists of the following affine families." =>
                              "The solutions form the following affine families."))
    end
    nothing
end

"""Group a specified collection of systems in system-number order.
Group numbers are relative to the requested collection. System numbers are global."""
function group_queries(name,systems)
    name in ("4_tripotent","5_tripotent","4_quadripotent") ||
        throw(ArgumentError("use write_solution for individual requests"))
    data = row_problem(name)
    n = length(data.rows)
    sets = unique([Tuple(indices(ids,n)) for ids in systems])
    sort!(sets,by=s -> (length(s),s))
    acts = SC.actions(data.alph,data.units)
    id = findfirst(a -> a.perm==collect(1:data.m) && all(isone,a.units),acts)
    acts[1],acts[id] = acts[id],acts[1]
    groups = SC.Group{eltype(data.target)}[]
    index = Dict{Tuple{UInt,UInt},Vector{Tuple{Int,Int}}}()
    zmc,ns = BigInt[],BigInt[]
    for s in sets
        num = SC.system_number(n,s)
        zero_column = any(j -> all(i -> iszero(data.rows[i][j]),s),1:data.m)
        zero_column && push!(zmc,num)
        f = solve(data,s)
        isempty(f.rhs) && push!(ns,num)
        (zero_column || isempty(f.rhs)) && continue
        SC.register!(groups,index,acts,f,false,s,num)
    end
    (; groups, acts, zmc, ns)
end

end # module
using .RowQueries
if abspath(PROGRAM_FILE) == (@__FILE__)
    length(ARGS) >= 2 || error("usage: julia query.jl PROBLEM ROW [ROW ...]")
    write_solution(stdout,ARGS[1],parse.(Int,ARGS[2:end]))
end
