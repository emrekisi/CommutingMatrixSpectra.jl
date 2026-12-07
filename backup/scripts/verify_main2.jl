# julia --project=. scripts/verify_main2.jl [all|four-quadratic|...]
# julia --project=. scripts/verify_main2.jl --details path/to/main2_verification.tsv
# Standard-library installation only. Counts go to stdout as TSV and
# the two independent certificates go to stderr.
module Main2Verification

include(joinpath(@__DIR__, "..", "src", "CommutingMatrixSpectra.jl"))
import .CommutingMatrixSpectra as CMS
import .CommutingMatrixSpectra.BasisCounts as BC
using .CommutingMatrixSpectra.TripotentLC: combinations_

# (feasible labelled supports, closed labelled supports, nonzero-input
#  orbits, nonzero-input orbits with g > m, largest feasible support)
const CASES = [
    ("two-cubic",       (45, 45, 45, 0, 2)),
    ("two-quadpot",     (15, 15, 4, 0, 2)),
    ("three-trip",      (1899, 582, 47, 18, 9)),
    ("four-invol",      (254, 254, 14, 5, 7)),
    ("three-quadratic", (98, 98, 98, 6, 4)),
    ("three-cubic",     (3438, 3438, 3438, 162, 4)),
    ("three-quadpot",   (14779, 3367, 98, 56, 9)),
    ("four-quadratic",  (3572, 2612, 2612, 376, 6)),
    ("four-trip",       (279192024, 415916, 3005, 2264, 25)),
]

function problem_for(name)
    count, family = split(name, "-")
    m = Dict("two" => 2, "three" => 3, "four" => 4)[count]
    family == "cubic" && return BC.generic_cubic(m)
    family == "quadratic" && return BC.generic_quadratic(m)
    if family == "quadpot"
        inputs = fill(CMS.QUADRIPOTENT, m)
        return BC.finite_problem(CMS.problem(inputs, CMS.QUADRIPOTENT))
    end
    inputs = fill(family == "invol" ? CMS.INVOLUTIVE : CMS.TRIPOTENT, m)
    BC.finite_problem(CMS.problem(inputs, CMS.TRIPOTENT))
end

function check_two_cubic(problem)
    assignments = tests = matches = 0
    for (i, j) in combinations_(collect(eachindex(problem.rows)), 2)
        a, b = problem.rows[i]
        p, q = problem.rows[j]
        d = a*q - p*b
        iszero(d) && error("dependent two-cubic rows")
        for s in problem.target, t in problem.target
            x, y = s*q - t*b, a*t - p*s
            (iszero(x) || iszero(y)) && continue
            assignments += 1
            for (h, row) in pairs(problem.rows)
                (h == i || h == j) && continue
                for z in problem.target
                    tests += 1
                    matches += row[1]*x + row[2]*y == d*z
                end
            end
        end
    end
    (assignments, tests, matches) == (270, 5670, 0) || error("two-cubic certificate failed")
    (; assignments, tests, matches)
end

function check_rectangles(problem)
    rows = problem.rows
    axes = BC.unit_rows(Int, problem.axes, 5)
    pivot_choices = combinations_(collect(1:5), 3)
    types = Dict{NTuple{3,Int},Int}()
    for four in combinations_(collect(eachindex(rows)), 4)
        B = BC.basis_matrix(rows, four[1:3])
        data = BC.row_forms(B, vcat(axes, [rows[four[4]]]), pivot_choices)
        isnothing(data) && error("collinear triple of distinct cube vertices")
        last = data.forms[end]
        isnothing(last) && continue   # the fourth vertex is independent
        assigned_axes = [w for w in data.forms[1:end-1] if !isnothing(w)]
        families = 0
        for b in Iterators.product(0:1, 0:1, 0:1)
            any(w -> iszero(BC.bilinear(w, b)), assigned_axes) && continue
            families += BC.bilinear(last, b) in (0, data.den)
        end
        x = rows[first(four)]
        categorized = false
        for (i,j) in combinations_(four[2:4], 2)
            y, z = rows[i], rows[j]
            any(h -> y + z - x == rows[h], four) || continue
            p, q = minmax(count(y .!= x), count(z .!= x))
            key = (p, q, families)
            types[key] = get(types, key, 0) + 1
            categorized = true
            break
        end
        categorized || error("dependent four-set is not a rectangle")
    end
    types == Dict((1,1,0)=>24, (1,2,2)=>48, (1,3,2)=>16, (2,2,6)=>12) ||
        error("four-quadratic rectangle certificate failed")
    feasible = sum(n for ((_, _, families), n) in types if families > 0)
    families = sum(k[3]*n for (k,n) in types)
    (; types, feasible, families)
