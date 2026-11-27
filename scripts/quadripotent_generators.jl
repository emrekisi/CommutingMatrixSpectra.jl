# Complete generator counts N_j for each four-input closure orbit.
# julia scripts/quadripotent_generators.jl 4 results/quadripotent_4_closures.tsv results/quadripotent_4_generators.tsv
module QuadripotentGenerators
include("quadripotent_supports.jl")
const S=QuadripotentSupports

function run(m,inpath,outpath)
    pats=S.Q.row_codes(m)
    bits,inverses=S.permutations(pats)
    records = map(Iterators.drop(readlines(inpath),1)) do line
        n,orb,eligible,short,k=split(line,'\t')
        (size=parse(Int,n),orbit=parse(Int,orb),eligible=eligible=="1",short=short=="1",mask=parse(UInt128,k;base=16))
    end
    issorted(getfield.(records,:size)) || error("closure file must be ordered by size")
    owner=Dict{UInt128,Int32}()
    sizehint!(owner,sum(x->x.orbit,records))
    for (i,r) in pairs(records), p in axes(bits,2)
        key=S.act(r.mask,p,bits)
        old=get!(owner,key,Int32(i))
        old==i || error("repeated closure orbit")
    end
    length(owner)==sum(x->x.orbit,records) || error("incomplete orbit expansion")
    exact=Vector{Vector{Int}}()
    profile=Dict{Int,Int}()
    full=Int128(0)
    mkpath(dirname(abspath(outpath)))
    tmp,io=mktemp(dirname(abspath(outpath)))
    try
        println(io,"input_mask_hex\tminimum_generator\tN_1_through_N_size")
        for r in records
            counts=[binomial(r.size,j) for j in 1:r.size]
            freq=Dict{Int32,Int}()
            sub=(r.mask-one(UInt128))&r.mask
            while sub!=0
                o=get(owner,sub,Int32(0))
                o>0 && (freq[o]=get(freq,o,0)+1)
                sub=(sub-one(UInt128))&r.mask
            end
            for (id,ncopy) in freq
                for (j,n) in pairs(exact[id])
                    counts[j]-=ncopy*n
                end
            end
            all(>=(0),counts) && counts[end]==1 || error("invalid generator recurrence")
            g=findfirst(>(0),counts)::Int
            (g<=m)==r.short || error("independent anchor generator test disagrees")
            r.eligible && (profile[g]=get(profile,g,0)+1)
            full+=Int128(r.orbit)*sum(counts)
            push!(exact,counts)
            println(io,join((string(r.mask;base=16),g,join(counts,',')),'\t'))
        end
        close(io)
        full==Dict(2=>15,3=>14779,4=>7257071937)[m] || error("aggregate feasible count disagrees")
        mv(tmp,outpath;force=true)
    finally
        isopen(io) && close(io)
        isfile(tmp) && rm(tmp)
    end
    println("eligible orbits by g = ",sort!(collect(profile);by=first))
    println("weighted number of nonempty feasible supports = ",full)
end
if abspath(PROGRAM_FILE)==@__FILE__
    length(ARGS)==3 || error("usage: quadripotent_generators.jl M CLOSURES.tsv GENERATORS.tsv")
    run(parse(Int,ARGS[1]),ARGS[2],ARGS[3])
end
end
