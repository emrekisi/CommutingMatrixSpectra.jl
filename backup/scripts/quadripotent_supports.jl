# All feasible supports and all closure orbits, including systems of dependent rows.
# julia --startup-file=no scripts/quadripotent_supports.jl 4 results/quadripotent_4.tsv results/quadripotent_4_closures.tsv
module QuadripotentSupports
include("quadripotent_verify.jl")
const Q=QuadripotentCheck.Q
const normalize_digits=QuadripotentCheck.normalize_digits
const Mask=UInt128

function permutations(codes)
    gen=QuadripotentCheck.generators(codes)
    identity=collect(eachindex(codes))
    found=Set([Tuple(identity)])
    group=[identity]
    pos=1
    while pos<=length(group)
        p=group[pos]
        pos+=1
        for g in gen
            img=g[p]
            k=Tuple(img)
            if !(k in found)
                push!(found,k)
                push!(group,img)
            end
        end
    end
    bits=hcat(([one(Mask)<<(k-1) for k in p] for p in group)...)
    invs=[findfirst(==(invperm(p)),group)::Int for p in group]
    bits,invs
end

@inline function act(mask::Mask,p::Int,bits)
    out=zero(Mask)
    while mask!=0
        j=trailing_zeros(mask)+1
        @inbounds out |= bits[j,p]
        mask &= mask-1
    end
    out
end

function canon(mask,bits)
    best=mask
    for p in axes(bits,2)
        best=min(best,act(mask,p,bits))
    end
    best
end

function small_subsets(f,mask::Mask,t::Int)
    tail=mask
    while tail!=0
        a=tail & (-tail)
        tail-=a
        f(a,1)
        t==1 && continue
        t2=tail
        while t2!=0
            b=t2 & (-t2)
            t2-=b
            ab=a|b
            f(ab,2)
            t==2 && continue
            t3=t2
            while t3!=0
                c=t3&(-t3)
                t3-=c
                abc=ab|c
                f(abc,3)
                t==3 && continue
                t4=t3
                while t4!=0
                    d=t4&(-t4)
                    t4-=d
                    f(abc|d,4)
                end
            end
        end
    end
end

# H(c) on a generic point of W-perp consists of projections of the augmented
# row directions in W. Try each choice of the target coordinate then quotient
# by the original input group, independently of the larger augmented group.
function input_masks(m,catalogue,bits,inputcodes)
    d=m+1
    aug=Q.row_codes(d)
    rows=Q.decode.(aug)
    idx=Dict(code=>i for (i,code) in pairs(aug))
    inp=Dict(code=>one(Mask)<<(j-1) for (j,code) in pairs(inputcodes))
    projection=zeros(Mask,d,length(aug))
    for (j,code) in pairs(aug)
        digits=[Int(c-'0') for c in code]
        for k in 1:d
            v=copy(digits)
            v[k],v[d]=v[d],v[k]
            projection[k,j]=get(inp,normalize_digits(v[1:m]),zero(Mask))
        end
    end
    result=Set{Mask}()
    for (i,line) in enumerate(eachline(catalogue))
        i==1 && continue
        parts=split(line,'\t')
        basis=isempty(parts[4]) ? Int[] : [idx[c] for c in split(parts[4],',')]
        A,piv=Q.rref(Q.basis_matrix(basis,rows,d))
        images=zeros(Mask,d)
        countrows=0
        for (j,v) in pairs(rows)
            all(h->iszero(mod(v[h]-sum((v[piv[k]]*A[k,h] for k in eachindex(piv));init=0),Q.P)),1:d) || continue
            countrows+=1
            for k in 1:d
                images[k] |= projection[k,j]
            end
        end
        all(x->count_ones(x)==countrows,images) || error("projection collapses valid rows")
        for image in unique(images)
            push!(result,canon(image,bits))
        end
    end
    result
end

mutable struct Anchor
    rep::Mask
    stabilizer::Vector{Int}
    meet::Mask
    witnessed::Bool
    containing::Set{Mask}
end

function all_anchors(n,t,bits,invindex)
    info=Dict{Mask,Tuple{Int32,Int16}}()
    anchors=Anchor[]
    small_subsets((one(Mask)<<n)-1,t) do rep,k
        haskey(info,rep) && return
        id=length(anchors)+1
        stab=Int[]
        for p in axes(bits,2)
            other=act(rep,p,bits)
            info[other]=(Int32(id),Int16(invindex[p]))
            other==rep && push!(stab,p)
        end
        push!(anchors,Anchor(rep,stab,typemax(Mask),false,Set{Mask}()))
    end
    anchors,info
end

function fill_anchors!(anchors,info,masks,t,bits)
    # A single transport sends the anchor in a selected mask to its reference
    # occurrence. The stabilizer then gives all masks above that occurrence.
    for mask in masks
        small_subsets(mask,t) do sub,k
            id,p=info[sub]
            a=anchors[id]
            image=act(mask,Int(p),bits)
            if k==t
                push!(a.containing,image)
            else
                a.meet &= image
                a.witnessed=true
            end
        end
    end
    for a in anchors
        if count_ones(a.rep)==t
            isempty(a.containing) && continue
            for mask in collect(a.containing), p in a.stabilizer
                push!(a.containing,act(mask,p,bits))
            end
            a.meet=reduce(&,a.containing)
            a.witnessed=true
        elseif a.witnessed
            # Intersecting all stabilizer images of the partial meet is the
            # meet of all stabilizer images of all witnessed masks.
            a.meet=reduce(&,(act(a.meet,p,bits) for p in a.stabilizer))
        end
        a.witnessed && (a.meet&a.rep)!=a.rep && error("anchor lost in its closure")
    end
