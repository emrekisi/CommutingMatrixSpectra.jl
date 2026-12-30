const SOURCE = normpath(joinpath(@__DIR__, "..", "..", "..", "julia codes"))
if !isdefined(@__MODULE__, :SpectralCatalogue)
    include(joinpath(SOURCE, "catalogue.jl"))
end
const SC = SpectralCatalogue
include("report.jl")
include("common.jl")
using .SpectralCatalogue.Closures: CASES, matrixof, rankbases, solvebases, baseorbits

function compareA2(name,dir)
    mkpath(dir)
    t0=time_ns()
    (;y, masks, mults, hist, reps, start, ftime, mtime) = SC.algorithm2(name; log=stdout)
    outtable(joinpath(dir,"A2.tsv"),y,masks,mults,hist,reps)
    total=elapsed(t0)
    mem=Sys.maxrss()
    println("RESULT A2 name=",name," seconds=",total," peak=",mem,
            " bases_seconds=",start," solver_seconds=",ftime-start,
            " classes_seconds=",mtime-ftime," counting_seconds=",total-mtime,
            " threads=",Threads.nthreads()," version=",VERSION)
end

function run_a2(args)
    length(args) == 2 || error("Usage: julia -t 4,0 run_a2.jl CASE OUTPUT_DIRECTORY")
    name, folder = args
    name in CASES || throw(ArgumentError("Supported cases: " * join(CASES,", ")))
    out = joinpath(folder, "A2.tsv")
    ispath(out) && error("Output already exists: " * out)
    compareA2(name,folder)
end

abspath(PROGRAM_FILE) == (@__FILE__) && run_a2(ARGS)
