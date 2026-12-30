module SpectralCatalogue

export catalogue, algorithm1, algorithm2, problem, writecatalogue
export catalogue_groups, closure_maps
export Eis, ω, system_number, equation_ids, zmc_numbers
export main_problems, literature_problems, literature_problem, custom_problem

# Exact arithmetic
# Exact number fields beyond Q for CommutingMatrixSpectra
# Eisenstein rationals Q(√-3) = Q(ω), ω = -1/2 + (√3/2)i.  Element a + b·√3·i, a,b ∈ Q.
# Complex{Rational} (Gaussian rationals Q(i)) CANNOT represent ω: z²+z+1 = 0 has no root in Q(i).
struct Eis <: Number
    a::Rational{Int64}   # rational part
    b::Rational{Int64}   # coefficient of √3·i
end
Eis(a::Union{Integer,Rational}) = Eis(Rational{Int64}(a), 0//1)
const ω = Eis(-1//2, 1//2)
Base.promote_rule(::Type{Eis}, ::Type{<:Union{Integer,Rational{<:Integer}}}) = Eis
Base.convert(::Type{Eis}, x::Union{Integer,Rational}) = Eis(x)
Base.:+(x::Eis, y::Eis) = Eis(x.a + y.a, x.b + y.b)
Base.:-(x::Eis, y::Eis) = Eis(x.a - y.a, x.b - y.b)
Base.:-(x::Eis) = Eis(-x.a, -x.b)
Base.:*(x::Eis, y::Eis) = Eis(x.a * y.a - 3 * x.b * y.b, x.a * y.b + x.b * y.a)   # (√3i)² = -3
function Base.inv(x::Eis)
    n = x.a^2 + 3 * x.b^2            # norm, > 0 for x ≠ 0
    Eis(x.a / n, -x.b / n)
end
Base.:/(x::Eis, y::Eis) = x * inv(y)
Base.:(==)(x::Eis, y::Eis) = x.a == y.a && x.b == y.b
Base.hash(x::Eis, h::UInt) = iszero(x.b) ? hash(x.a, h) : hash(x.b, hash(x.a, h))   # consistent with hash of equal Rational/Integer values
Base.iszero(x::Eis) = iszero(x.a) && iszero(x.b)
Base.isone(x::Eis) = isone(x.a) && iszero(x.b)
Base.zero(::Type{Eis}) = Eis(0//1, 0//1);  Base.one(::Type{Eis}) = Eis(1//1, 0//1)
Base.isless(x::Eis, y::Eis) = isless((x.a, x.b), (y.a, y.b))      # total order (lexicographic), for canonical forms
Base.real(x::Eis) = x.a
fq(r::Rational) = denominator(r) == 1 ? string(numerator(r)) : string(numerator(r), "/", denominator(r))
function Base.show(io::IO, x::Eis)
    if iszero(x.b); print(io, fq(x.a))
    elseif iszero(x.a); print(io, x.b == 1 ? "" : x.b == -1 ? "-" : fq(x.b) * "·", "√3i")
    else; print(io, fq(x.a), x.b < 0 ? " - " : " + ", abs(x.b) == 1 ? "" : fq(abs(x.b)) * "·", "√3i"); end
end

# Row representatives and right-hand sides
# Algorithm 1, steps 1 and 4. All named problems supply U.
fieldtype(::Type{<:Union{Integer,Rational}}) = Rational{BigInt}
fieldtype(::Type{Complex{T}}) where {T<:Union{Integer,Rational}} = Complex{Rational{BigInt}}
fieldtype(::Type{<:AbstractFloat}) = throw(ArgumentError("use exact values, e.g. 1//3"))
fieldtype(::Type{Complex{T}}) where {T<:AbstractFloat} = throw(ArgumentError("use exact complex values"))
fieldtype(::Type{T}) where T = T

function checked_multipliers(values, alphabets, target::Vector{T}) where T
    units = unique(T[u for u in values])
    U = Set(units)
    one(T) in U && !(zero(T) in U) ||
        throw(ArgumentError("U must include 1 and exclude 0"))
    all(u*v in U for u in units for v in units) ||
        throw(ArgumentError("U must be closed under multiplication"))
    for alphabet in (alphabets..., target)
        allowed = Set(alphabet)
        all(u*x in allowed for u in units for x in alphabet) ||
            throw(ArgumentError("U must preserve every input set and the target"))
    end
    units
end

# Compatibility for two-argument calls only. A fixed nonzero a has u*a
# in the same alphabet, so the ratios x/a exhaust the possible multipliers.
function legacy_multipliers(alphabets, target::Vector{T}) where T
    sets = (alphabets..., target)
    i = findfirst(s -> any(!iszero, s), sets)
    isnothing(i) && return T[one(T)]
    a = first(filter(!iszero, sets[i]))
    T[x/a for x in sets[i] if !iszero(x) &&
        all((x/a)*v in s for s in sets for v in s)]
end

function prepare_problem(spectra, target, multipliers)
    isempty(spectra) && throw(ArgumentError("supply at least one input alphabet"))
    (isempty(target) || any(isempty, spectra)) && throw(ArgumentError("empty alphabet"))
    F = promote_type(eltype(target), map(eltype, spectra)...)
    T = fieldtype(F)
    alph = [unique(T[x for x in s]) for s in spectra]
    D = unique(T[x for x in target])
    declared = isnothing(multipliers) ? legacy_multipliers(alph, D) : multipliers
    U = checked_multipliers(declared, alph, D)
    rows, _ = directions(alph, D, U)
    (; rows, m=length(alph), alph, target=D, units=U)
end

# Multiplication acts freely on a nonzero scalar. The first nonzero entry
# therefore determines the unique choice of multiplier for the whole row.
function first_entries(alphabet::Vector{T}, units) where T
    covered = Set{T}()
    heads = T[]
    for x in alphabet
        (iszero(x) || x in covered) && continue
        orbit = [u*x for u in units]
        push!(heads, one(T) in orbit ? one(T) : x)
        union!(covered, orbit)
    end
    heads
end

# Step 1. This catalogue enumerates nonzero row representatives only.
# On an actual support, a zero row rules out every solution if 0 ∉ Γ.
function directions(alphabets, target::Vector{T}, units) where T
    m = length(alphabets)
    order = [Dict(x => i for (i,x) in enumerate(s)) for s in alphabets]
    leaders = [Set(first_entries(s, units)) for s in alphabets]
    rows = NTuple{m,T}[]
    for row in Iterators.product(alphabets...)
        j = findfirst(!iszero, row)
        isnothing(j) && continue
        row[j] in leaders[j] && push!(rows, row)
    end
    sort!(rows, by=row -> ntuple(j -> order[j][row[j]], m))
    rows, units
end
directions(alphabets, target) =
    directions(alphabets, target, legacy_multipliers(alphabets, target))

"""Reusable description of B for one level. Each traversal has a private buffer."""
struct RHSPlan{T}
    k::Int
    target::Vector{T}
    units::Vector{T}
    heads::Vector{T}
    allow_zero::Bool
end
# Step 4. Representatives of the nonzero right-hand sides.
function rhs_plan(target, units, k)
    k > 0 || throw(ArgumentError("the number of rows must be positive"))
    RHSPlan(k, target, units, first_entries(target, units), any(iszero, target))
end

# A representative has a zero prefix, one chosen nonzero entry, and an
# arbitrary suffix. Increment only the suffix. The zero vector never occurs.
function each_rhs(visit, plan::RHSPlan{T}) where T
    k, D = plan.k, plan.target
    b = zeros(T, k)
    digits = ones(Int, k)
    for j in 1:(plan.allow_zero ? k : 1)
        for x in plan.heads
            b[j] = x
            for h in j+1:k
                b[h] = D[1]
            end
            while true
                visit(b)
                h = k
                while h > j && digits[h] == length(D)
                    digits[h] = 1
                    b[h] = D[1]
                    h -= 1
                end
                h == j && break
                digits[h] += 1
                b[h] = D[digits[h]]
            end
        end
        b[j] = zero(T)
    end
    nothing
end

# Reduction and intersection of affine families
# R*c = d for each column d of RRB, always restricted to (C*)^m.
struct Families{T}
    R::Matrix{T}
    pivots::Vector{Int}
    rhs::Vector{Vector{T}}
end

# Reduce [A | I] using pivots only from A. The last k columns record E.
function elimination(A::Matrix{T}) where T
    k, m = size(A)
    M = zeros(T, k, m+k)
    M[:, 1:m] = A
    for i in 1:k
        M[i,m+i] = one(T)
    end
    pivots = Int[]
    for j in 1:m
        p = length(pivots) + 1
        p > k && break
        q = p
        while q <= k && iszero(M[q,j])
            q += 1
        end
        q > k && continue
        push!(pivots, j)
        if p != q
            for t in j:m+k
                M[p,t], M[q,t] = M[q,t], M[p,t]
            end
        end
        a = M[p,j]
        if !isone(a)
            for t in j:m+k
                M[p,t] /= a
            end
        end
        for i in 1:k
            i == p && continue
            factor = M[i,j]
            iszero(factor) && continue
            M[i,j] = zero(T)
            for t in j+1:m+k
                iszero(M[p,t]) || (M[i,t] -= factor*M[p,t])
            end
        end
    end
    M[1:length(pivots),1:m], M[:,m+1:end], pivots
end

function apply_rows!(out, M, b)
    fill!(out, zero(eltype(out)))
    for j in axes(M,2)
        x = b[j]
        iszero(x) && continue
        for i in axes(M,1)
            a = M[i,j]
            iszero(a) && continue
            out[i] += isone(a) ? x : a*x
        end
    end
    out
end
apply_rows(M::AbstractMatrix{T}, b) where T =
    apply_rows!(Vector{T}(undef, size(M,1)), M, b)

# A pivot is fixed exactly when its row has no free-variable term.
# Over C finitely many proper hyperplanes cannot cover the free parameters.
fixed_pivots(R) = [i for i in axes(R,1) if count(!iszero, view(R,i,:)) == 1]
admissible(d, fixed) = all(i -> !iszero(d[i]), fixed)

# Algorithm 1, step 5. Work with one representative at a time. E*(u*b) = u*(E*b).
function multiple_rhs(A::Matrix{T}, plan::RHSPlan{T}) where T
    size(A,1) == plan.k || throw(DimensionMismatch("right-hand side length"))
    multiple_rhs(elimination(A), plan)
end

# Algorithm 2 already needs the pivots to test row independence. Reuse that
# reduction, including E, so that only the right-hand sides are transformed.
function multiple_rhs(reduced::Tuple{Matrix{T},Matrix{T},Vector{Int}},
                      plan::RHSPlan{T}) where T
    R, E, pivots = reduced
    k, m = plan.k, size(R,2)
    r = length(pivots)
    size(E) == (k,k) || throw(DimensionMismatch("right-hand side length"))
    size(R,1) == r <= min(k,m) || throw(DimensionMismatch("reduced rank"))
    fixed = fixed_pivots(R)
    rhs = Vector{T}[]
    v = Vector{T}(undef, k)
    each_rhs(plan) do b
        apply_rows!(v, E, b)
        all(iszero, view(v, r+1:k)) && admissible(v, fixed) || return
        for u in plan.units
            push!(rhs, isone(u) ? v[1:r] : [u*v[i] for i in 1:r])
        end
    end
    # The homogeneous system has a point in (C*)^m iff no pivot is fixed at 0.
    if plan.allow_zero && r < m && isempty(fixed)
        push!(rhs, zeros(T, r))
    end
    Families(R, pivots, rhs)
end
multiple_rhs(A::Matrix{T}, target::Vector{T}, units=T[one(T)]) where T =
    multiple_rhs(A, rhs_plan(target, units, size(A,1)))

# Algorithm 1, step 8, shared by a catalogue and a query. The column iterators may
# transport an affine family from a representative to its member on demand.
function intersection(first_data, second_data)
    A, pa, left = first_data
    B, _, right = second_data
    size(A,2) == size(B,2) || throw(DimensionMismatch("coefficient spaces differ"))
    T = eltype(A)
    rhs = Vector{T}[]
    if A == B
        allowed = Set(right)
        for d in left
            d in allowed && push!(rhs, d)
        end
        return Families(A, pa, rhs)
    end

    R, E, pivots = elimination(vcat(A, B))
    r = length(pivots)
    fixed = fixed_pivots(R)
    E1 = view(E, :, 1:size(A,1))
    E2 = view(E, :, size(A,1)+1:size(E,2))
    # Join only pairs for which the bottom blocks of E1*d1 and E2*d2 cancel.
    # Each column of the two inputs already includes its full U-orbit.
    compatible = Dict{Vector{T},Vector{Vector{T}}}()
    for d2 in right
        w = apply_rows(E2, d2)
        push!(get!(Vector{Vector{T}}, compatible, -w[r+1:end]), w[1:r])
    end
    for d1 in left
        v = apply_rows(E1, d1)
        matches = get(compatible, v[r+1:end], nothing)
        isnothing(matches) && continue
        top = view(v, 1:r)
        for w in matches
            d = top + w
            admissible(d, fixed) && push!(rhs, d)
        end
    end
    Families(R, pivots, rhs)
end

function meet(a::Families, b::Families)
    isempty(a.rhs) && return a
    isempty(b.rhs) && return b
    intersection((a.R, a.pivots, a.rhs), (b.R, b.pivots, b.rhs))
end

# Actions on coefficient sets
# Definition 2.3. The multipliers in an action are independent.
struct Action{T}
    perm::Vector{Int}
    units::Vector{T}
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

# Extend only permutations that preserve the individual spectra.
function actions(alphabets, units::Vector{T}) where T
    m = length(alphabets)
    spectra = Set.(alphabets)
    prefixes = [Int[]]
    for j in 1:m
        prefixes = [[p; h] for p in prefixes for h in 1:m
                    if !(h in p) && spectra[h] == spectra[j]]
    end
    out = Action{T}[]
    for p in prefixes, u in Iterators.product(ntuple(_ -> units, m)...)
        push!(out, Action(p, collect(u)))
    end
    # Every representative has action 1, even if the supplied U starts with ω.
    identity = findfirst(a -> a.perm == 1:m && all(isone, a.units), out)
    out[1], out[identity] = out[identity], out[1]
    out
end

# Algorithm 1, steps 8–10. Apply a single action to every component. If R = I the new
# solution columns follow directly from y_j = u_j*c_{π(j)}.
function transported(f::Families, a::Action)
    p, u = a.perm, a.units
    if p == 1:length(p) && all(isone, u)
        return f.R, f.pivots, f.rhs
    end
    if length(f.pivots) == length(p)
        return f.R, f.pivots, ([u[j]*d[p[j]] for j in eachindex(p)] for d in f.rhs)
    end
    transformed = [f.R[i,p[j]] / u[j] for i in axes(f.R,1), j in eachindex(p)]
    R, E, pivots = elimination(transformed)
    R, pivots, (apply_rows(E, d) for d in f.rhs)
end

intersect_members(f, a, g, b) = intersection(transported(f, a), transported(g, b))

# A hash is only a lookup aid. Resolve every collision by comparing R and
# the full column sets. ZMC is an output flag, not a grouping condition.
const GroupIndex = Dict{Tuple{UInt,UInt},Vector{Tuple{Int,Int}}}
fingerprint(R, rhs) = (hash(R), sum(hash, rhs; init=UInt(0)))

# Algorithm 1, steps 9–10. Compare whole sets in representative order.
function group_member!(groups, index, acts, f, zmc, ids, number)
    positions = get(index, fingerprint(f.R, f.rhs), nothing)
    if !isnothing(positions)
        allowed = Set(f.rhs)
        for (g, a) in positions
            rep = groups[g].full
            length(rep.rhs) == length(allowed) || continue
            R, _, cols = transported(rep, acts[a])
            R == f.R && all(in(allowed), cols) || continue
            push!(groups[g].members, Member(ids, number, a))
            return g, a
        end
    end
    # Ordered registration makes the first member the least-numbered one.
    push!(groups, Group(f, [Member(ids, number, 1)], zmc))
    g = length(groups)
    for (a, action) in enumerate(acts)
        R, _, cols = transported(f, action)
        key = fingerprint(R, cols)
        push!(get!(Vector{Tuple{Int,Int}}, index, key), (g, a))
    end
    g, 1
end

# System numbers, zero columns and infeasible systems
# Number systems by size and then lexicographically, as in (3).
function system_number(n::Integer, ids)
    k = length(ids)
    1 <= k <= n || throw(ArgumentError("expected 1 to N row indices"))
    q = big(0)
    prev = 0
    for (p, i) in enumerate(ids)
        i isa Integer && !(i isa Bool) && prev < i <= n ||
            throw(ArgumentError("row indices must increase within 1:N"))
        q += binomial(big(n),p) - binomial(big(n)-i,k-p+1)
        prev = i
    end
    q
end

function equation_ids(n, number)
    q = big(number)
    1 <= q < (big(1) << n) || throw(ArgumentError("system number out of range"))
    k = 1
    while q > binomial(big(n), k)
        q -= binomial(big(n), k)
        k += 1
    end
    ids = Int[]
    for j in 1:n
        block = binomial(big(n-j), k-1)
        if q > block
            q -= block
        else
            push!(ids, j)
            k -= 1
            iszero(k) && break
        end
    end
    ids
end

function each_subset(visit, n, k)
    1 <= k <= n || return
    ids = collect(1:k)
    while true
        visit(ids) === false && return
        p = k
        while p > 0 && ids[p] == n-k+p
            p -= 1
        end
        p == 0 && return
        ids[p] += 1
        for j in p+1:k
            ids[j] = ids[j-1]+1
        end
    end
end

# Algorithm 1, step 2. Keep the sets Z_j, including systems omitted by pruning or stopping.
struct ZeroColumnIndex
    n::Int
    columns::Vector{BitSet}
end
function zero_columns(rows, m)
    ZeroColumnIndex(length(rows), [BitSet(i for i in eachindex(rows) if iszero(rows[i][j]))
                                    for j in 1:m])
end
has_zero_column(z::ZeroColumnIndex, ids) = any(S -> all(in(S), ids), z.columns)
function Base.in(q::Integer, z::ZeroColumnIndex)
    1 <= q < (big(1) << z.n) && has_zero_column(z, equation_ids(z.n, q))
end

# Only expand this union for an explicit catalogue or a requested pilot prefix.
function zmc_numbers(z::ZeroColumnIndex, depth=z.n)
    out = Set{BigInt}()
    for column in z.columns
        rows = collect(column)
        for k in 1:min(depth, length(rows))
            each_subset(length(rows), k) do s
                push!(out, system_number(z.n, rows[s]))
            end
        end
    end
    sort!(collect(out))
end

# Algorithm 1, steps 3, 7 and 11–12. Numbers arrive in increasing order.
struct NoSolutionIndex{I<:Integer}
    ranges::Vector{UnitRange{I}}
end
function Base.in(q::Integer, ns::NoSolutionIndex)
    i = searchsortedlast(ns.ranges, q:q; by=first)
    i > 0 && q <= last(ns.ranges[i])
end

function record_ns!(ns::NoSolutionIndex, lo, hi)
    lo > hi && return
    ranges = ns.ranges
    if !isempty(ranges) && last(ranges[end])+1 == lo
        ranges[end] = first(ranges[end]):hi
    else
        push!(ranges, lo:hi)
    end
    nothing
end

# Column d contains binomial(n-i,d) for all i. Use Pascal's identity
# to extend the table only to the current level.
function extend_ranks!(columns::Vector{Vector{I}}, n) where I
    v = zeros(I, n)
    for i in n-1:-1:1
        v[i] = v[i+1] + (isempty(columns) ? one(I) : columns[end][i+1])
    end
    push!(columns, v)
end

function candidate_number(columns, upper, ids)
    q = upper
    k = length(ids)
    for (j,i) in enumerate(ids)
        q -= columns[k-j+1][i]
    end
    q
end

# The parent deleting position k-1 has known number. Moving that deletion
# one position left changes just one term in (3).
# Algorithm 1, step 7. Check the other immediate subsystems.
function rejected_parent(ns::NoSolutionIndex{I}, columns, ids, right_number) where I
    q = I(right_number)
    k = length(ids)
    for j in k-2:-1:1
        w = columns[k-j]
        q += w[ids[j]] - w[ids[j+1]]
        q in ns && return true
    end
    false
end

# Algorithm 1, step 6. One bounded cursor per contributing group. During the merge
# a batch may append new members, so fix all upper bounds before visiting.
struct Cursor
    number::BigInt
    group::Int
    pos::Int
    stop::Int
end
function advance!(heap, members)
    current = first(heap)
    next = if current.pos == current.stop
        pop!(heap)
    else
        i = current.pos+1
        Cursor(members[i].num, current.group, i, current.stop)
    end
    isempty(heap) && return
    j = 1
    while 2j <= length(heap)
        child = 2j
        if child < length(heap) && heap[child+1].number < heap[child].number
            child += 1
        end
        next.number <= heap[child].number && break
        heap[j] = heap[child]
        j = child
    end
    heap[j] = next
end

function each_level_member(visit, groups, level)
    heap = Cursor[]
    for (g, group) in enumerate(groups)
        v = group.members
        length(last(v).ids) == level || continue
        i = searchsortedfirst(v, level; lt=(a,b) -> length(a.ids) < b)
        push!(heap, Cursor(v[i].num, g, i, length(v)))
    end
    sort!(heap, by=c -> c.number)
    while !isempty(heap)
        head = first(heap)
        members = groups[head.group].members
        member = members[head.pos]
        advance!(heap, members)
        visit(head.group, member)
    end
end

struct Candidate
    ids::Tuple{Vararg{Int}}
    left::Tuple{Int,Int}
    right::Tuple{Int,Int}
end
Candidate(ids) = Candidate(Tuple(ids), (0,0), (0,0))

function join_prefix!(visit, prefix, ns, columns)
    for i in 1:length(prefix)-1, j in i+1:length(prefix)
        g, a = prefix[i]
        h, b = prefix[j]
        ids = (a.ids..., last(b.ids))
        rejected_parent(ns, columns, ids, b.num) && continue
        visit(Candidate(ids, (g, a.action), (h, b.action)))
    end
    empty!(prefix)
end

function each_intersection_candidate(visit, groups, k, ns, columns)
    prefix = Tuple{Int,Member}[]
    each_level_member(groups, k-1) do g, member
        if !isempty(prefix)
            ids = first(prefix)[2].ids
            all(j -> ids[j] == member.ids[j], 1:k-2) ||
                join_prefix!(visit, prefix, ns, columns)
        end
        push!(prefix, (g,member))
    end
    join_prefix!(visit, prefix, ns, columns)
end

# Problems and algorithms
include("problems.jl")

include("algorithm1.jl")
include("algorithm2.jl")
using .Closures: algorithm2, catalogue_groups, closure_maps

# Markdown output
# Public groups are ordered by their first system.
mt(x::Integer)=string(x)
mt(x::Rational)=denominator(x)==1 ? string(numerator(x)) : string(numerator(x),"/",denominator(x))
function mt(x::Complex)
    a,b = reim(x)
    iszero(b) && return mt(a)
    term = abs(b)==1 ? "i" : mt(abs(b))*"i"
    (iszero(a) ? "" : mt(a)) * (b < 0 ? "-" : iszero(a) ? "" : "+") * term
end
sortvalue(x) = x
sortvalue(x::Complex) = reim(x)
function mt(x::Eis)
    a,b=x.a+x.b,2x.b  # x=a+b*omega
    iszero(b) && return mt(a)
    term = abs(b)==1 ? "\\omega" : mt(abs(b))*"\\omega"
    iszero(a) ? (b<0 ? "-" : "")*term : mt(a)*(b<0 ? "-" : "+")*term
end
tupletex(v, format=mt) = "("*join(format.(v),",")*")"
idtex(n,s) = string(n,"_{(",join(s,","),")}")
mathwrap(s) = "\$"*s*"\$"

# In the equation table use the same roots in the row and the linear form.
row_entry(x) = mt(x)
row_entry(x::Eis) = x == ω^2 ? raw"\omega^2" : x == -(ω^2) ? raw"-\omega^2" : mt(x)

function equationtex(row)
    out = IOBuffer()
    for (k,x) in enumerate(row)
        iszero(x) && continue
        a = row_entry(x)
        if startswith(a,"-")
            print(out,"-")
            a = row_entry(-x)
        elseif position(out) > 0
            print(out,"+")
        end
        if a != "1"
            if occursin(r"[-+/]",a)
                print(out,"(",a,")")
            else
                print(out,a)
                endswith(a,raw"\omega") && print(out," ")
            end
        end
        print(out,k < 10 ? "c_$k" : "c_{$k}")
    end
    position(out) == 0 && print(out,"0")
    print(out,raw"\in\Gamma")
    String(take!(out))
end

function write_equations(io,rows)
    println(io,raw"| $j$ | $r_j$ | Equation |")
    println(io,"|---:|:---:|:---|")
    for (j,r) in enumerate(rows)
        println(io,"| ",j," | ",mathwrap(tupletex(r,row_entry))," | ",mathwrap(equationtex(r))," |")
    end
end

function expr(offset, terms)
    out=iszero(offset) ? "" : mt(offset)
    for (z,symbol) in terms
        iszero(z) && continue
        if z==one(z)
            out *= (isempty(out) ? "" : "+")*symbol
        elseif z== -one(z)
            out *= "-"*symbol
        else
            out *= (isempty(out) ? "" : "+")*"("*mt(z)*")"*symbol
        end
    end
    isempty(out) ? "0" : out
end
function print_families(io, f; representative=true)
    m = size(f.R,2)
    free=setdiff(1:m,f.pivots)
    if isempty(free)
        println(io,join([mathwrap(tupletex(v)) for v in sort(f.rhs,by=v -> Tuple(sortvalue.(v)))],", "),".")
        return
    end
    println(io, representative ? "The representative consists of the following affine families.\n" :
                                 "The solutions form the following affine families.\n")
    for b in sort(f.rhs,by=v -> Tuple(sortvalue.(v)))
        v=Vector{String}(undef,m)
        for (s,j) in enumerate(free)
            v[j]="t_{$s}"
        end
        restricted = String[]
        seen = Set{Tuple}()
        for (i,j) in enumerate(f.pivots)
            v[j]=expr(b[i],[(-f.R[i,h],v[h]) for h in free])
            # Constants and nonzero multiples of a free parameter never vanish.
            # Proportional affine forms define the same excluded hyperplane.
            form = [b[i]; -f.R[i,free]]
            count(!iszero,form)>1 || continue
            key = Tuple(form ./ form[findfirst(!iszero,form)])
            key in seen && continue
            push!(seen,key)
            push!(restricted,v[j]*"\\ne0")
        end
        cond="t_1,\\ldots,t_{$(length(free))}\\in\\mathbb C^\\times"
        length(free)==1 && (cond="t_1\\in\\mathbb C^\\times")
        isempty(restricted) || (cond *= ",\\quad "*join(restricted,",\\ "))
        println(io,"- ",mathwrap("("*join(v,", ")*"),\\qquad "*cond),".")
    end
end
function intervals(ids)
    isempty(ids) && return "empty"
    out=String[]; a=b=first(ids)
    for v in Iterators.drop(ids,1)
        if v==b+1
            b=v
        else
            push!(out,a==b ? string(a) : string(a,"–",b)); a=b=v
        end
    end
    push!(out,a==b ? string(a) : string(a,"–",b))
    join(out,", ")
end
function symbolic_cubic(io)
    print(io,raw"""
## All choices of cubic roots

Write the three allowed input roots as $x_1,x_2,x_3$ and $y_1,y_2,y_3$, with distinct roots within each input. The target $\Gamma$ contains three prescribed roots. Number the nine raw cells $(x_i,y_j)$ in row-major order. Take precisely the occupied cells. Within each cell its multiplicity is arbitrary. Cross-input equalities and zero roots are allowed. The table below addresses every nonempty raw support, also when a numerical specialization merges equivalent equations. Exclude a support with a zero input column. A realized zero row requires $0\in\Gamma$.

For any rank-two support choose two independent cells $p=(a,b),q=(d,e)$ from its index list, write $\Delta=ae-bd$, and for every $(g,h)\in\Gamma^2$ form
$$
v_{pq}(g,h)=((eg-bh)/\Delta,(ah-dg)/\Delta).
$$
Keep a pair exactly when both entries are nonzero and each other occupied cell takes a value in $\Gamma$ on it. For rank one choose a nonzero cell $p$ and write every cell as $t_i p$. The free lines are $pc=g$ with $g\in\Gamma$ and $t_i g\in\Gamma$ for every cell. Delete the coordinate axes. A support of rank zero cannot realize two nonzero inputs. This is the complete coefficient set for each row of the index, including singular specializations. To require exact input or target spectra, inspect the realized cell projections or target values. Numerical group memberships and the empty-system list depend on the roots. The fixed spectra below give one fully evaluated catalogue.

<details>
<summary>Conditional solutions for all 511 labelled cubic supports</summary>

| System and occupied cells | Coefficient set |
|---|---|
""")
    for k in 1:9
        each_subset(9,k) do s
            print(io,"| ",mathwrap(idtex(system_number(9,s),s))," | ")
            if k==1
                println(io,"The line test for cell ",s[1]," (with the zero-row rule). |")
            else
                println(io,"Use the first independent pair in ",join(s,",")," and test the other listed cells. If none exists, use the rank-one or zero-row test above. |")
            end
            true
        end
    end
    println(io,"\n</details>\n")
end

count_text(n::Integer) = replace(string(n), r"(\d)(?=(?:\d{3})+$)" => s"\1,")

function group_share(n, total)
    iszero(total) && return "0 (n/a)"
    # Round the exact ratio to hundredths of a percent, even for large counts.
    hundredths = div(big(n)*10_000, total, RoundNearest)
    whole, fraction = divrem(hundredths, 100)
    string(count_text(n), " (", whole, ".", lpad(string(fraction),2,'0'), "%)")
end

sign_group(U) = length(U) == 2 && -one(first(U)) in U

function row_explanation(y; two_trip=false)
    has_zero = all(A -> any(iszero,A), y.alph)
    total = prod(A -> big(length(A)), y.alph) - Int(has_zero)
    n, U = length(y.rows), y.units
    # Each nonzero row has exactly |U| distinct multiples.
    total == n*big(length(U)) || error("inconsistent row and orbit counts")
    if two_trip
        rows = Set(r for r in Iterators.product(y.alph...) if any(!iszero,r))
        total == 8 && n == 4 && rows == Set(u .* r for r in y.rows for u in U) ||
            error("expected four pairs of opposite nonzero rows")
        return two_tripotent_rows()
    end

    zero_note = if !has_zero
        ""
    elseif any(iszero,y.target)
        "The zero row imposes no restriction. "
    else
        "If the zero row belongs to the joint support, there is no admissible solution. "
    end
    n == 0 && return zero_note * "There are no nonzero rows."
    length(U) == 1 && return zero_note * "The following table gives the nonzero rows in the prescribed order."

    symmetry = if sign_group(U)
        raw"Since $\Gamma=-\Gamma$, opposite rows yield the same condition on the coefficients. "
    elseif eltype(U) == Eis && Set(U) == Set(Eis[1,ω,ω^2])
        raw"Put $`U=\{1,\omega,\omega^2\}`$. Since $u\Gamma=\Gamma$ for every $u\in U$, " *
        raw"the rows $r,\omega r,\omega^2r$ yield the same condition on the coefficients. "
    else
        raw"Put $`U=\{" * join(mt.(U),",") * raw"\}`$. Since $u\Gamma=\Gamma$ for every $u\in U$, " *
        raw"the rows $r$ and $ur$ yield the same condition on the coefficients. "
    end
    choice = if n == 1 || !all(r -> isone(r[findfirst(!iszero,r)]), y.rows)
        "We take one representative from each orbit."
    elseif all(r -> isone(first(r)), y.rows)
        number = n == 8 ? "eight" : count_text(n)
        "We take the $number rows whose first entry is 1 as representatives."
    elseif length(U) == 2
        "Of the $(count_text(total)) nonzero rows, we retain the $(count_text(n)) whose first nonzero entry is 1."
    else
        "We take the $(count_text(n)) rows whose first nonzero entry is 1 as representatives."
    end
    symmetry * zero_note * choice
end

function support_explanation(y; two_trip=false)
    two_trip && return two_tripotent_support()
    membership = if length(y.units) == 1
        raw"$r_j$ belongs to the joint support."
    elseif sign_group(y.units)
        raw"$r_j$ or $-r_j$ belongs to the joint support."
    else
        raw"$ur_j$ belongs to the joint support for some $u\in U$."
    end
    # A zero row has no index in S. Its presence depends on the actual support.
    zero_condition = if all(A -> any(iszero,A), y.alph) && !any(iszero,y.target)
        "the zero row does not belong to the joint support and "
    else
        ""
    end
    raw"Let $S$ be the set of indices $j$ for which " * membership *
    " The required condition holds if and only if " * zero_condition *
    raw"the equations indexed by $S$ hold simultaneously. " *
    raw"We denote the set of admissible coefficient vectors by $F(S)$."
end

function numbering_example(n)
    ids = (1, 2)
    q = system_number(n, ids)
    label = mathwrap(idtex(q, ids))
    "For instance, $label denotes system $q, consisting of equations $(ids[1]) and $(ids[2])."
end

function zmc_explanation(y, depth; two_trip=false)
    numbers = zmc_numbers(y.zmc, depth)
    if two_trip && length(numbers) == 2 && all(q -> !(q in y.ns), numbers)
        a, b = map(numbers) do q
            ids = equation_ids(y.zmc.n, q)
            # Column j vanishes precisely when the system uses only rows in Z_j.
            j = only(k for (k,Z) in pairs(y.zmc.columns) if issubset(ids,Z))
            (label=mathwrap(idtex(q,ids)), condition=mathwrap("A_$j=0"))
        end
        return two_tripotent_zmc(a, b)
    end
    string(length(numbers)," zero-column systems. Ranges include both endpoints.\n\n",intervals(numbers),".")
end

function write_ns(io, y, infeasible; two_trip=false)
    println(io,"\n## NS\n")
    if two_trip
        n = length(y.rows)
        labels = (idtex(q,equation_ids(n,q)) for r in y.ns.ranges for q in r)
        println(io,two_tripotent_ns(join(labels,raw",\qquad ")))
        return
    end
    # Keep the interval representation for other catalogues and pilot runs.
    println(io,infeasible," systems have no admissible solution. Ranges include both endpoints.\n")
    for (i,r) in enumerate(y.ns.ranges)
        i > 1 && print(io,", ")
        a,b = first(r),last(r)
        print(io,a == b ? string(a) : string(a,"–",b))
    end
    println(io,isempty(y.ns.ranges) ? "Empty." : ".")
end

overdetermined(v, m) = length(v.ids) > m
all_overdetermined(g, m) = all(v -> overdetermined(v, m), g.members)

function signed_indices(a)
    all(u -> u == 1 || u == -1, a.units) ||
        throw(ArgumentError("signed indices require multipliers in {1,-1}"))
    Int.(a.units) .* a.perm
end

function two_tripotent_set(ids, f, target)
    lhs = raw"F(\{" * join(ids,",") * raw"\})="
    if ids == (1,) && f.pivots == [1] && f.R == [1 1] &&
            length(f.rhs) == length(target) == 3 &&
            Set(Tuple(d) for d in f.rhs) == Set((a,) for a in target)
        # For c1 + c2 = a, putting t = c2 excludes exactly t = 0 and t = a.
        return lhs * raw"\{(a-t,t)\mid a\in\Gamma,\ t\in\mathbb C\setminus\{0,a\}\}."
    end
    # Only an identity reduction gives the coefficient pairs directly.
    f.pivots == [1,2] && f.R == [1 0; 0 1] || return nothing
    points = sort(f.rhs,by=Tuple)
    if any(p -> any(!isinteger,p), points)
        entry(x) = x == 1//2 ? raw"\frac12" : x == -1//2 ? raw"-\frac12" : mt(x)
        pair(p) = raw"\left(" * join(entry.(p),",") * raw"\right)"
        return lhs * "\n" * raw"\left\{" * "\n" * join(pair.(points),",\n") *
               "\n" * raw"\right\}."
    end
    lhs * raw"\{" * join(tupletex.(points),raw",\,") * raw"\}."
end

function write_two_tripotent_groups(io, groups, y)
    println(io,"\n## Groups\n\n",two_tripotent_group_intro(groups))
    for (num,g) in enumerate(groups)
        star = all_overdetermined(g,y.m) ? raw"\*" : ""
        println(io,"\n### Group ",num,star,"\n")
        r = first(g.members)
        println(io,"**Representative** ",mathwrap(idtex(r.num,r.ids)),"\n")
        solution = two_tripotent_set(r.ids,g.full,y.target)
        if isnothing(solution)
            print_families(io,g.full)
        else
            println(io,"```math\n",solution,"\n```")
        end
        length(g.members) == 1 && continue
        println(io,"\n",raw"| Member | $\tau$ |","\n|:---|:---:|")
        for v in Iterators.drop(g.members,1)
            tau = signed_indices(y.acts[v.action])
            println(io,"| ",mathwrap(idtex(v.num,v.ids))," | ",mathwrap(tupletex(tau))," |")
        end
    end
end

# Encode each UTF-8 byte outside the unreserved set, leaving separators to join.
function url_component(part)
    io = IOBuffer()
    for b in codeunits(part)
        if b in 0x41:0x5a || b in 0x61:0x7a || b in 0x30:0x39 || b in codeunits("-._~")
            write(io,b)
        else
            print(io,'%',uppercase(string(b;base=16,pad=2)))
        end
    end
    String(take!(io))
end

function catalogue_reference(io, destination)
    fallback = "`catalogue.jl`"
    if isnothing(destination)
        io isa IOStream && io !== stdout && return fallback
        return "[catalogue.jl](../julia%20codes/catalogue.jl)"
    end
    isempty(destination) && return fallback
    path = try
        source = @__FILE__
        isfile(source) || return fallback
        relpath(source,dirname(abspath(destination)))
    catch err
        err isa Union{ArgumentError,Base.IOError,SystemError} || rethrow()
        return fallback
    end
    # On Windows, relpath can return the absolute source on another drive.
    (isempty(path) || isabspath(path)) && return fallback
    href = join(url_component.(splitpath(path)),"/")
    "[catalogue.jl]($href)"
end

"""Write a Markdown catalogue. For file output, pass the file path as `destination`.

The full two-tripotent catalogue uses the main results link on standard output.
A file uses a relative link or, if the path is unavailable, the unlinked file name.
"""
function writecatalogue(io, y; name="example", pilot=false, destination=nothing)
    y.complete || pilot || throw(ArgumentError("a partial run cannot be published as a catalogue"))
    println(io,"# ",get(catalogue_titles,name,name),"\n")
    two_trip = name=="2_tripotent" && y.complete && (y.alph,y.target,y.units)==problem(name;with_units=true)
    if two_trip
        # Both input alphabets and the target have the same ordered roots.
        spectrum = raw"\{" * join(mt.(y.target),",") * raw"\}"
        println(io,"## Problem\n\n",two_tripotent_statement(spectrum),"\n")
    end
    n,m=length(y.rows),length(y.alph)
    good=filter(g -> !g.zmc,y.groups)
    nfeasible=sum(s.feasible for s in y.counts;init=big(0))
    depth=pilot && !y.complete ? last(y.counts).k : n
    total=sum(binomial(big(n),k) for k in 1:depth;init=big(0))
    depth<n && println(io,"Partial timing run through level ",depth,". Counts and index sets below apply only to this prefix.\n")
    direct=sum(s.evaluated for s in y.counts if s.k<=m;init=big(0))
    intersections=sum(s.evaluated for s in y.counts if s.k>m;init=big(0))
    # Feasibility includes zero-column systems. Both percentages use the listed groups.
    over(v) = overdetermined(v,m)
    entirely=count(g->all_overdetermined(g,m),good)
    containing=count(g->any(over,g.members),good)
    ngroups=length(good)
    println(io,"## Statistics\n")
    if name=="2_cubic"
        println(io,"The evaluated catalogue uses input roots {1,2,4}, {7,11,16} and target {8,13,20}. The final index gives the solution rule for all 511 labelled supports for arbitrary prescribed cubic roots.\n")
    end
    println(io,"| Quantity | Count |\n|:---|---:|")
    total_label = y.complete ? "All systems" : "Systems in this prefix"
    for (label,val) in (("One-row equations",n),(total_label,total),
            ("Systems solved by RREF",direct),("Intersections",intersections),
            ("Feasible systems",nfeasible),("Groups",ngroups))
        println(io,"| ",label," | ",count_text(val)," |")
    end
    println(io,"| Groups consisting entirely of overdetermined systems | ",
            group_share(entirely,ngroups)," |")
    println(io,"| Groups containing at least one overdetermined system | ",
            group_share(containing,ngroups)," |")
    if two_trip && ngroups==5 && entirely==containing==1
        i=findfirst(g->any(over,g.members),good)
        members=good[i].members
        if length(members)==2 && all(v->length(v.ids)==3,members)
            println(io,"\nBoth percentages refer to the five groups. Only Group $i contains overdetermined systems, and both of its members have three equations.")
        end
    elseif ngroups>0
        println(io,"\nBoth percentages refer to all groups. The last count includes the preceding one.")
    end
    println(io,"\n## One-row equations\n")
    if !two_trip
        print(io,raw"The target is $`\Gamma=\{",join(mt.(y.target),","),raw"\}`$. Every coefficient must be nonzero. ")
    end
    println(io,row_explanation(y; two_trip),"\n")
    write_equations(io,y.rows)
    if !isempty(y.rows)
        println(io,"\n",support_explanation(y; two_trip))
    end
    if depth >= 2
        println(io,"\n",numbering_example(n))
    end
    println(io,"\n## ZMC\n\n",zmc_explanation(y, depth; two_trip))
    full_two_trip = two_trip && !pilot
    write_ns(io, y, total-nfeasible; two_trip=full_two_trip)
    if full_two_trip
        write_two_tripotent_groups(io,good,y)
        println(io,"\n## Julia\n\n",catalogue_reference(io,destination))
        return
    end
    println(io,"\n## Groups\n\nFor each member, ",mathwrap("\\tau(c)_j=u_j c_{\\pi(j)}"),". An entry gives the permutation and the component multipliers in that order.\n")
    for (num,g) in enumerate(good)
        r=first(g.members)
        println(io,"### ",num,". Group\n\n",mathwrap(idtex(r.num,r.ids)),". ")
        print_families(io,g.full)
        println(io)
        for v in Iterators.drop(g.members,1)
            a=y.acts[v.action]
            println(io,"- ",mathwrap(idtex(v.num,v.ids)*"\\quad \\pi="*tupletex(a.perm)*",\\ u="*tupletex(a.units)),".")
        end
        println(io)
    end
    name=="2_cubic" && symbolic_cubic(io)
end

# Catalogue interface
"""Compute the full Algorithm 1 catalogue for exact spectra or a named problem."""
catalogue(spectra, target, multipliers=nothing; options...) =
    algorithm1(spectra, target, multipliers; options...)

function catalogue(name::AbstractString; options...)
    name in ("6_tripotent","5_quadripotent") &&
        throw(ArgumentError("use query.jl for these ungrouped problems"))
    catalogue(problem(name; with_units=true)...; options...)
end

algorithm1(name::AbstractString; options...) = catalogue(name; options...)

end
