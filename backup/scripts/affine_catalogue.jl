# Exact affine coefficient catalogues. Julia 1.12, standard library only.
# See docs/affine_catalogue.md or the usage printed by --help.
module AffineCatalogue
include(joinpath(@__DIR__, "..", "src", "CommutingMatrixSpectra.jl"))
const CMS = CommutingMatrixSpectra
Sys.WORD_SIZE==64 || error("the integer bounds of this implementation assume 64-bit Julia")
const P = 65521
const W = let
    a = first(x for x in 2:P-1 if powermod(x, (P-1)÷3, P) != 1)
    powermod(a, (P-1)÷3, P)
end
@assert all(rem(P,k)!=0 for k in 2:isqrt(P)) && mod(W^2+W+1,P)==0
modp(x) = mod(x,P)
const INVERSES = [x == 0 ? 0 : invmod(x,P) for x in 0:P-1]
invp(x) = @inbounds INVERSES[x+1]

function alphabet(kind)
    kind == "tripotent" && return [0,1,P-1]
    kind == "quadripotent" && return [0,1,W,modp(W*W)]
    throw(ArgumentError("expected tripotent or quadripotent"))
end
function exact_alphabet(kind)
    kind == "tripotent" && return Rational{Int64}[0,1,-1]
    kind == "quadripotent" && return CMS.Eis[0,1,CMS.ω,CMS.ω^2]
    throw(ArgumentError("unknown spectral set"))
end

struct Chart{D}
    rows::Vector{NTuple{D,Int}}       # RREF over the certified auxiliary field
    witnesses::Vector{Int}            # indices into the normalized augmented rows
end
struct Geometry{D}
    kind::String
    units::Vector{Int}
    scalar_rep::Vector{Int}
    scalar_phase::Vector{Int}
    rows::Vector{NTuple{D,Int}}
    raw_codes::Vector{Int}
    orders::Dict{NTuple{D,Int},Vector{NTuple{D,Int}}}
end

function Geometry(kind::String, ::Val{D}) where D
    # Nonzero determinants have |det| <= D^(D/2). For Eisenstein integers use
    # |det|^2 < P. The bound for integer determinants can be compared squared.
    D^D < (kind=="tripotent" ? Int64(P)^2 : Int64(P)) ||
        throw(ArgumentError("no certificate for the reduction at this dimension"))
    symbols=alphabet(kind); units=symbols[2:end]
    mult=[units[argmin([modp(x*u) for u in units])] for x in 0:P-1]
    reps=[modp(x*mult[x+1]) for x in 0:P-1]
    rows=NTuple{D,Int}[]; codes=Int[]; q=length(symbols)
    for code in 1:q^D-1
        digits=ntuple(i -> (code ÷ q^(i-1)) % q, Val(D))
        digits[findfirst(!iszero,digits)]==1 || continue
        push!(rows,ntuple(i->symbols[1+digits[i]],Val(D))); push!(codes,code)
    end
    Geometry{D}(kind,units,reps,mult,rows,codes,Dict{NTuple{D,Int},Vector{NTuple{D,Int}}}())
end

function residual(rows, row::NTuple{D,Int}) where D
    for b in rows
        pivot=findfirst(!iszero,b)::Int
        t=row[pivot]
        iszero(t) || (row=ntuple(i->modp(row[i]-t*b[i]),Val(D)))
    end
    pivot=findfirst(!iszero,row)
    isnothing(pivot) && return nothing
    factor=invp(row[pivot])
    ntuple(i->modp(row[i]*factor),Val(D))
end
function extend(rows::Vector{NTuple{D,Int}}, v::NTuple{D,Int}) where D
    pivot=findfirst(!iszero,v)::Int
    onlyaxis(b)=count(!iszero,b)==1
    onlyaxis(v) && return nothing
    out=NTuple{D,Int}[]
    for b in rows
        t=b[pivot]
        w=iszero(t) ? b : ntuple(i->modp(b[i]-t*v[i]),Val(D))
        onlyaxis(w) && return nothing
        push!(out,w)
    end
    push!(out,v)
    sort!(out;by=b->findfirst(!iszero,b))
end
function kernel(rows::Vector{NTuple{D,Int}}) where D
    pivots=[findfirst(!iszero,b)::Int for b in rows]
    free=setdiff(1:D,pivots)
    [ntuple(i->begin
        id=findfirst(==(i),pivots)
        isnothing(id) ? Int(i==f) : modp(-rows[id][f])
    end,Val(D)) for f in free]
