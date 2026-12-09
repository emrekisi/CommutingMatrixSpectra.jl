module SpectralCatalogue

include("fields.jl")
include("affine.jl")

export catalogue, problem, writecatalogue, Eis, ω, system_number

"""Rows are ordered lexicographically by the order of each supplied alphabet."""
function directions(alphabets, target)
    T = eltype(target)
    sets = [Set(s) for s in [alphabets; [target]]]
    anchor = findfirst(s -> any(!iszero, s), [alphabets; [target]])
    isnothing(anchor) && return Tuple[], T[one(T)]
    seeds = [alphabets; [target]][anchor]
    x = first(filter(!iszero, seeds))
    units = unique(T[v/x for v in seeds if !iszero(v) &&
        all(S -> all(z -> (v/x)*z in S, S), sets)])
    order = [Dict(v=>i for (i,v) in enumerate(s)) for s in alphabets]
    key(r) = ntuple(j -> order[j][r[j]], length(r))
    reps = Set{NTuple{length(alphabets),T}}()
    for r in Iterators.product(alphabets...)
        j = findfirst(!iszero, r)
        isnothing(j) && continue
        u = inv(r[j])
        row = u in units ? map(z -> u*z, r) :
              argmin(key, [map(z -> v*z, r) for v in units])
        push!(reps, row)
    end
    sort!(collect(reps), by=key), units
end

function system_number(n, ids)
    k = length(ids)
    sum(binomial(big(n),h) for h in 1:k) -
        sum(binomial(big(n-ids[j]),k-j+1) for j in 1:k)
end

struct Action{T}
    perm::Vector{Int}
    units::Vector{T}
end
function actions(alphabets, units)
    m = length(alphabets)
    sets = Set.(alphabets)
    out = Action{eltype(units)}[]
    function extend(p)
        if length(p)==m
            for v in Iterators.product(ntuple(_ -> units,m)...)
                push!(out, Action(copy(p), collect(v)))
            end
            return
        end
        j = length(p)+1
        for h in 1:m
            if !(h in p) && sets[h]==sets[j]
                push!(p,h); extend(p); pop!(p)
            end
        end
    end
    extend(Int[])
    out
end

# If y_j=u_j*x_{pi(j)}, then the new column j is R[:,pi(j)]/u_j.
# Reduce it once. Right-hand sides are transported as the iterator is consumed.
function transported(f::Families{T}, a::Action{T}) where T
    if all(j -> a.perm[j]==j && isone(a.units[j]),eachindex(a.perm))
        return f.R, f.pivots, (b for b in f.rhs)
    end
    if length(f.pivots)==length(a.perm)
        return f.R, f.pivots, ([a.units[j]*b[a.perm[j]] for j in eachindex(a.perm)] for b in f.rhs)
    end
    A = [f.R[i,a.perm[j]]/a.units[j] for i in axes(f.R,1), j in eachindex(a.perm)]
    R,E,pivots = elimination(A)
    R,pivots,(apply_rows(E,b) for b in f.rhs)
end

function intersect_members(f, a, g, b)
    A,pa,left = transported(f,a)
    B,pb,right = transported(g,b)
    T = eltype(A)
    if A==B
        pool = Set(right)
        return Families(A,pa,[v for v in left if v in pool])
    end
    R,E,pivots = elimination(vcat(A,B))
    r,k = length(pivots),length(pa)
    fixed = fixed_pivots(R)
    buckets = Dict{Vector{T},Vector{Vector{T}}}()
    for d in right
        v = apply_rows(view(E,:,k+1:size(E,2)),d)
        push!(get!(Vector{Vector{T}},buckets,-v[r+1:end]),v[1:r])
    end
    out = Vector{T}[]
    for d in left
        v = apply_rows(view(E,:,1:k),d)
        partners = get(buckets,v[r+1:end],nothing)
        isnothing(partners) && continue
        for w in partners
            z = v[1:r] + w
            any(i -> iszero(z[i]),fixed) || push!(out,z)
        end
    end
    Families(R,pivots,out)
end

struct Member
    ids::Tuple{Vararg{Int}}
    num::BigInt
    action::Int
end
struct Group{T}
    full::Families{T}
    members::Vector{Member}
    zmc::Bool
end

