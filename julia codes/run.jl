include("catalogue.jl")
using .SpectralCatalogue

function main(args)
    if args == ["--list"]
        for (name,mode) in main_problems
            println(name, "\t", mode)
        end
        return
    end
    length(args) in (1,2) || error("usage: julia run.jl PROBLEM [OUTPUT.md]")
    name = first(args)
    if any(p -> first(p) == name && last(p) == :query, main_problems)
        throw(ArgumentError("use julia query.jl $name ROW [ROW ...] for a selected system"))
    end
    t = time_ns()
    y = name == "custom" ? catalogue(custom_problem()...) : catalogue(name)
    if length(args) == 1
        writecatalogue(stdout, y; name)
        return
    end
    destination = args[2]
    mkpath(dirname(abspath(destination)))
    open(destination,"w") do io
        writecatalogue(io,y;name,destination)
    end
    elapsed=(time_ns()-t)/1e9
    println("seconds=",elapsed," peak_process_bytes=",Sys.maxrss()," threads=",Threads.nthreads(),
        " cpu=",Sys.cpu_info()[1].model," physical_bytes=",Sys.total_memory()," julia=",VERSION)
    println("groups=",count(g->!g.zmc,y.groups)," levels=",y.counts)
end
abspath(PROGRAM_FILE)==(@__FILE__) && main(ARGS)