end
function rank_one_key(g::Geometry{D}, w, marked=0) where D
    best=ntuple(_->typemax(UInt64),Val(D))
    for x in unique(w)
        x==0 && continue
        t=invp(x)
        v=sort!([UInt64(g.scalar_rep[1+modp(t*w[i])]) for i in 1:D if i!=marked])
        marked==0 || pushfirst!(v,UInt64(g.scalar_rep[1+modp(t*w[marked])]))
        key=NTuple{D,UInt64}(v)
        isless(key,best) && (best=key)
    end
    best
end
# Count the full monomial group orbit of a one-dimensional subspace.
function point_orbit_size(g::Geometry{D},w) where D
    freq=Dict{Int,Int}()
    for y in w
        z=g.scalar_rep[y+1];freq[z]=get(freq,z,0)+1
    end
    base=first(x for x in w if !iszero(x))
    scales=Set(g.scalar_rep[1+modp(y*invp(base))] for y in w if !iszero(y))
    valid=count(scales) do scale
        all(get(freq,g.scalar_rep[1+modp(z*scale)],0)==n for (z,n) in freq)
    end
    u=length(g.units)
    stabilizer=valid*u^(1+get(freq,0,0))*prod(factorial(n) for n in values(freq))
    factorial(D)*u^D ÷ stabilizer
end

function block_orders!(g::Geometry{D},blocks::NTuple{D,Int}) where D
    get!(g.orders,blocks) do
        v=collect(1:D); out=NTuple{D,Int}[]
        function visit(i)
            if i>D
                push!(out,Tuple(v)); return
            end
            for j in i:D
                blocks[v[j]]==blocks[i] || continue
                v[i],v[j]=v[j],v[i]
                visit(i+1)
                v[i],v[j]=v[j],v[i]
            end
        end
        visit(1);out
    end
end
# Multilinear minors, including the signs of the ordered positions.
function minor_data(a::Vector{NTuple{D,Int}},::Val{S}) where {D,S}
    dets=zeros(Int,D,D,S==2 ? 1 : D)
    cols=NTuple{3,Int}[]; vals=Int[]
    x,y=a[1:2]
    if S==2
        for i in 1:D-1,j in i+1:D
            v=modp(x[i]*y[j]-x[j]*y[i])
            dets[i,j,1]=v; dets[j,i,1]=modp(-v)
            push!(cols,(i,j,0));push!(vals,v)
        end
    else
        z=a[3]
        for i in 1:D-2,j in i+1:D-1,k in j+1:D
            v=modp(x[i]*(y[j]*z[k]-y[k]*z[j])-x[j]*(y[i]*z[k]-y[k]*z[i])+x[k]*(y[i]*z[j]-y[j]*z[i]))
            n=modp(-v)
            dets[i,j,k]=dets[j,k,i]=dets[k,i,j]=v
            dets[i,k,j]=dets[j,i,k]=dets[k,j,i]=n
            push!(cols,(i,j,k));push!(vals,v)
        end
    end
    dets,cols,vals
end
mix64(a::UInt64)=((a ⊻ (a>>30))*0xbf58476d1ce4e5b9) ⊻ (((a ⊻ (a>>30))*0xbf58476d1ce4e5b9)>>27)
function invariant_order(g::Geometry{D}, cols, vals, marked=0) where D
    exponent=length(g.units)==2 ? 2 : 6
    weights=[exponent==2 ? modp(x*x) : modp(modp(x*x*x)^2) for x in vals]
    total=modp(sum(weights)); t=invp(total)
    tags=zeros(UInt64,D)
    for (ids,v) in zip(cols,weights)
        z=total==0 ? Int(!iszero(v)) : modp(t*v)
        h=mix64(UInt64(z+1))
        for j in ids
            j==0 || (tags[j]+=h)
        end
    end
    # With a marked denominator the remaining ordered positions still use
    # permutation-invariant tags, while the marked position forms a singleton.
    order=sort(collect(1:D);by=j->(j!=marked,tags[j]))
    alike(i,j)=(i==marked)==(j==marked) && tags[i]==tags[j]
    blocks=ntuple(i->findfirst(j->alike(order[j],order[i]),1:D)::Int,Val(D))
    order,block_orders!(g,blocks)
end
@inline function normalized_code(g,a,b,c)
    firstnz = !iszero(a) ? a : !iszero(b) ? b : c
    t=@inbounds g.scalar_phase[firstnz+1]
    (UInt64(modp(a*t))<<32) | (UInt64(modp(b*t))<<16) | UInt64(modp(c*t))
