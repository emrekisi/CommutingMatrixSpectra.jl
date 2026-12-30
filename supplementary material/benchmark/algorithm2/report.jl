using .SpectralCatalogue.Closures: MaskT, bitat, actionbits, canonicalbits, multiplicity, colbits

function outtable(file,y,masks,mults,hist,reps)
    cols=colbits(y)
    listed=0; total=0; nz=0; star=0
    open(file,"w") do io
        println(io,"closure_rows_hex\tclosure_size\torbit\tlisted\tmin_k\tmembers\tper_k")
        for i in sortperm(masks; by=s->(count_ones(s),s))
            s=masks[i]; n=count_ones(s)
            h=hist[i]
            @assert length(h)==n && last(h)==mults[i] && all(>=(0),h)
            j=reps[i].kmin
            ok=all(c->!iszero(c&s),cols)
            v=sum(h)
            total+=v
            if ok
                nz+=1; star+=(j>y.m); listed+=v
            end
            println(io,join((string(s;base=16),n,mults[i],Int(ok),j,v,join(h,",")),'\t'))
        end
    end
    println("ALL groups=",length(masks)," labelled=",sum(mults)," feasible=",total,
            " published=",nz," starred=",star," listed_members=",listed," ZMC=",total-listed)
    flush(stdout)
end
function elapsed(t)
    (time_ns()-t)/1.e9
end
