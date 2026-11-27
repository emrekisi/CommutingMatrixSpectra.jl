# Indexed five-row anchors. A sample is an exact calculation for selected
# representatives; aggregate totals are written only when every anchor is used.
module FiveTripotentAnchors
using Serialization, SHA
include("five_tripotent_levels.jl")
const L=FiveTripotentLevels
const F=L.F
const Mask=F.Mask
const choose=L.choose

function containing_masks(masks,bits,ids,reps,stabs,step)
    above=[Set{Mask}() for i in eachindex(reps)]
    for H in keys(masks)
        L.subsets(H,Val(5)) do s,idx
            @inbounds word=ids[idx]
            id=Int(word>>L.PERM_BITS)
            mod(id-1,step)==0 || return
            g=Int(word&L.PERM_LOW)+1
            push!(above[id],F.transform(H,g,bits))
        end
    end
    for id in 1:step:length(reps)
        isempty(above[id]) && continue
        if length(stabs[id])>1
            for mask in collect(above[id]), g in stabs[id]
                push!(above[id],F.transform(mask,g,bits))
            end
        end
        for H in above[id]
            reps[id]&H==reps[id] || error("transport failed")
        end
    end
    above
end

function local_lattice(masks)
    vals=Mask[]
    known=Set{Mask}()
    function add(c)
        if !(c in known)
            push!(known,c)
            push!(vals,c)
        end
    end
    # Small masks generate few distinct intersections. Processing them first
    # keeps the intermediate list short before the large masks are added.
    for s in sort!(collect(masks);by=count_ones)
        stop=length(vals)
        for i in 1:stop
            prior=vals[i]
            cut=prior&s
            (cut==prior || cut==s) || add(cut)
        end
        add(s)
    end
    vals
end

# Each maximal mask contributes its Boolean ideal. Combine the signed
# inclusion--exclusion coefficients on identical intersections immediately.
function local_feasible(masks,ch)
    maxima=Mask[]
    for s in sort!(collect(masks);by=count_ones,rev=true)
        any(x->s&x==s,maxima) || push!(maxima,s)
    end
    weights=Dict{Mask,Int128}()
    for H in maxima
        update=Dict{Mask,Int128}(H=>1)
        for (s,v) in weights
            cut=H&s
            update[cut]=Base.Checked.checked_sub(get(update,cut,Int128(0)),v)
        end
        for (s,v) in update
            x=Base.Checked.checked_add(get(weights,s,Int128(0)),v)
            if iszero(x)
                delete!(weights,s)
            else
                weights[s]=x
            end
        end
    end
    f=zeros(Int128,70)
    for (s,v) in weights
        n=count_ones(s)
        for j in 5:n
            x=Base.Checked.checked_mul(v,ch[n,j])
            f[j]=Base.Checked.checked_add(f[j],x)
        end
    end
    all(>=(0),f) && f[5]==1 || error("local feasible count failed")
    f
end

# The unique representative has the smallest anchor orbit appearing anywhere
# in C, then the smallest numerical mask among all placements above this anchor.
@inline function chosen_anchor(C,subset,id,ids,stab,bits)
    @inbounds entry=ids[L.colex(subset)]
    idx=Int(entry>>L.PERM_BITS)
    idx<id && return false
    idx==id || return true
    transport=Int(entry&L.PERM_LOW)+1
    image=F.transform(C,transport,bits)
    for p in stab
        F.transform(image,p,bits)<C && return false
    end
    true
end

function all_placements(C,tail,fixed,need,id,ids,stab,bits)
    need==0 && return chosen_anchor(C,fixed,id,ids,stab,bits)
    while tail!=0
        bit=tail&(-tail);tail-=bit
        all_placements(C,tail,fixed|bit,need-1,id,ids,stab,bits) || return false
    end
    true
end

# First select the five rows with smallest Hamming weights, allowing ties.
# This selection is equivariant. Among tied subsets choose the least anchor
# orbit, then the least numerical image of C over that fixed anchor.
function admissible_canonical(C,anchor,id,ids,stab,bits,weightmasks)
    fixed=zero(Mask)
    need=5
    for w in weightmasks
        candidates=C&w
        n=count_ones(candidates)
        take=min(need,n)
        count_ones(anchor&w)==take || return false
        if n>need
            return all_placements(C,candidates,fixed,need,id,ids,stab,bits)
        end
        fixed |= candidates
        need-=n
        need==0 && return chosen_anchor(C,fixed,id,ids,stab,bits)
    end
    error("insufficient rows in a five-anchor closure")
end

