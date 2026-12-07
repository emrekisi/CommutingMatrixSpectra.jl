# Independent union count for feasible five-tripotent supports using only the
# maximal admissibility masks. The small-level and upper-ideal runs check both
# ends of the cardinality distribution.
module FiveTripotentFeasible
include("five_tripotent_anchors.jl")
const A=FiveTripotentAnchors
const F=A.F
const L=A.L
const Mask=A.Mask

function maximal_masks(table,bits)
    maximal=Dict{Mask,Int}()
    labelled=Mask[]
    for H in sort!(collect(keys(table));by=x->(-count_ones(x),x))
        any(K->H&K==H,labelled) && continue
        maximal[H]=table[H]
        append!(labelled,F.orbit(H,bits))
    end
    length(labelled)==sum(values(maximal)) || error("maximal-mask orbit sizes differ")
    maximal
end

function run(dir)
    table=F.read_masks(joinpath(dir,"five_tripotent_masks.tsv"))
    bits,cols=F.family_geometry()
    tm=@elapsed maxima=maximal_masks(table,bits)
    println(stderr,"maximal masks: ",length(maxima)," orbits, ",sum(values(maxima))," labelled, ",round(tm;digits=2)," s")
    ti=@elapsed ids,reps,stabs=L.anchors(bits,L.inverse_actions(bits),5)
    tm=@elapsed above=A.containing_masks(maxima,bits,ids,reps,stabs,1)
    println(stderr,"index=",round(ti;digits=2)," s, above=",round(tm;digits=2)," s, incidences=",sum(length,above))
    choose=[5<=j<=k ? binomial(Int128(k-5),j-5) : Int128(0) for k in 1:70,j in 1:70]
    blocks=collect(Iterators.partition(eachindex(reps),32))
    counts=[zeros(Int128,70) for group in blocks]
    t=@elapsed Threads.@threads :greedy for i in eachindex(blocks)
        for id in blocks[i]
            isempty(above[id]) && continue
            n=div(size(bits,2),length(stabs[id]))
            counts[i] .+= n .* A.local_feasible(above[id],choose)
        end
    end
    println(stderr,"maximal-mask union count: ",round(t;digits=2)," s")
    f=sum(counts)
    for j in 5:70
        d=binomial(Int128(j),5)
        iszero(rem(f[j],d)) || error("five-anchor divisibility failed at size $j")
        f[j]÷=d
    end
    for row in Iterators.drop(eachline(joinpath(dir,"five_tripotent_small_levels.tsv")),1)
        fields=split(row,'\t');j=parse(Int,fields[1]); value=parse(Int128,fields[3]);
        (j<5 || f[j]==value) || error("size five differs from direct small support count")
        f[j]=value
    end
    for row in Iterators.drop(eachline(joinpath(dir,"five_tripotent_upper_levels.tsv")),1)
        fields=split(row,'\t');j=parse(Int,fields[1]);
        f[j]==parse(Int128,fields[2]) || error("independent union count differs at size $j")
    end
    out=joinpath(dir,"five_tripotent_feasible.tsv");tmp,io=mktemp(dir)
    try
        println(io,"support_size\tfeasible_labelled_supports")
        for j in 1:70
            println(io,j,'\t',f[j])
        end
        close(io);mv(tmp,out;force=true)
    finally
        isopen(io) && close(io);ispath(tmp) && rm(tmp)
    end
    println("feasible nonempty labelled supports=",sum(f),"; process peak RSS bytes=",Sys.maxrss(),"; Julia threads=",Threads.nthreads())
end
end

if abspath(PROGRAM_FILE)==@__FILE__
    length(ARGS)==1 || error("usage: five_tripotent_feasible.jl RESULTS_DIRECTORY")
    FiveTripotentFeasible.run(abspath(ARGS[1]))
end
