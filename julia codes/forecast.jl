include("catalogue.jl")
using .SpectralCatalogue

# Warm up on small instances, then measure the solve, grouping and Markdown
# output of a strict level prefix. Each problem runs in a separate process.
function pilot(name, level, out)
    s,d=problem(name)
    warm=map(x->x[1:min(length(x),2)],s)
    y=catalogue(warm,d;maxlevel=1)
    writecatalogue(devnull,y;name="warmup",pilot=true)
    GC.gc(true)
    start=time_ns()
    y=catalogue(s,d;maxlevel=level)
    open(out,"w") do io
        writecatalogue(io,y;name,pilot=true)
    end
    sec=(time_ns()-start)/1e9
    peak=Sys.maxrss()
    records=sum(length(g.members) for g in y.groups)
    # Measure only the reachable member vectors and their IDs and row tuples.
    bytes=Base.summarysize([g.members for g in y.groups])
    members=[v for g in y.groups for v in g.members]
    function levelindex(k)
        Dict(v.ids=>(j,v.action) for (j,g) in enumerate(y.groups) for v in g.members if length(v.ids)==k)
    end
    prev,curr=levelindex(level-1),levelindex(level)
    active=Set(keys(prev)); ordered=sort!(collect(active))
    extra=Base.summarysize((members,prev,curr,active,ordered))-Base.summarysize(members)
    aux=extra/(length(prev)+length(curr))
    mean_k=sum(length(v.ids) for v in members)/records
    println("case=$name level=$level records=$records seconds=$sec peak_bytes=$peak member_bytes=$bytes aux_per_active=$aux mean_k=$mean_k")
end
pilot(ARGS[1],parse(Int,ARGS[2]),ARGS[3])