function aggregate(dir,step,orbits)
    reduced=joinpath(dir,"five_tripotent_meet_generators.tsv")
    maskpath=isfile(reduced) ? reduced : joinpath(dir,"five_tripotent_masks.tsv")
    masks=F.read_masks(maskpath)
    bits,cols=F.family_geometry();inv=L.inverse_actions(bits)
    weightmasks=zeros(Mask,5)
    for row in 1:121
        bit=Mask(1)<<(row-1)
        weightmasks[count(group->!iszero(group&bit),cols)]|=bit
    end
    t=@elapsed ids,reps,stabs=L.anchors(bits,inv,5)
    println(stderr,"anchor index: ",length(reps)," orbits, ",round(t;digits=1)," s")
    t=@elapsed above=containing_masks(masks,bits,ids,reps,stabs,step)
    println(stderr,"anchor incidence: ",sum(length,above)," masks at selected anchors, ",round(t;digits=1)," s")
    ch=[j<=k && j>=5 ? binomial(Int128(k-5),j-5) : Int128(0) for k in 1:70,j in 1:70]
    started=time()
    function one_block(selected)
        local f,h,o,checked,eligible,local_closed,maxlat,n
        f=zeros(Int128,70);h=zeros(Int128,70);o=zeros(Int,70)
        checked=0;eligible=0;local_closed=0;maxlat=0
        for id in selected
            isempty(above[id]) && continue
            n=div(size(bits,2),length(stabs[id]))
            f .+= n .* local_feasible(above[id],ch)
            lat=local_lattice(above[id])
            local_closed+=length(lat)
            maxlat=max(maxlat,length(lat))
            for c in lat
                j=count_ones(c)
                h[j]+=n
                if orbits && all(d->!iszero(d&c),cols) && admissible_canonical(c,reps[id],id,ids,stabs[id],bits,weightmasks)
                    o[j]+=1
                end
            end
            eligible+=n
            checked+=1
        end
        (;f,h,o,checked,eligible,local_closed,maxlat)
    end
    batches=collect(Iterators.partition(collect(1:step:length(reps)),32))
    parts=Vector{Any}(undef,length(batches))
    work=get(ENV,"TRIPOTENT_CHECKPOINT","")
    if !isempty(work)
        fingerprint=join(vcat(string.([VERSION,step,orbits]),[bytes2hex(open(sha256,path)) for path in
                  (@__FILE__,joinpath(@__DIR__,"five_tripotent_masks.jl"),joinpath(@__DIR__,"five_tripotent_levels.jl"),maskpath)]),"-")
        work=joinpath(abspath(work),bytes2hex(sha256(fingerprint)))
        mkpath(work)
    end
    done=Threads.Atomic{Int}(0)
    # Balance early and late representatives. A block is an independent,
    # restartable unit, and no two threads write to the same checkpoint.
    order=sortperm(batches;by=b->sum(i->length(above[i])^2,b),rev=true)
    Threads.@threads :greedy for j in order
        local path,temp,stream,n
        path=isempty(work) ? "" : joinpath(work,"block-$j.bin")
        if !isempty(path) && isfile(path)
            parts[j]=deserialize(path)
        else
            parts[j]=one_block(batches[j])
            if !isempty(path)
                temp,stream=mktemp(work)
                try
                    serialize(stream,parts[j]);close(stream)
                    mv(temp,path;force=true)
                finally
                    isopen(stream) && close(stream); ispath(temp) && rm(temp)
                end
            end
        end
        n=Threads.atomic_add!(done,1)+1
        (n<=4 || n%100==0) && println(stderr,"anchor blocks finished=",n,"/",length(batches)," solve seconds=",round(time()-started;digits=1))
    end
    f=sum(x.f for x in parts); h=sum(x.h for x in parts); o=sum(x.o for x in parts)
    checked=sum(x.checked for x in parts);eligible=sum(x.eligible for x in parts)
    local_closed=sum(x.local_closed for x in parts);maxlat=maximum(x.maxlat for x in parts)
    println(stderr,"scope every ",step,"th anchor orbit; nonempty anchors=",checked,", labelled anchors=",eligible,", local closure incidences=",local_closed,", maximum local lattice=",maxlat,", solve seconds=",round(time()-started;digits=2))
    step==1 || return
    path=joinpath(dir,"five_tripotent_anchor_levels.tsv")
    tmp,io=mktemp(dir)
    try
        println(io,"support_size\tfeasible_labelled_supports\tlabelled_closures\tfull_column_closure_orbits")
        for j in 5:70
            den=binomial(Int128(j),5)
            (f[j]%den==0 && h[j]%den==0) || error("anchor divisibility failed at size $j")
            println(io,join((j,f[j]÷den,h[j]÷den,orbits ? string(o[j]) : ""),'\t'))
        end
        close(io);mv(tmp,path;force=true)
    finally
        isopen(io) && close(io);ispath(tmp) && rm(tmp)
    end
    println(stderr,"process peak RSS bytes=",Sys.maxrss()," threads=",Threads.nthreads())
end
end
if abspath(PROGRAM_FILE)==@__FILE__
    length(ARGS)==3 || error("usage: five_tripotent_anchors.jl RESULTS_DIRECTORY STEP with-orbits|labelled")
    ARGS[3] in ("with-orbits","labelled") || error("unknown counting option")
    step=parse(Int,ARGS[2]);step>0 || error("positive step required")
    FiveTripotentAnchors.aggregate(abspath(ARGS[1]),step,ARGS[3]=="with-orbits")
end
