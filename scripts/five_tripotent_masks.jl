# Five-tripotent admissibility masks from the complete affine/point catalogues.
# Normalized rows are ordered as lhs_vectors(Five tripotents).
module FiveTripotentMasks

include("closed_supports.jl")
const P = ClosedSupports
const A = P.AffineCatalogue
const Mask = UInt128

@inline function transform(s::Mask,g,bits)
    v=zero(Mask)
    while !iszero(s)
        i=trailing_zeros(s)+1
        @inbounds v |= bits[i,g]
        s &= s-1
    end
    v
end

function orbit(s,bits)
    unique!([transform(s,g,bits) for g in axes(bits,2)])
end

function canonical(s,bits)
    best=s
    count=0
    for g in axes(bits,2)
        t=transform(s,g,bits)
        best=min(t,best)
        count+= t==s
    end
    best,div(size(bits,2),count)
end

function input_masks(dir,m=5; affine_path=joinpath(dir,"affine_catalogue_tripotent_$m.tsv"))
    p=P.Problem("tripotent",m)
    T=Tuple.(Vector{Int}.(p.rows))
    idx=Dict(r=>i for (i,r) in pairs(T))
    input=P.CMS.problem(fill(p.target,m),p.target)
    actions=unique(P.TL.symmetry_group(input,p.rows))
    bits=hcat(([Mask(1)<<(k-1) for k in g] for g in actions)...)
    size(bits)==((3^m-1)÷2,2^(m-1)*factorial(m)) || error("unexpected signed input group")
    g=A.Geometry("tripotent",Val(m+1))
    rows=g.rows
    lookup=Dict(code=>i for (i,code) in pairs(g.raw_codes))
    # Start in augmented dimensions. Choose each possible right-hand-side
    # coordinate. Row unit factors and the sign of the target are immaterial.
    projection=zeros(Mask,m+1,length(rows))
    for (j,v) in pairs(rows), d in 1:m+1
        rest=[(x==A.P-1 ? -1 : x) for (k,x) in pairs(v) if k!=d]
        pos=findfirst(!iszero,rest)
        isnothing(pos) && continue
        direction=Tuple(sign(rest[pos]).*rest)
        projection[d,j]=Mask(1)<<(idx[direction]-1)
    end
    observed=Set{Mask}()
    for (li,line) in enumerate(eachline(affine_path))
        li==1 && continue
        fields=split(line,'\t')
        W=eltype(rows)[]
        if fields[end]!="-"
            for code in parse.(Int,split(fields[end],','))
                v=A.residual(W,rows[lookup[code]])
                isnothing(v) && error("dependent chart rows")
                tmp=A.extend(W,v)
                tmp===nothing && error("coordinate-axis obstruction in a stored chart")
                W=tmp
            end
        end
        hits=zeros(Mask,m+1)
        for (j,v) in pairs(rows)
            A.residual(W,v)===nothing || continue
            for d in 1:m+1
                hits[d]|=projection[d,j]
            end
        end
        union!(observed,hits)
    end
    pointpath=joinpath(dir,"tripotent_isolated_m$m.tsv")
    for (li,line) in enumerate(eachline(pointpath))
        li==1 && continue
        w=parse.(Int,split(line,'\t'))
        for d in 1:m+1
            d>1 && w[d]==w[d-1] && continue
            amp=Tuple(w[k] for k in 1:m+1 if k!=d)
            mask=zero(Mask)
            for (j,r) in pairs(T)
                u=sum(amp[k]*r[k] for k in 1:m)
                if u==0 || abs(u)==w[d]
                    mask |= Mask(1)<<(j-1)
                end
            end
            push!(observed,mask)
        end
    end
    orbits=Dict{Mask,Int}()
    for s in observed
        c,n=canonical(s,bits)
        orbits[c]=n
    end
    allcols=[foldl(|,(Mask(1)<<(i-1) for (i,r) in pairs(T) if r[k]!=0);init=zero(Mask)) for k=1:m]
    orbits,bits,allcols
end

function write_masks(dir,orbits,allcols)
    open(joinpath(dir,"five_tripotent_masks.tsv"),"w") do io
        println(io,"directions\tinput_orbit_size\tall_inputs_nonzero\tmask_hex")
        for (c,n) in sort!(collect(orbits);by=x->(count_ones(first(x)),first(x)))
            valid=all(a->!iszero(a&c),allcols)
            println(io,join((count_ones(c),n,Int(valid),string(c;base=16)),'\t'))
        end
    end
    for j in 0:70
        n=sum((v for (s,v) in orbits if count_ones(s)==j);init=0)
        n==0 && continue
        println("directions=$j masks=$n orbits=",count(s->count_ones(s)==j,keys(orbits)))
    end
end

function read_masks(path)
    observed=Dict{Mask,Int}()
    for (li,line) in enumerate(eachline(path))
        li==1 && continue
        k,n,eligible,encoded=split(line,'\t')
        s=parse(Mask,encoded;base=16)
        count_ones(s)==parse(Int,k) || error("invalid serialized support")
        observed[s]=parse(Int,n)
    end
    observed
end

