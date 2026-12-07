# All coordinate-nonzero affine coefficient flats for quadripotents.
# julia --startup-file=no scripts/quadripotent_catalogue.jl 4 results/quadripotent_4.tsv
# d=m+1 homogeneous coordinates, last coordinate fixed to -1 in the affine chart.
module QuadripotentCatalogue

const P = 65521
const OMEGA = findfirst(x -> x != 1 && mod(x*x+x+1, P) == 0, 1:P-1)
const UNITS = (1, OMEGA, mod(OMEGA^2, P))
const DIGITS = (0, UNITS...)
const INV = [x == 0 ? 0 : invmod(x, P) for x in 0:P-1]
const PHASE = [x == 0 ? 1 : UNITS[argmin(ntuple(i -> mod(x*UNITS[i], P),3))] for x in 0:P-1]

# Representative of every nonzero row of D^d modulo common multiplication by omega.
# The first nonzero digit is 1. Digits 0,1,2,3 stand for 0,1,omega,omega^2.
function row_codes(d)
    codes = String[]
    for digits in Iterators.product(ntuple(_ -> 0:3, d)...)
        i = findfirst(!iszero, digits)
        if !isnothing(i) && digits[i] == 1
            push!(codes,join(digits))
        end
    end
    sort!(codes)
end
decode(code) = [DIGITS[Int(c-'0')+1] for c in code]

function rref(rows::Matrix{Int})
    A = copy(rows)
    pivots = Int[]
    for j in axes(A,2)
        r = length(pivots)+1
        r > size(A,1) && break
        k = findfirst(i -> !iszero(A[i,j]), r:size(A,1))
        isnothing(k) && continue
        p = k+r-1
        for h in axes(A,2)
            A[r,h],A[p,h] = A[p,h],A[r,h]
        end
        scale = INV[A[r,j]+1]
        for h in j:size(A,2)
            A[r,h] = mod(scale*A[r,h], P)
        end
        for i in axes(A,1)
            i == r && continue
            coeff = A[i,j]
            iszero(coeff) && continue
            for h in j:size(A,2)
                A[i,h] = mod(A[i,h]-coeff*A[r,h], P)
            end
        end
        push!(pivots,j)
    end
    A[1:length(pivots),:],pivots
end

function orthogonal(A,pivots)
    free=setdiff(axes(A,2),pivots)
    C=zeros(Int,length(free),size(A,2))
    for (i,j) in pairs(free)
        C[i,j]=1
        for (k,h) in pairs(pivots)
            C[i,h]=mod(-A[k,j],P)
        end
    end
    C
end

@inline function colcode(C,j,scales,::Val{K}) where K
    firstphase=1
    for i in 1:K
        value=mod(scales[i]*C[i,j],P)
        if value != 0
            firstphase=PHASE[value+1]
            break
        end
    end
    code=UInt64(0)
    for i in 1:K
        code=(code<<16)|UInt64(mod(firstphase*scales[i]*C[i,j],P))
    end
    code
end

# A pivot frame can use one representative from each nonzero column-unit class.
# Enumerating ordered pivot frames and their relative phases removes GL(K) as
# well as arbitrary coordinate permutations and independent unit scalings.
function canonical(C::Matrix{Int}, dimension::Val{D}, rank::Val{K}) where {D,K}
    raw=[colcode(C,j,ntuple(_->1,K),rank) for j in 1:D]
    mult=Dict{UInt64,Int}()
    distinct=Int[]
    for (j,k) in pairs(raw)
        if !iszero(k) && !haskey(mult,k)
            push!(distinct,j)
        end
        mult[k]=get(mult,k,0)+1
    end
    ordering=Vector{UInt64}(undef,D)
    best=ntuple(_->typemax(UInt64),D)
    bestframes=0
    for frame in Iterators.product(ntuple(_->distinct,K)...)
        columns=collect(frame)
        allunique(columns) || continue
        # Transform the whole configuration into this pivot frame.
        T,piv=rref(hcat(C[:,columns], C))
        piv==1:K || continue
        for exps in Iterators.product(ntuple(_->UNITS,K-1)...)
            scales=(1,exps...)
            for j in 1:D
                ordering[j]=colcode(T,j+K,scales,rank)
            end
            sort!(ordering)
            key=ntuple(i->ordering[i],D)
            if key < best
                best=key
                bestframes=1
            elseif key == best
                bestframes+=1
            end
        end
    end
    bestframes>0 || error("no pivot frame")
    stabilizer=bestframes*3^get(mult,UInt64(0),0)*prod(factorial,values(mult))
    order=factorial(D)*3^(D-1)
    rem(order,stabilizer)==0 || error("invalid stabilizer")
    best,div(order,stabilizer)
end