end

include(joinpath(@__DIR__,"verification","count_details.jl"))

function main(args=ARGS)
    names = first.(CASES)
    usage = "julia --project=. scripts/verify_main2.jl [all|" * join(names, "|") * "]"
    usage *= "\n       julia --project=. scripts/verify_main2.jl --details OUTPUT.tsv"
    if args in (["--help"], ["-h"])
        println(usage)
        return 0
    end
    if length(args) == 2 && first(args) == "--details"
        path = abspath(last(args))
        isdir(path) && throw(ArgumentError("the details destination must be a file: $path"))
        mkpath(dirname(path))
        # Publish complete results only after the count and its checks pass.
        tmp, io = mktemp(dirname(path))
        try
            println(io, "problem\tquantity\tindex\tvalue")
            run_cases("all", io)
            five_tripotent_details(io)
            close(io)
            Base.Filesystem.rename(tmp, path)
        finally
            isopen(io) && close(io)
            isfile(tmp) && rm(tmp)
        end
        return 0
    end
    if length(args) > 1 || (length(args) == 1 && first(args) != "all" && first(args) ∉ names)
        println(stderr, usage)
        return 2
    end
    run_cases(isempty(args) ? "all" : only(args), nothing)
    0
end

function run_cases(selected, details)
    println("problem\tfeasible\tclosed\tnonzero_orbits\tg_gt_m\tmax_size")
    for (name, expected) in CASES
        (selected == "all" || selected == name) || continue
        problem = problem_for(name)
        stats = BC.classify(problem; keep_generators=!isnothing(details))
        counts = (stats.feasible, stats.closed, stats.nonzero_orbits, stats.beyond_m, stats.max_size)
        counts == expected || error("$name: computed $counts, expected $expected")
        println(join((name, counts...), '\t'))
        if !isnothing(details)
            write_profile(details, name, problem, stats)
            name == "three-cubic" && cubic_assignments(details,problem)
            name == "four-trip" && four_tripotent_details(details,problem,stats)
        end
        if name == "two-cubic"
            cert = check_two_cubic(problem)
            if !isnothing(details)
                count_row(details,name,"admissible_rhs_assignments","rank=2",cert.assignments)
                count_row(details,name,"third_row_polynomial_tests","all",cert.tests)
                count_row(details,name,"third_row_matches","all",cert.matches)
            end
            println(stderr, "two-cubic: assignments=$(cert.assignments), third-row tests=$(cert.tests), matches=$(cert.matches)")
        elseif name == "four-quadratic"
            cert = check_rectangles(problem)
            expected_profile = Dict((1,1)=>16, (2,2)=>120, (3,3)=>560, (4,4)=>1412,
                                    (5,4)=>96, (5,5)=>240, (6,4)=>32, (6,5)=>96, (6,6)=>40)
            stats.profile == expected_profile || error("four-quadratic minimum-generator distribution changed")
            if !isnothing(details)
                count_row(details,name,"feasible_supports","sizes=1:4",sum(stats.levels[1:4]))
                count_row(details,name,"candidate_supports","sizes=1:4",sum(binomial(length(problem.rows),j) for j in 1:4))
                for ((p,q,families),n) in sort!(collect(cert.types); by=first)
                    tag = "edge_sizes=$p,$q"
                    count_row(details,name,"rectangles",tag,n)
                    count_row(details,name,"feasible_rectangles",tag,iszero(families) ? 0 : n)
                    count_row(details,name,"affine_families_per_rectangle",tag,families)
                end
                count_row(details,name,"feasible_rectangles","all",cert.feasible)
                count_row(details,name,"rectangle_affine_families","all",cert.families)
            end
            println(stderr, "four-quadratic: feasible dependent systems=$(cert.feasible), affine families=$(cert.families)")
            println(stderr, "(closure size, minimum size) => labelled count: ", sort!(collect(stats.profile); by=first))
        end
    end
    0
end

end # module Main2Verification

if abspath(PROGRAM_FILE) == @__FILE__
    exit(Main2Verification.main())
end

