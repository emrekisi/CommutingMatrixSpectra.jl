# Exact RREF and affine components, adapted from the project implementation of Remark 3.
struct Families{T}
    R::Matrix{T}
    pivots::Vector{Int}
    rhs::Vector{Vector{T}}
end

# For the public entry point, widen integer/rational input before any elimination.
fieldtype(::Type{<:Union{Integer,Rational}}) = Rational{BigInt}
fieldtype(::Type{Complex{T}}) where {T<:Union{Integer,Rational}} = Complex{Rational{BigInt}}
fieldtype(::Type{T}) where {T<:AbstractFloat} = throw(ArgumentError("use exact roots, such as 1//3"))
fieldtype(::Type{Complex{T}}) where {T<:AbstractFloat} = throw(ArgumentError("use exact complex roots"))
fieldtype(::Type{T}) where T = T  # an exact field supplied by the caller, e.g. Q(ω)

# Row reduce A and record all row operations, including those giving 0 = b.
function elimination(A::Matrix{T}) where T
    k, m = size(A)
    R = copy(A)
    E = T[i == j ? one(T) : zero(T) for i in 1:k, j in 1:k]
    pivots = Int[]
    for j in 1:m
        p = length(pivots) + 1
        p > k && break
        q = findfirst(i -> !iszero(R[i,j]), p:k)
        isnothing(q) && continue
        q += p - 1
        if q != p
            R[p,:], R[q,:] = R[q,:], R[p,:]
            E[p,:], E[q,:] = E[q,:], E[p,:]
        end
        a = R[p,j]
        R[p,:] ./= a
        E[p,:] ./= a
        for i in 1:k
            (i == p || iszero(R[i,j])) && continue
            a = R[i,j]
            @views R[i,:] .-= a .* R[p,:]
            @views E[i,:] .-= a .* E[p,:]
        end
        push!(pivots,j)
    end
    R[1:length(pivots),:], E, pivots
end

# Only a pivot variable with no free-variable term can be identically zero.
fixed_pivots(R) = [i for i in axes(R,1) if count(!iszero, view(R,i,:)) == 1]

function apply_rows(M::AbstractMatrix{T}, values) where T
    out = zeros(T,size(M,1))
    for j in axes(M,2), i in axes(M,1)
        out[i] += M[i,j] * values[j]
    end
    out
end

function multiple_rhs(A::Matrix{T}, target::Vector{T}) where T
    R,E,pivots = elimination(A)
    r = length(pivots)
    fixed = fixed_pivots(R)
    rhs = Vector{T}[]
    for b in Iterators.product(ntuple(_ -> target, size(A,1))...)
        v = apply_rows(E,b)
        all(iszero, view(v,r+1:length(v))) || continue
        any(i -> iszero(v[i]), fixed) && continue
        push!(rhs,v[1:r])
    end
    Families(R,pivots,rhs)
end

"""Intersect two unions of affine components inside the coefficient torus."""
function meet(left::Families{T}, right::Families{T}) where T
    size(left.R,2) == size(right.R,2) || throw(DimensionMismatch("coefficient spaces differ"))
    isempty(left.rhs) && return left
    isempty(right.rhs) && return right
    if left.R == right.R
        allowed = Set(right.rhs)
        return Families(left.R,left.pivots,filter(in(allowed),left.rhs))
    end
    R,E,pivots = elimination(vcat(left.R,right.R))
    r = length(pivots)
    a = length(left.pivots)
    fixed = fixed_pivots(R)
    # Bottom rows of E give the compatibility equations. Bucket by their values
    # before joining to avoid testing incompatible pairs of right-hand sides.
    groups = Dict{Vector{T},Vector{Vector{T}}}()
    for b in right.rhs
        v = apply_rows(view(E,:,a+1:size(E,2)),b)
        push!(get!(Vector{Vector{T}},groups,-v[r+1:end]),v[1:r])
    end
    rhs = Vector{T}[]
    for b in left.rhs
        u = apply_rows(view(E,:,1:a),b)
        for v in get(groups,u[r+1:end],Vector{T}[])
            s = u[1:r] + v
            any(i -> iszero(s[i]),fixed) || push!(rhs,s)
        end
    end
    Families(R,pivots,rhs)
end

function each_subset(f, n, k)
    idx = collect(1:k)
    k > n && return
    while true
        f(idx) === false && return
        i = k
        while i > 0 && idx[i] == n-k+i
            i -= 1
        end
        i == 0 && return
        idx[i] += 1
        for j in i+1:k
            idx[j] = idx[j-1] + 1
        end
    end
end