end
# Choose an ordered basis following the invariant coordinate order. Normalize it
# to the identity and enumerate its phases. The phase of every other column is
# fixed by its first nonzero entry. A common phase acts trivially.
function thick_key(g::Geometry{D}, a, ::Val{S}, marked=0) where {D,S}
    dets,cols,vals=minor_data(a,Val(S))
    order, permutations=invariant_order(g,cols,vals,marked)
    best=ntuple(_->typemax(UInt64),Val(D))
    multiplicity=0
    zero_cols=count(j->all(v->iszero(v[j]),a),1:D)
    for reorder in permutations
        perm=ntuple(j->order[reorder[j]],Val(D))
        which=findfirst(cols) do v
            i,j,k=v
            dets[perm[i],perm[j],S==2 ? 1 : perm[k]]!=0
        end
        pi,pj,pk=cols[which::Int]
        i=perm[pi];j=perm[pj];k=S==2 ? 1 : perm[pk]
        t=invp(dets[i,j,k])
        aa=ntuple(h->modp(t*dets[perm[h],j,k]),Val(D))
        bb=ntuple(h->modp(t*dets[i,perm[h],k]),Val(D))
        cc=ntuple(h->S==2 ? 0 : modp(t*dets[i,j,perm[h]]),Val(D))
        for b in g.units, c in (S==2 ? (1,) : g.units)
            key=ntuple(h->normalized_code(g,aa[h],modp(b*bb[h]),modp(c*cc[h])),Val(D))
            if isless(key,best)
                best=key;multiplicity=1
            elseif best==key
                multiplicity+=1
            end
        end
    end
    u=length(g.units)
    stabilizer=multiplicity*u^(1+zero_cols)
    group=factorial(D-Int(marked!=0))*u^D
    @assert rem(group,stabilizer)==0
    best,group÷stabilizer
end

"""Orbits of choices of the target coordinate for this homogeneous flat.
Two positions belong to the same group exactly when their marked-column
canonical forms agree. The groups split an augmented orbit into the physical
input-permutation/unit orbits with the target position distinguished."""
function target_roles(g::Geometry{D},rows) where D
    isempty(rows) && return [collect(1:D)]
    a=length(rows)>D-length(rows) ? kernel(rows) : rows
    s=length(a)
    groups=Dict{NTuple{D,UInt64},Vector{Int}}()
    for j in 1:D
        key=s==1 ? rank_one_key(g,only(a),j) : s==2 ? first(thick_key(g,a,Val(2),j)) : first(thick_key(g,a,Val(3),j))
        push!(get!(groups,key,Int[]),j)
    end
    sort!(collect(values(groups));by=first)
end
function geometry_key(g::Geometry{D}, rows) where D
    r=length(rows)
    a=r>D-r ? kernel(rows) : rows
    s=length(a)
    s==1 && return (rank_one_key(g,only(a)),point_orbit_size(g,only(a)))
    s==2 && return thick_key(g,a,Val(2))
    s==3 && return thick_key(g,a,Val(3))
    error("canonical form supports row or kernel dimension at most three")
end

function write_row(io,kind,m,r,size,codes)
    println(io,join((kind,m,r,m-r,size,isempty(codes) ? "-" : join(codes,",")),'\t'))
end
function enumerate!(g::Geometry{D},last_rank, io, summary) where D
    m=D-1
    last_rank in 0:m || throw(ArgumentError("rank must be between 0 and m"))
    current=[Chart{D}(NTuple{D,Int}[],Int[])]
    write_row(io,g.kind,m,0,1,Int[])
    println(summary,join((g.kind,m,0,m,1,1),'\t'))
    for r in 1:last_rank
        next=Chart{D}[]
        keys=Dict{NTuple{D,UInt64},Int}()
        labelled=0
        for parent in current
            extensions=Set{NTuple{D,Int}}()
            for (j,row) in enumerate(g.rows)
                v=residual(parent.rows,row)
                (isnothing(v) || v in extensions) && continue
                push!(extensions,v)
                rows=extend(parent.rows,v)
                isnothing(rows) && continue
                key,n=geometry_key(g,rows)
                if haskey(keys,key)
                    @assert keys[key]==n
                    continue
                end
                keys[key]=n
                witnesses=vcat(parent.witnesses,j)
                push!(next,Chart(rows,witnesses))
                write_row(io,g.kind,m,r,n,g.raw_codes[witnesses]);labelled+=n
            end
        end
        n=length(next)
        println(summary,join((g.kind,m,r,m-r,n,labelled),'\t'))
        flush(io); flush(summary)
        println(stderr,"$(g.kind) m=$m rank=$r orbits=$n labelled=$labelled")
        current=next
    end
