# Obtain an irredundant intersection representation above size five. Testing
# one five-row anchor suffices to find every strict supermask of a fixed mask.
module FiveTripotentMeetGenerators
include("five_tripotent_anchors.jl")
const A=FiveTripotentAnchors
const L=A.L
const F=A.F
const Mask=A.Mask

function run(dir)
    masks=F.read_masks(joinpath(dir,"five_tripotent_masks.tsv"))
    bits,cols=F.family_geometry()
    ids,reps,stabs=L.anchors(bits,L.inverse_actions(bits),5)
    above=A.containing_masks(masks,bits,ids,reps,stabs,1)
    essential=Mask[]
    for H in keys(masks)
        count_ones(H)<5 && continue
        anchor=zero(Mask);tail=H
        for i in 1:5
            row=tail&(-tail);tail-=row;anchor|=row
        end
        word=ids[L.colex(anchor)]
        id=Int(word>>L.PERM_BITS);g=Int(word&L.PERM_LOW)+1
        image=F.transform(H,g,bits)
        meet=L.ALL
        for K in above[id]
            (K!=image && K&image==image) || continue
            meet&=K
            meet==image && break
        end
        meet!=image && push!(essential,H)
    end
    sort!(essential;by=x->(count_ones(x),x))
    path=joinpath(dir,"five_tripotent_meet_generators.tsv");tmp,io=mktemp(dir)
    try
        println(io,"directions\tinput_orbit_size\tall_inputs_nonzero\tmask_hex")
        for H in essential
            full=all(col->!iszero(col&H),cols)
            println(io,join((count_ones(H),masks[H],Int(full),string(H;base=16)),'\t'))
        end
        close(io);mv(tmp,path;force=true)
    finally
        isopen(io) && close(io);ispath(tmp) && rm(tmp)
    end
    println(length(essential)," essential mask orbits, ",sum(H->masks[H],essential)," labelled")
end
end

if abspath(PROGRAM_FILE)==@__FILE__
    length(ARGS)==1 || error("usage: five_tripotent_meet_generators.jl RESULTS_DIRECTORY")
    FiveTripotentMeetGenerators.run(abspath(ARGS[1]))
end
