include("catalogue.jl")
using .SpectralCatalogue

function main(args)
    length(args)==2 || error("usage: julia -t 4 run.jl PROBLEM OUTPUT.md")
    name, destination = args
    # A fresh process measures one solve through closing the finished output.
    # Julia startup is outside the clock; first-use compilation is included.
    t=time_ns()
    s,d=problem(name)
    y=catalogue(s,d)
    mkpath(dirname(abspath(destination)))
    open(destination,"w") do io
        writecatalogue(io,y;name)
    end
    elapsed=(time_ns()-t)/1e9
    println("seconds=",elapsed," peak_process_bytes=",Sys.maxrss()," threads=",Threads.nthreads(),
        " cpu=",Sys.cpu_info()[1].model," physical_bytes=",Sys.total_memory()," julia=",VERSION)
    println("groups=",count(g->!g.zmc,y.groups)," levels=",y.counts)
end
abspath(PROGRAM_FILE)==(@__FILE__) && main(ARGS)