end

function intersections(masks)
    lat=Set{Mask}()
    for mask in masks
        for prev in collect(lat)
            push!(lat,prev&mask)
        end
        push!(lat,mask)
    end
    lat
end

# Indicator of a union of powersets, grouped by equal intersections.
function union_distribution(masks,t,maxsize)
    maximal=Mask[]
    for mask in sort!(collect(masks);by=count_ones,rev=true)
        any(larger->(mask&larger)==mask,maximal) || push!(maximal,mask)
    end
    weights=Dict{Mask,Int128}()
    for mask in maximal
        increment=Dict(mask=>Int128(1))
        for (cut,w) in weights
            meet=mask&cut
            increment[meet]=get(increment,meet,Int128(0))-w
        end
        for (cut,w) in increment
            weights[cut]=get(weights,cut,Int128(0))+w
            iszero(weights[cut]) && delete!(weights,cut)
        end
    end
    counts=zeros(Int128,maxsize)
    for (cut,w) in weights
        n=count_ones(cut)
        for j in t:n
            counts[j]+=w*binomial(n-t,j-t)
        end
    end
    counts[t]==1 && all(>=(0),counts) || error("union count failed")
    counts
end

function census(m,path)
    m in 2:4 || throw(ArgumentError("anchor index implemented through four inputs"))
    patterns=Q.row_codes(m)
    n=length(patterns)
    bits,invs=permutations(patterns)
    group=size(bits,2)
    println(stderr,"m=$m input action size=$group")
    masks=input_masks(m,path,bits,patterns)
    maxsize=maximum(count_ones,masks)
    println(stderr,"generic-mask orbits=",length(masks)," maximum size=",maxsize)
    anchors,info=all_anchors(n,m,bits,invs)
    println(stderr,"anchors=",length(anchors)," labelled anchor occurrences=",length(info))
    fill_anchors!(anchors,info,masks,m,bits)
    empty!(info)
    t=m
    feasible=zeros(Int128,maxsize)
    labelled_closed=zeros(Int128,maxsize)
    generated=Set{Mask}()
    closed=Set{Mask}()
    for a in anchors
        a.witnessed || continue
        k=count_ones(a.rep)
        copies=div(group,length(a.stabilizer))
        push!(generated,canon(a.meet,bits))
        if k<t
            feasible[k]+=copies
            if a.rep==a.meet
                labelled_closed[k]+=copies
                push!(closed,canon(a.rep,bits))
            end
            continue
        end
        feasible .+= copies .* union_distribution(a.containing,t,maxsize)
        for C in intersections(a.containing)
            j=count_ones(C)
            labelled_closed[j]+=copies
            push!(closed,canon(C,bits))
        end
    end
    for j in t:maxsize
        divisor=binomial(j,t)
        rem(feasible[j],divisor)==0 && rem(labelled_closed[j],divisor)==0 || error("anchor incidence count")
        feasible[j]=div(feasible[j],divisor)
        labelled_closed[j]=div(labelled_closed[j],divisor)
    end
    issubset(generated,closed) || error("a generated closure is missing")
    columns=[sum((one(Mask)<<(j-1) for (j,s) in pairs(patterns) if s[i]!='0');init=zero(Mask)) for i in 1:m]
    orbits=Tuple{Mask,Int,Bool,Bool}[]
    weighted=zeros(Int,maxsize)
    for C in sort!(collect(closed);by=x->(count_ones(x),x))
        stabilizer=count(p->act(C,p,bits)==C,axes(bits,2))
        copies=div(group,stabilizer)
        push!(orbits,(C,copies,all(c->(c&C)!=0,columns),C in generated))
        weighted[count_ones(C)]+=copies
    end
    weighted==labelled_closed || error("closure orbit sizes disagree with anchor incidence count")
    counts=(sum(feasible),sum(labelled_closed),count(x->x[3],orbits),count(x->x[3]&&!x[4],orbits),maxsize)
    if m<4
        @assert counts==(m==2 ? (15,15,4,0,2) : (14779,3367,98,56,9))
    end
    println("m=$m feasible, closed, nonzero orbits, nonzero orbits beyond m, maximum = ",counts)
    (;orbits,patterns,feasible,labelled_closed,counts)
end

function write_orbits(path,result)
    # Each mask is a bitset in the lexicographic order of normalized input rows.
    mkpath(dirname(abspath(path)))
    tmp,io=mktemp(dirname(abspath(path)))
    try
        println(io,"size\torbit_size\tnonzero_inputs\tgenerated_by_at_most_m\tinput_mask_hex")
        for (C,copies,eligible,short) in result.orbits
            println(io,join((count_ones(C),copies,Int(eligible),Int(short),string(C;base=16)),'\t'))
        end
        close(io)
        mv(tmp,path;force=true)
    finally
        isopen(io) && close(io)
        isfile(tmp) && rm(tmp)
    end
end

if abspath(PROGRAM_FILE)==@__FILE__
    length(ARGS)==3 || error("usage: quadripotent_supports.jl M FULL_CATALOGUE.tsv CLOSURE_ORBITS.tsv")
    write_orbits(ARGS[3],census(parse(Int,ARGS[1]),ARGS[2]))
end
end
