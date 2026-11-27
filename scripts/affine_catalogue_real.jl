# Fast real version of the affine-flat orbit enumeration. Use the orthogonal
# projector on the homogeneous nullspace, represented exactly modulo p.
# Included within AffineCatalogue. The complex Eisenstein branch uses minor keys.

struct RealChart{D}
    h::NTuple{D,NTuple{D,Int}}
    witnesses::Vector{Int}
end

@inline function real_update(h::NTuple{D,NTuple{D,Int}},a::NTuple{D,Int}) where D
    # a is any nonzero scalar multiple of h*v, so subtract its rank-one projector.
    q=modp(sum(abs2,a));q==0 && error("singular real Gram reduction")
    t=invp(q)
    f=ntuple(i->modp(a[i]*t),Val(D))
    any(i->modp(h[i][i]-f[i]*a[i])==0,1:D) && return nothing
    ntuple(i->ntuple(j->modp(h[i][j]-f[i]*a[j]),Val(D)),Val(D))
end
@inline function project_row(h::NTuple{D,NTuple{D,Int}},v) where D
    a=ntuple(i->modp(sum(ntuple(j->h[i][j]*v[j],Val(D)))),Val(D))
    firstnz=findfirst(!iszero,a)
    isnothing(firstnz) && return nothing
    t=invp(a[firstnz])
    ntuple(i->modp(t*a[i]),Val(D))
end
@inline function projector_key(h::NTuple{D,NTuple{D,Int}}, perm, pairs) where D
    visited=0; neg=0; components=0
    # A forest of nonzero entries fixes all visible signs. Traverse the graph
    # in the given coordinate order so equivalent signed graphs choose the same forest.
    @inbounds for i in 1:D
        b=1<<(i-1); b&visited!=0 && continue
        components+=1;visited|=b;layer=b
        while !iszero(layer)
            k=trailing_zeros(layer)+1
            layer &= layer-1
            for j in 1:D
                bj=1<<(j-1); bj&visited!=0 && continue
                a=h[perm[k]][perm[j]]
                iszero(a) && continue
                visited|=bj;layer|=bj
                flip=!iszero(neg & (1<<(k-1))) ⊻ (2*a>P)
                flip && (neg|=bj)
            end
        end
    end
    # At most d(d+1)/2 <= 4d 16-bit residues are stored in d machine words.
    key=ntuple(Val(D)) do word
        bits=UInt64(0)
        @inbounds for k in 1:4
            a,b=pairs[4*(word-1)+k]
            a==0 && continue
            x=h[perm[a]][perm[b]]
            negated=((neg>>(a-1)) ⊻ (neg>>(b-1)))&1 != 0
            y=negated && x!=0 ? P-x : x
            bits |= UInt64(y) << (16*(4-k))
        end
        bits
    end
    key,components
end
function real_order(g::Geometry{D},h,marked=0) where D
    # A primary diagonal color and a secondary adjacent-edge color only prune
    # the permutation search; equality is always decided on the full projector.
    colors=ntuple(Val(D)) do i
        accum=UInt64(0)
        @inbounds for j in 1:D
            x=modp(h[i][j]^2)
            accum+=mix64(UInt64(x+1))*mix64(UInt64(h[j][j]+2))
        end
        (i!=marked,h[i][i],accum)
    end
    order=sortperm(collect(colors))
    blocks=ntuple(i->findfirst(j->colors[order[j]]==colors[order[i]],1:D)::Int,Val(D))
    order,block_orders!(g,blocks)
end
function real_key(g::Geometry{D},h,pairs,marked=0) where D
    order,permutations=real_order(g,h,marked)
    if length(permutations)==1
        key,components=projector_key(h,order,pairs)
        return key,(factorial(D-Int(marked!=0))<<(D-components))
    end
    best=ntuple(_->typemax(UInt64),Val(D)); ways=0;components=0
    for reorder in permutations
        perm=ntuple(i->order[reorder[i]],Val(D))
        key,c=projector_key(h,perm,pairs)
        if isless(key,best)
            best=key;ways=1;components=c
        elseif key==best
            ways+=1
        end
    end
    q=factorial(D-Int(marked!=0))<<(D-components)
    @assert q%ways==0
    best,q÷ways
end
function projector_role_sizes(g::Geometry{D},h,pairs) where D
    order,permutations=real_order(g,h)
    labels=collect(1:D)
    if length(permutations)>1
        reference=first(projector_key(h,order,pairs))
        for p in permutations
            perm=ntuple(i->order[p[i]],Val(D))
            first(projector_key(h,perm,pairs))==reference || continue
            for i in 1:D
                a=labels[order[i]];b=labels[perm[i]]
                a!=b && replace!(labels,b=>a)
            end
        end
    end
    labels
end
function projector_pairs(d)
    pairs=[(i,j) for i in 1:d for j in i:d]
    append!(pairs,fill((0,0),4*d-length(pairs)))
end
function real_enumerate!(g::Geometry{D},last_rank,io,summary) where D
    m=D-1
    0<=last_rank<=m || throw(ArgumentError("invalid last rank"))
    D^last_rank<P || throw(ArgumentError("rank outside the real Gram bound"))
    eye=ntuple(i->ntuple(j->Int(i==j),Val(D)),Val(D))
    pairs=projector_pairs(D)
    current=[RealChart(eye,Int[])]
    write_row(io,g.kind,m,0,1,Int[])
    println(summary,join((g.kind,m,0,m,1,1),'\t'))
    for r in 1:last_rank
        keys=Dict{NTuple{D,UInt64},Int}();next=RealChart{D}[]
        labelled=0
        for (id,parent) in enumerate(current)
            extensions=Set{NTuple{D,Int}}()
            for (j,v) in enumerate(g.rows)
                span=project_row(parent.h,v)
                (isnothing(span) || span in extensions) && continue
                push!(extensions,span)
                h=real_update(parent.h,span)
                isnothing(h) && continue
                key,n=real_key(g,h,pairs)
                if haskey(keys,key)
                    @assert keys[key]==n
                    continue
                end
                keys[key]=n;labelled+=n
                witnesses=vcat(parent.witnesses,j)
                r==last_rank || push!(next,RealChart(h,witnesses))
                write_row(io,g.kind,m,r,n,g.raw_codes[witnesses])
            end
            if id%5000==0
                println(stderr,"$(g.kind) m=$m rank=$r parents=$id/$(length(current)) representatives=$(length(keys))")
                flush(io)
            end
        end
        n=length(keys)
        println(summary,join((g.kind,m,r,m-r,n,labelled),'\t'))
        flush(io);flush(summary)
        println(stderr,"$(g.kind) m=$m rank=$r orbits=$n labelled=$labelled")
        current=next
    end
end