end

"""Lift one on-disk representative to exact spectral rows [rho | b]."""
function decode(kind,m,codes::AbstractVector{<:Integer})
    vals=exact_alphabet(kind);q=length(vals)
    all(x->0<x<q^(m+1),codes) || throw(ArgumentError("invalid row code"))
    [eltype(vals)[vals[1+mod(code÷q^(j-1),q)] for j in 1:m+1] for code in codes]
end
"""Expand one representative with a column permutation and spectral-unit exponents."""
function recover_chart(kind,m,codes; permutation=collect(1:m+1), phases=zeros(Int,m+1))
    sort(permutation)==collect(1:m+1) || throw(ArgumentError("invalid permutation"))
    length(phases)==m+1 || throw(ArgumentError("expected m+1 unit exponents"))
    D=exact_alphabet(kind); units0=D[2:end]
    units=[units0[1+mod(a,length(units0))] for a in phases]
    rows=[[v[permutation[i]]*units[i] for i in 1:m+1] for v in decode(kind,m,codes)]
    out=CMS.TripotentLC.rref_aug(rows,m)
    isnothing(out) && error("catalogue chart has no affine point")
    out
end

"""Exact disjoint fibres for a supplied labelled support S. Each output is an
RREF of [B|b]. Intersect the corresponding complex flat with (C^*)^m."""
function fixed_support(kind,m,rows0)
    D=exact_alphabet(kind);T=eltype(D)
    rows=[T[x for x in row] for row in rows0]
    all(row->length(row)==m && all(x->x in D,row),rows) ||
        throw(ArgumentError("invalid support row"))
    B=Vector{T}[]
    for row in rows
        all(iszero,row) && continue
        augmented=vcat(row,zero(T))
        trial=CMS.TripotentLC.rref_aug(vcat(B,[augmented]),m)
        length(trial)>length(B) && push!(B,augmented)
    end
    out=Vector{Vector{T}}[]
    for rhs in Iterators.product(ntuple(_->D,length(B))...)
        assigned=Vector{T}[vcat(b[1:m],t) for (b,t) in zip(B,rhs)]
        A=CMS.TripotentLC.rref_aug(assigned,m)
        CMS.TripotentLC.nonzero_ok(A,m) || continue
        check=true
        for row in rows
            v=vcat(row,zero(T))
            for eq in A
                j=findfirst(!iszero,eq[1:m])::Int
                factor=v[j]
                iszero(factor) || (v .-= factor .* eq)
            end
            if !(-v[end] in D)
                check=false;break
            end
        end
        check && push!(out,A)
    end
    out
end

include(joinpath(@__DIR__,"affine_catalogue_real.jl"))

function main(args)
    if length(args)!=4
        println("julia scripts/affine_catalogue.jl tripotent|quadripotent m max_rank output_prefix")
        return isempty(args) || args==["--help"] ? 0 : 2
    end
    kind,mstr,rstr,prefix=args
    m=parse(Int,mstr);r=parse(Int,rstr)
    m in 1:6 || error("supported input counts are 1 to 6")
    g=Geometry(kind,Val(m+1)); dir=dirname(abspath(prefix))
    mkpath(dir)
    p1,io=mktemp(dir);p2,su=mktemp(dir)
    try
        println(io,"spectrum\tinputs\trank\taffine_dimension\tlabelled_orbit_size\taugmented_row_codes")
        println(su,"spectrum\tinputs\trank\taffine_dimension\thomogeneous_orbits\tlabelled_affine_flats")
        if kind=="tripotent" && (m+1)^r<P
            real_enumerate!(g,r,io,su)
        else
            enumerate!(g,r,io,su)
        end
        close(io);close(su)
        mv(p1,prefix*".tsv";force=true)
        mv(p2,prefix*"_summary.tsv";force=true)
    finally
        isopen(io) && close(io);isopen(su) && close(su)
        isfile(p1) && rm(p1);isfile(p2) && rm(p2)
    end
    0
end
end # module
if abspath(PROGRAM_FILE)==@__FILE__
    exit(AffineCatalogue.main(ARGS))
end