function family_geometry()
    p=P.Problem("tripotent",5)
    input=P.CMS.problem(fill(p.target,5),p.target)
    actions=unique(P.TL.symmetry_group(input,p.rows))
    length(actions)==1920 || error("unexpected input group")
    bits=hcat(([Mask(1)<<(k-1) for k in g] for g in actions)...)
    cols=[sum((Mask(1)<<(j-1) for (j,row) in pairs(p.rows) if !iszero(row[k]));init=zero(Mask)) for k in 1:5]
    bits,cols
end

# Intersect seed masks above the threshold, expanding each new orbit once.
# Intersections can only decrease a mask's size, so this computes every closed
# set at and above that level without requiring any lower-level closure.
function upper_levels(dir,t)
    1<=t<=70 || error("the threshold should be between 1 and 70")
    table=read_masks(joinpath(dir,"five_tripotent_masks.tsv"))
    bits,cols=family_geometry()
    ids=Dict{Mask,Int32}()
    reps=Mask[]
    counts=Int[]
    function register(s)
        haskey(ids,s) && return
        images=orbit(s,bits)
        id=Int32(length(reps)+1)
        push!(reps,minimum(images))
        push!(counts,length(images))
        for a in images
            ids[a]=id
        end
    end
    for s in keys(table)
        count_ones(s)>=t && register(s)
    end
    seeds=collect(keys(ids))
    cur=1
    while cur<=length(reps)
        c=reps[cur]
        for s in seeds
            i=s&c
            count_ones(i)>=t && register(i)
        end
        cur+=1
    end
    println(stderr,"threshold=",t," seed masks=",length(seeds)," closed masks=",length(ids)," closure orbits=",length(reps))
    maxsize=maximum(count_ones,reps)
    gen=zeros(Int128,maxsize,length(reps))
    nf=zeros(Int128,maxsize)
    nh=zeros(Int,maxsize)
    no=zeros(Int,maxsize)
    for id in sortperm(reps;by=count_ones)
        c=reps[id];k=count_ones(c)
        for j in t:k
            gen[j,id]=binomial(Int128(k),j)
        end
        for (s,other) in ids
            other==id && continue
            s&c==s || continue
            for j in t:count_ones(s)
                gen[j,id]-=gen[j,other]
            end
        end
        for j in t:k
            gen[j,id]>=0 || error("negative population")
            nf[j]+=counts[id]*gen[j,id]
        end
        nh[k]+=counts[id]
        no[k]+=all(x->!iszero(x&c),cols)
    end
    out=joinpath(dir,"five_tripotent_upper_levels.tsv")
    tmp,io=mktemp(dir)
    try
        println(io,"support_size\tfeasible_labelled_supports\tlabelled_closures\tfull_column_closure_orbits")
        for j in t:maxsize
            println(io,join((j,nf[j],nh[j],no[j]),'\t'))
        end
        close(io)
        mv(tmp,out;force=true)
    finally
        isopen(io) && close(io)
        ispath(tmp) && rm(tmp)
    end
    println("threshold=$t; feasible=",sum(nf),"; labelled closed=",sum(nh),"; eligible classes=",sum(no))
end


function main(args)
    if length(args)==2 && args[1]=="verify"
        dir=abspath(args[2])
        for m in (2,3,4)
            mktempdir() do tmp
                aff=joinpath(tmp,"affine.tsv")
                open(aff,"w") do io
                    println(io,"spectrum\tinputs\trank\taffine_dimension\tlabelled_orbit_size\taugmented_row_codes")
                    A.enumerate!(A.Geometry("tripotent",Val(m+1)),m-1,io,devnull)
                end
                reps,bits,_=input_masks(dir,m;affine_path=aff)
                expanded=Set{Mask}()
                for s in keys(reps)
                    union!(expanded,orbit(s,bits))
                end
                p=P.Problem("tripotent",m)
                orig=P.CMS.problem(fill(p.target,m),p.target)
                raw=P.CMS.BasisCounts.coefficient_masks(P.CMS.BasisCounts.finite_problem(orig))
                expanded==Set{Mask}(raw) || error("independent row-basis masks disagree at m=$m")
                println("T$m exact mask-set comparison: ",length(expanded)," masks")
            end
        end
        return
    end
    if length(args)==3 && args[1]=="tail"
        upper_levels(abspath(args[3]),parse(Int,args[2])); return
    end
    length(args)==1 || throw(ArgumentError("usage: five_tripotent_masks.jl RESULTS_DIRECTORY | verify RESULTS_DIRECTORY | tail THRESHOLD RESULTS_DIRECTORY"))
    dir=abspath(args[1])
    orbs,bits,cols=input_masks(dir)
    write_masks(dir,orbs,cols)
    labelled=sum(values(orbs))-1
    nonzero_orbits=count(c->all(col->!iszero(c&col),cols),keys(orbs))
    println("nonempty distinct H masks=$labelled, full-column H orbits=$nonzero_orbits; nonempty H orbits=",length(orbs)-1)
end

end
if abspath(PROGRAM_FILE)==@__FILE__
    FiveTripotentMasks.main(ARGS)
end
