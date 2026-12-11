module SpectralCatalogue

include("fields.jl")
include("affine.jl")

export catalogue, problem, writecatalogue, Eis, ω, system_number

"""Rows are ordered lexicographically by the order of each supplied alphabet."""
function directions(alphabets, target)
    T = eltype(target)
    spectra = [alphabets; [target]]
    sets = Set.(spectra)
    anchor = findfirst(s -> any(!iszero, s), spectra)
    isnothing(anchor) && return Tuple[], T[one(T)]
    nonzero_entries = Iterators.filter(!iszero, spectra[anchor])
    a = first(nonzero_entries)
    candidates = Iterators.map(Base.Fix2(/, a), nonzero_entries)
    units = unique!(T[u for u in candidates if all(S -> all(z -> u * z in S, S), sets)])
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
function register!(groups, index, acts, f, zmc, memberids, number)
    sig = fingerprint(f.R,f.rhs)
    positions = get(index,sig,nothing)
    if !isnothing(positions)
        rhs = Set(f.rhs)
        for (g,a) in positions
            groups[g].zmc==zmc || continue
            A,_,vals = transported(groups[g].full,acts[a])
            if A==f.R && length(groups[g].full.rhs)==length(rhs) && all(in(rhs),vals)
                push!(groups[g].members,Member(memberids,number,a))
                return (g,a)
            end
        end
    end
    push!(groups,Group(f,[Member(memberids,number,1)],zmc))
    g = length(groups)
    for (a,action) in enumerate(acts)
        A,_,vals = transported(f,action)
        sig = fingerprint(A,vals)
        push!(get!(Vector{Tuple{Int,Int}},index,sig),(g,a))
    end
    (g,1)
end

include("ns.jl")

function enumerate_levels(rows, target::Vector{T}, acts, m, total::I, maxlevel, batchsize) where {T,I}
    n = length(rows)
    groups = Group{T}[]
    index = Dict{Tuple{UInt,UInt},Vector{Tuple{Int,Int}}}()
    ns = NoSolutionIndex(UnitRange{I}[])
    columns = Vector{I}[]
    counts = NamedTuple[]
    upper = zero(I)
    for k in 1:min(n,maxlevel)
        k > m && counts[end].feasible < k && break
        next_number = upper + 1
        upper += I(binomial(big(n),k))
        evaluated = 0
        feasible = 0
        queue = Candidate[]
        function flush_batch!()
            isempty(queue) && return
            solutions = Vector{Families{T}}(undef,length(queue))
            Threads.@threads for h in eachindex(queue)
                item = queue[h]
                if k <= m
                    A = [rows[i][j] for i in item.ids, j in 1:m]
                    solutions[h] = multiple_rhs(A,target)
                else
                    g,a = item.left
                    v,b = item.right
                    solutions[h] = intersect_members(groups[g].full,acts[a],groups[v].full,acts[b])
                end
            end
            # Results are committed in system-number order. Every skipped
            # number before an evaluated candidate was ruled out by a parent.
            for (item,f) in zip(queue,solutions)
                num = k <= m ? next_number : candidate_number(columns,upper,item.ids)
                if isempty(f.rhs)
                    record_ns!(ns,next_number,num)
                else
                    record_ns!(ns,next_number,num-1)
                    zmc = any(j -> all(i -> iszero(rows[i][j]),item.ids),1:m)
                    register!(groups,index,acts,f,zmc,item.ids,num)
                    feasible += 1
                end
                next_number = num+1
            end
            empty!(queue)
        end
        function enqueue(item)
            push!(queue,item)
            evaluated += 1
            length(queue) >= batchsize && flush_batch!()
        end
        if k <= m
            each_subset(n,k) do ids
                enqueue(Candidate(Tuple(ids),(0,0),(0,0)))
                true
            end
        else
            while length(columns) < k
                extend_ranks!(columns,n)
            end
            each_intersection_candidate(enqueue,groups,k,ns,columns)
        end
        flush_batch!()
        record_ns!(ns,next_number,upper)
        push!(counts,(; k,evaluated,feasible))
        k > m && evaluated == 0 && break
    end
    complete = length(counts) == n || counts[end].feasible == 0 ||
               (length(counts) >= m && counts[end].feasible < length(counts)+1)
    complete && record_ns!(ns,upper+1,total)
    (; groups,counts,ns,complete)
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
    total = n < 8*sizeof(Int)-1 ? (one(Int) << n)-1 : (big(1) << n)-1
    levels = enumerate_levels(rows,D,acts,m,total,maxlevel,batchsize)
    (; rows, target=D, alph, units=U, acts, levels...)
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