# Store a short order-independent lookup key per transformed group. Every hit
# is verified in full before accepting the representative-to-member action.
fingerprint(R,rhs) = (hash(R),sum((hash(x) for x in rhs);init=UInt(0)))
function register!(groups, index, acts, f, zmc, memberids, n)
    sig = fingerprint(f.R,f.rhs)
    positions = get(index,sig,nothing)
    if !isnothing(positions)
        rhs = Set(f.rhs)
        for (g,a) in positions
            groups[g].zmc==zmc || continue
            A,_,vals = transported(groups[g].full,acts[a])
            if A==f.R && length(groups[g].full.rhs)==length(rhs) && all(in(rhs),vals)
                push!(groups[g].members,Member(memberids,system_number(n,memberids),a))
                return (g,a)
            end
        end
    end
    push!(groups,Group(f,[Member(memberids,system_number(n,memberids),1)],zmc))
    g = length(groups)
    for (a,action) in enumerate(acts)
        A,_,vals = transported(f,action)
        sig = fingerprint(A,vals)
        push!(get!(Vector{Tuple{Int,Int}},index,sig),(g,a))
    end
    (g,1)
end

"""Enumerate all row systems. maxlevel is only for a labelled partial run."""
function catalogue(spectra, target; maxlevel=typemax(Int), batchsize=96)
    isempty(spectra) && throw(ArgumentError("provide at least one input alphabet"))
    (isempty(target) || any(isempty,spectra)) && throw(ArgumentError("empty alphabet"))
    maxlevel>=1 && batchsize>=1 || throw(ArgumentError("positive maxlevel and batchsize required"))
    F = promote_type(eltype(target),map(eltype,spectra)...)
    T = fieldtype(F)
    alph = [unique(T.(s)) for s in spectra]
    D = unique(T.(target))
    rows,U = directions(alph,D)
    n,m = length(rows),length(alph)
    acts = actions(alph,U)
    identity = findfirst(a -> a.perm==collect(1:m) && all(isone,a.units),acts)
    acts[1],acts[identity] = acts[identity],acts[1]
    groups = Group{T}[]
    index = Dict{Tuple{UInt,UInt},Vector{Tuple{Int,Int}}}()
    Key = Tuple{Vararg{Int}}
    prev = Dict{Key,Tuple{Int,Int}}()
    counts = NamedTuple[]
    for k in 1:min(n,maxlevel)
        k>m && length(prev)<k && break
        curr = Dict{Key,Tuple{Int,Int}}()
        active = Set(keys(prev))
        queue = Key[]
        evaluated = 0
        function flush_batch!()
            isempty(queue) && return
            result = Vector{Families{T}}(undef,length(queue))
            Threads.@threads for h in eachindex(queue)
                ids = queue[h]
                if k<=m
                    A = [rows[i][j] for i in ids, j in 1:m]
                    result[h] = multiple_rhs(A,D)
                else
                    g,a = prev[ids[1:end-1]]
                    v,b = prev[(ids[1:end-2]...,ids[end])]
                    result[h] = intersect_members(groups[g].full,acts[a],groups[v].full,acts[b])
                end
            end
            for (ids,f) in zip(queue,result)
                isempty(f.rhs) && continue
                zmc = any(j -> all(i -> iszero(rows[i][j]),ids),1:m)
                curr[ids] = register!(groups,index,acts,f,zmc,ids,n)
            end
            empty!(queue)
        end
        function enqueue(ids)
            push!(queue,ids)
            evaluated += 1
            length(queue)>=batchsize && flush_batch!()
        end
        if k<=m
            each_subset(n,k) do ids
                enqueue(Tuple(ids))
                true
            end
        else
            ordered = sort!(collect(active))
            first = 1
            while first<=length(ordered)
                prefix = ordered[first][1:end-1]
                last = first
                while last<length(ordered) && ordered[last+1][1:end-1]==prefix
                    last += 1
                end
                for i in first:last-1, j in i+1:last
                    ids = (ordered[i]...,ordered[j][end])
                    all(h -> (ids[1:h-1]...,ids[h+1:end]...) in active,1:k-2) || continue
                    enqueue(ids)
                end
                first = last+1
            end
        end
        flush_batch!()
        push!(counts,(; k,evaluated,feasible=length(curr)))
        prev = curr
        k>m && evaluated==0 && break
    end
    (; rows, target=D, alph, units=U, acts, groups, counts,
       complete=maxlevel>=n || isempty(prev) || (length(counts)>=m && length(prev)<length(counts)+1))
end

function problem(name)
    T = Rational{Int}[1,0,-1]
    I = Rational{Int}[1,-1]
    D = Eis[ω,ω^2,one(Eis),zero(Eis)]
    name=="3_tripotent" && return fill(T,3),T
    name=="4_involutive" && return fill(I,4),T
    name=="2_quadripotent" && return fill(D,2),D
    name=="2_cubic" && return [[1,2,4],[7,11,16]],[8,13,20]
    name=="3_quadripotent" && return fill(D,3),D
    name=="5_involutive" && return fill(I,5),T
    name=="4_tripotent" && return fill(T,4),T
    name=="4_quadripotent" && return fill(D,4),D
    throw(ArgumentError("unknown example: $name"))
end
include("output.jl")
end

