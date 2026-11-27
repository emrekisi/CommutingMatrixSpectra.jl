# An independent interior level of the five-tripotent census. For a fixed
# five-row U and an available row x, intersect all masks through U and x.
module VerifyFiveTripotentSixRows
include("five_tripotent_anchors.jl")
const A=FiveTripotentAnchors
const L=A.L
const F=A.F
const Mask=A.Mask

# Among all six possible anchors choose the least orbit; break ties using
# the labelled images. This provides an independent owner rule for the orbit.
function canonical(C,owner,ids,stabilizer,bits)
    work=C
    while work!=0
        x=work&(-work);work-=x
        word=ids[L.colex(C⊻x)];id=Int(word>>L.PERM_BITS)
        id<owner && return false
        if id==owner
            image=F.transform(C,Int(word&L.PERM_LOW)+1,bits)
            any(g->F.transform(image,g,bits)<C,stabilizer) && return false
        end
    end
    true
end

function run(dir)
    table=F.read_masks(joinpath(dir,"five_tripotent_masks.tsv"));bits,cols=F.family_geometry()
    ids,reps,stabs=L.anchors(bits,L.inverse_actions(bits),5)
    above=A.containing_masks(table,bits,ids,reps,stabs,1)
    f=h=o=ff=hh=0
    meet=Vector{Mask}(undef,121)
    for (id,anchor) in pairs(reps)
        family=above[id];isempty(family) && continue
        fill!(meet,L.ALL)
        available=zero(Mask)
        for H in family
            rows=H&~anchor;available|=rows
            while rows!=0
                x=rows&(-rows);rows-=x
                @inbounds meet[trailing_zeros(x)+1]&=H
            end
        end
        n=div(size(bits,2),length(stabs[id]))
        f+=n*count_ones(available)
        while available!=0
            x=available&(-available);available-=x
            C=anchor|x
            full=all(s->!iszero(s&C),cols)
            ff+=n*full
            @inbounds meet[trailing_zeros(x)+1]==C || continue
            h+=n;hh+=n*full
            full && canonical(C,id,ids,stabs[id],bits) && (o+=1)
        end
    end
    all(iszero(v%6) for v in (f,h,ff,hh)) || error("six-row divisibility failed")
    totals=(6,f÷6,h÷6,o,ff÷6,hh÷6)
    path=joinpath(dir,"five_tripotent_six_rows.tsv");tmp,io=mktemp(dir)
    try
        println(io,"support_size\tfeasible_labelled_supports\tlabelled_closures\tfull_column_closure_orbits\tfull_column_feasible_supports\tfull_column_labelled_closures")
        println(io,join(totals,'\t'))
        close(io);mv(tmp,path;force=true)
    finally
        isopen(io) && close(io);ispath(tmp) && rm(tmp)
    end
    println("six-row check: ",totals)
end
end

if abspath(PROGRAM_FILE)==@__FILE__
    length(ARGS)==1 || error("usage: verify_five_tripotent_six_rows.jl RESULTS_DIRECTORY")
    VerifyFiveTripotentSixRows.run(abspath(ARGS[1]))
end
