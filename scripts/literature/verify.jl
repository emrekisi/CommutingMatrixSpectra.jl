# Run from any directory with Julia and a checkout of CommutingMatrixSpectra.
# Each source comparison has its own process, formula inputs and output directory.
const HERE = @__DIR__
const ROOT = normpath(joinpath(HERE, "..", ".."))

function run_case(folder, script, args, destination; environment=Dict{String,String}())
    file = joinpath(HERE, folder, script)
    command = addenv(Cmd(`$(Base.julia_cmd()) --startup-file=no --project=$ROOT $file $args`; dir=destination), environment)
    logfile = joinpath(destination, splitext(script)[1] * ".log")
    open(logfile, "w") do io
        run(pipeline(command; stdout=io, stderr=io))
    end
    println("Passed  ", folder, "/", script)
end

function run_all(destination)
    mkpath(destination)
    function output(name)
        mkpath(joinpath(destination,name))
    end
    path = output("finite2021")
    original = joinpath(ROOT, "scripts", "verify_main2.jl")
    open(joinpath(path,"main2_counts.tsv"),"w") do counts
        open(joinpath(path,"main2_certificates.log"),"w") do cert
            run(pipeline(`$(Base.julia_cmd()) --startup-file=no --project=$ROOT $original`; stdout=counts, stderr=cert))
        end
    end
    path = output("idempotents")
    run_case("idempotents","idempotents.jl",[path],path)
    path = output("projectors")
    run_case("projectors","projector_crosswalk.jl",[joinpath(path,"projector_incidences.tsv")],path)
    path = output("tripotents")
    run_case("tripotents","tripotent_sources.jl",[path],path)
    path = output("quadratics")
    run_case("quadratics","audit_quadratics.jl",[ROOT,path],path)
    path = output("signed2018")
    run_case("signed2018","ko2018.jl",[path],path)
    path = output("finite2021")
    run_case("finite2021","ks2021.jl",[path],path)
    path = output("cubic2021")
    run_case("cubic2021","r18_cubic_formulas.jl",[path],path)
    path = output("signed2021")
    run_case("signed2021","th6_2021.jl",[path],path)
    reviewed = output("signed_verification")
    run_case("signed_review","verify.jl",[reviewed,joinpath(path,"d_review.tsv")],reviewed)
    path = output("invol2021")
    run_case("invol2021","ks2021_involutions.jl",[path],path)
    path = output("cubicquadratic")
    run_case("cubicquadratic","r19_concordance.jl",[path],path)
    path = output("twocubic")
    for script in ("R20_check.jl","R20_solve.jl","R20_package.jl","R20_remaining.jl","R20_compare_target.jl","R20_readings.jl")
        run_case("twocubic",script,String[],path;environment=Dict("R20_OUTDIR"=>path))
    end
    for (script, table) in (("R20_symbolic.jl","R20_symbolic_julia.tsv"),
                            ("R20_rejections.jl","R20_rejections.tsv"))
        run_case("twocubic_symbolic",script,String[],path)
        cp(joinpath(path,splitext(script)[1] * ".log"),joinpath(path,table);force=true)
    end
    println("Results in ", destination)
end

if abspath(PROGRAM_FILE) == @__FILE__
    length(ARGS) == 1 || error("Usage: julia --project=. scripts/literature/verify.jl OUTPUT_DIRECTORY")
    run_all(abspath(only(ARGS)))
end
