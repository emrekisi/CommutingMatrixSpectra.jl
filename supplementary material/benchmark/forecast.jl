include(joinpath(@__DIR__, "..", "..", "julia codes", "catalogue.jl"))
using .SpectralCatalogue

function projection(name,n,f,t,peak,member_bytes,mean_k,ns_ranges,ns_bytes)
    column = findfirst(==(name),("4_tripotent","4_quadripotent"))
    (isnothing(column) || f==0) && return
    lines = readlines(joinpath(@__DIR__,"..","data","benchmark","workload.tsv"))
    by_level = zeros(Int64,n)
    for line in Iterators.drop(lines,1)
        fields = split(line,'\t')
        by_level[parse(Int,fields[1])] = parse(Int64,fields[column+1])
    end
    total = sum(by_level)
    full_mean = sum(k*by_level[k] for k in 1:n)/total
    # An ordered level containing f feasible and d infeasible numbers has
    # at most min(d,f+1) disjoint runs of infeasible numbers.
    max_ranges = sum(min(binomial(big(n),k)-by_level[k],by_level[k]+1) for k in 1:n)
    base_peak = peak + total*(member_bytes/f + 8*(full_mean-mean_k)) - member_bytes
    high_gib = ns_ranges==0 ? missing :
        (base_peak + (ns_bytes/ns_ranges)*Float64(max_ranges-ns_ranges))/2.0^30
    println("full_feasible=$total full_mean_rows=$full_mean max_ns_ranges=$max_ranges projected_hours=$(t*total/f/3600) little_NS_GiB=$(base_peak/2.0^30) fragmented_NS_GiB=$high_gib")
end

# Warm up on small instances, then measure the solve, grouping and Markdown
# output of a strict level prefix. Each problem runs in a separate process.
function pilot(name, level, out)
    s,d,units = problem(name; with_units=true)
    warm = map(x -> x[1:min(length(x), 2)], s)
    # Only the involutive warm-up keeps its full input alphabets and sign group.
    warm_units = warm == s ? units : [one(eltype(d))]
    y = catalogue(warm, d, warm_units; maxlevel=1)
    writecatalogue(devnull,y;name="warmup",pilot=true)
    GC.gc(true)
    start=time_ns()
    y=catalogue(s,d,units;maxlevel=level)
    open(out,"w") do io
        writecatalogue(io,y;name,pilot=true)
    end
    sec=(time_ns()-start)/1e9
    peak=Sys.maxrss()
    records=sum(length(g.members) for g in y.groups)
    # Measure only the reachable member vectors and their IDs and row tuples.
    bytes=Base.summarysize([g.members for g in y.groups])
    ns_bytes=Base.summarysize(y.ns)
    mean_k=records==0 ? 0.0 : sum(length(v.ids) for g in y.groups for v in g.members)/records
    println("case=$name level=$level records=$records seconds=$sec peak_bytes=$peak member_bytes=$bytes ns_ranges=$(length(y.ns.ranges)) ns_bytes=$ns_bytes mean_k=$mean_k")
    projection(name,length(y.rows),records,sec,peak,bytes,mean_k,length(y.ns.ranges),ns_bytes)
end
abspath(PROGRAM_FILE)==(@__FILE__) && pilot(ARGS[1],parse(Int,ARGS[2]),ARGS[3])