# Faster one-dimensional chart. The row consists of nonzero scalar column
# classes and possibly zero columns (in a rank-one original row span).
function canonical(C::Matrix{Int},::Val{D},::Val{1}) where D
    raw=ntuple(j->mod(PHASE[C[1,j]+1]*C[1,j],P),D)
    counts=Dict{Int,Int}()
    for a in raw
        counts[a]=get(counts,a,0)+1
    end
    best=ntuple(_->typemax(UInt64),D)
    nbest=0
    values_out=Vector{UInt64}(undef,D)
    for pivot in keys(counts)
        iszero(pivot) && continue
        inv=INV[pivot+1]
        for j in 1:D
            value=mod(raw[j]*inv,P)
            values_out[j]=UInt64(mod(PHASE[value+1]*value,P))
        end
        sort!(values_out)
        key=ntuple(i->values_out[i],D)
        if key<best
            best=key
            nbest=1
        elseif key==best
            nbest+=1
        end
    end
    stabilizer=nbest*3^get(counts,0,0)*prod(factorial,values(counts))
    order=factorial(D)*3^(D-1)
    rem(order,stabilizer)==0 || error("invalid line stabilizer")
    best,div(order,stabilizer)
end

struct Flat
    basis::Vector{Int}
    orbit::Int
end
basis_matrix(basis,rows,d) = isempty(basis) ? zeros(Int,0,d) : reduce(vcat,permutedims(rows[i]) for i in basis)

# A pivot-coordinate unit vector lies in W iff its reduced basis row is a singleton.
admissible(A)=all(i->count(!iszero,view(A,i,:))>1,axes(A,1))

function extend_layer(parents,rows,::Val{D},r) where D
    representatives=Dict{NTuple{D,UInt64},Flat}()
    rank=Val(min(r,D-r))
    for record in parents
        A,piv=rref(basis_matrix(record.basis,rows,D))
        children=Set{NTuple{D,UInt16}}()
        for (j,v) in pairs(rows)
            # Two extensions of one parent coincide iff their residues are proportional.
            residual=ntuple(h->mod(v[h]-sum((v[piv[k]]*A[k,h] for k in eachindex(piv));init=0),P),D)
            q=findfirst(!iszero,residual)
            isnothing(q) && continue
            scale=INV[residual[q]+1]
            residue=ntuple(h->UInt16(mod(residual[h]*scale,P)),D)
            residue in children && continue
            push!(children,residue)
            B,pb=rref(vcat(A,permutedims(v)))
            admissible(B) || continue
            C=r<=D-r ? B : orthogonal(B,pb)
            key,orbit=canonical(C,Val(D),rank)
            if !haskey(representatives,key)
                representatives[key]=Flat(vcat(record.basis,j),orbit)
            end
        end
    end
    [representatives[k] for k in sort!(collect(keys(representatives)))]
end

function catalogue(m; maxrank=m,progress=true)
    d=m+1
    2<=d<=6 || throw(ArgumentError("rank-preservation certificate requires 2 <= d <= 6"))
    0<=maxrank<=m || throw(ArgumentError("maxrank must lie between zero and m"))
    @assert all(q -> rem(P,q)!=0,2:isqrt(P)) && mod(OMEGA^2+OMEGA+1,P)==0 && d^d<P
    codes=row_codes(d)
    rows=decode.(codes)
    layers=[Flat[Flat(Int[],1)]]
    for r in 1:maxrank
        elapsed=@elapsed next=extend_layer(layers[end],rows,Val(d),r)
        push!(layers,next)
        if progress
            println(stderr,"m=$m rank=$r representatives=",length(next),
                    " labelled=",sum(f->f.orbit,next)," seconds=",round(elapsed;digits=3))
            flush(stderr)
        end
    end
    codes,layers
end

function save(path,codes,layers,m)
    mkpath(dirname(abspath(path)))
    temp,io=mktemp(dirname(abspath(path)))
    try
        println(io,"rank\taffine_dimension\torbit_size\tbasis_rows")
        for (level,records) in enumerate(layers), record in records
            println(io,join((level-1,m+1-level,record.orbit,
                             join((codes[i] for i in record.basis),',')),'\t'))
        end
        close(io)
        mv(temp,path;force=true)
    finally
        isopen(io) && close(io)
        isfile(temp) && rm(temp)
    end
end

if abspath(PROGRAM_FILE)==@__FILE__
    length(ARGS) in (2,3) || error("usage: quadripotent_catalogue.jl M OUTPUT.tsv [maximum rank]")
    m=parse(Int,ARGS[1])
    codes,layers=catalogue(m;maxrank=length(ARGS)==3 ? parse(Int,ARGS[3]) : m)
    save(ARGS[2],codes,layers,m)
end

end
