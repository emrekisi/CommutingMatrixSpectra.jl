# Use a fresh Julia process per case and method, then reuse it for all trials.
const projectroot = normpath(joinpath(@__DIR__, "..", ".."))
include(joinpath(projectroot, "julia codes", "catalogue.jl"))
const SC = SpectralCatalogue

function common1(g)
    r = first(g.members)
    h = zeros(Int,maximum(m -> length(m.ids), g.members))
    for m in g.members
        h[length(m.ids)] += 1
    end
    (; H=r.num, rows=collect(Int,r.ids), full=g.full, by_size=h, total=sum(h))
end
function compute(name, ::Val{:A1})
    z = SC.catalogue(name)
    @assert z.complete
    summary = [common1(g) for g in z.groups if !g.zmc]
    (; z, summary)
end
function common2(z,i)
    r = z.reps[i]
    h = z.hist[i]
    (; H=r.H, rows=r.rows, full=z.full[i], by_size=h, total=sum(h))
end
function compute(name, ::Val{:A2})
    z = SC.algorithm2(name;log=devnull)
    summary = [common2(z,i) for i in z.listed]
    (; z, summary)
end
# A1 chooses actions during registration. This measures ONLY materializing
# references to the stored actions. A2 constructs one map per distinct closure.
function maps(z, ::Val{:A1})
    [[(; system=m.num, tau=z.acts[m.action]) for m in g.members] for g in z.groups if !g.zmc]
end
maps(z, ::Val{:A2}) = [SC.closure_maps(z,i) for i in z.listed]

function details(groups, ms)
    @assert length(groups) == length(ms)
    h = zero(UInt)
    prev = 0
    n = 0
    for (i,g) in enumerate(groups)
        @assert g.H > prev && !isempty(ms[i]) && !isempty(g.full.rhs)
        prev = g.H
        n += g.total
        h = hash(g.H,h)
        h = hash(g.rows,h)
        h = hash(g.by_size,h)
    end
    (length(groups), n, sum(length,ms), h)
end
function one(name, alg)
    GC.gc(true)
    core = @timed compute(name,alg)
    rss = Sys.maxrss()
    extra = @timed maps(core.value.z,alg)
    rss2 = Sys.maxrss()
    info = details(core.value.summary, extra.value)
    metrics = (core.time, extra.time, core.time+extra.time,
        core.bytes, extra.bytes, core.gctime, extra.gctime,
        core.compile_time, extra.compile_time, rss, rss2)
    (info,metrics)
end
function sample(name,alg,method,io)
    ref = nothing
    for t in 0:10
        info, metrics = one(name,alg)
        if t==0
            ref=info
        end
        @assert info == ref
        println(io,join((name,method,t,info...,metrics...),'\t'))
        flush(io)
        println(name," ",method," trial=",t," groups=",info[1]," seconds=",metrics[1]," maps=",metrics[2])
        flush(stdout)
    end
end
function main(name,method,output)
    @assert VERSION==v"1.12.1" && Threads.nthreads()==4 && Threads.nthreads(:interactive)==0
    @assert method in ("A1","A2") && name in SC.Closures.CASES
    @assert !(method=="A1" && name in ("4_quadripotent","4_tripotent"))
    @assert !ispath(output)
    println(VERSION," threads=",Threads.nthreads()," cpu=",Sys.cpu_info()[1].model,
        " total_memory=",Sys.total_memory()," free_memory=",Sys.free_memory()," pid=",getpid())
    open(output,"w") do io
        println(io,"problem\tmethod\ttrial\tgroups\tsystems\tmaps\tgroup_hash\tcore_s\tmaps_s\ttotal_s\tcore_bytes\tmaps_bytes\tgc_s\tmaps_gc_s\tcompile_s\tmaps_compile_s\tpeak_after_core\tpeak_after_maps")
        sample(name,Val(Symbol(method)),method,io)
    end
end
main(ARGS...)
