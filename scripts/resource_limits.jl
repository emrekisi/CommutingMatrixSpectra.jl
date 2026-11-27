# From the repository root:
# julia --startup-file=no --threads=1 scripts/resource_limits.jl results/resource_limits.tsv
# Each fixed-support benchmark uses a fresh Julia process. The benchmark
# counts emitted points and does not store them. No external packages.
module SpectralResourceLimits

using Random
using SHA
using Statistics: median
using Dates
include(joinpath(@__DIR__, "..", "src", "CommutingMatrixSpectra.jl"))
import .CommutingMatrixSpectra as CMS
const EL = CMS.TripotentLC
const BC = CMS.BasisCounts
const CASES = (("T",5), ("T",6), ("Q",4), ("Q",5))
const SAMPLE_COUNT = 1024
const BASE_SEED = 20261127

emit(io, family, m, quantity, value) = println(io, join((family,m,quantity,value), '\t'))
alphabet(f) = f == "T" ? CMS.TRIPOTENT : f == "Q" ? CMS.QUADRIPOTENT : error("unknown family")
lattice_steps(f) = f == "T" ? [(0,0),(1,0),(-1,0)] : [(0,0),(1,0),(0,1),(-1,-1)]

# Coordinates in Z[omega] are (a,b) for a+b*omega. In T the second coordinate is zero.
function admitted_by_ones(family, m)
    steps = lattice_steps(family)
    dist = Dict((0,0) => big(1))
    profile = Int[0]
    for j in 1:m
        next = Dict{Tuple{Int,Int},BigInt}()
        for ((a,b),number) in dist, (s,t) in steps
            key = (a+s,b+t)
            next[key] = get(next,key,big(0)) + number
        end
        dist = next
        @assert sum(values(dist)) == big(length(steps))^j
        admissible = sum(get(dist,step,big(0)) for step in steps)
        h,r = divrem(admissible-1,length(steps)-1)
        @assert iszero(r)
        push!(profile, Int(h))
    end
    profile
end

# Independent check: actual reduced rows and a DP over the occupied coordinate sets.
function covering_subsets(rows, target, weights=nothing)
    m = length(first(rows))
    hit = filter(rows) do row
        score = isnothing(weights) ? sum(row) : BC.bilinear(row,weights)
        score in target
    end
    counts = zeros(BigInt, 1 << m)
    counts[1] = 1
    for row in hit
        occupied = sum(1 << (i-1) for i in eachindex(row) if !iszero(row[i]))
        next = copy(counts)
        for k in 0:length(counts)-1
            next[(k | occupied)+1] += counts[k+1]
        end
        counts = next
    end
    length(hit), counts[end]
end

# For c=(1,1,1,-1,-1), f_j(z) counts ordered j-tuples with sum z.
# Among coordinates with a plus and b minus signs, a row is admitted iff
# the plus sum is the sum of the b negative-coordinate entries and one
# target root. This separates the two counts before column inclusion-exclusion.
function signed_quadripotent_bound(io,rows,target)
    plus,minus = 3,2
    f = [Dict((0,0) => big(1))]
    for j in 1:max(plus,minus+1)
        next = Dict{Tuple{Int,Int},BigInt}()
        for ((a,b),number) in last(f), (s,t) in lattice_steps("Q")
            z = (a+s,b+t)
            next[z] = get(next,z,big(0)) + number
        end
        push!(f,next)
    end
    cover = big(0)
    h = zeros(Int,plus+1,minus+1)
    for a in 0:plus, b in 0:minus
        oriented = sum(n*get(f[b+2],z,big(0)) for (z,n) in f[a+1])
        directions,rem = divrem(oriented-1,3)
        @assert iszero(rem)
        h[a+1,b+1] = Int(directions)
        cover += (-1)^(plus+minus-a-b) * binomial(plus,a) * binomial(minus,b) * (big(1) << h[a+1,b+1])
    end
    one_root = one(eltype(target))
    weights = vcat(fill(one_root,plus),fill(-one_root,minus))
    @assert covering_subsets(rows,target,weights) == (h[end],cover)
    bytes = cld(length(rows),8)*cover
    for (key,value) in (("directions_at_three_plus_two_minus",h[end]),
            ("three_plus_two_minus_all_columns_subsets",cover),
            ("three_plus_two_minus_dense_bytes",bytes),
            ("three_plus_two_minus_write_years_at_1e9_bytes_per_second",Float64(bytes)/(1e9*31557600)))
        emit(io,"Q",5,key,value)
    end
    for a in 0:plus, b in 0:minus
        emit(io,"Q",5,"signed_witness_h_$(a)plus_$(b)minus",h[a+1,b+1])
    end
end

function output_bound(io, family, m, rows)
    target = alphabet(family)
    q = length(target)
    nh,rem = divrem(q^m-1,q-1)
    @assert iszero(rem) && nh == length(rows)
    h = admitted_by_ones(family,m)
    coverage = sum((-1)^(m-j) * binomial(m,j) * (big(1) << h[j+1]) for j in 0:m)
    @assert covering_subsets(rows,target) == (last(h),coverage)
    bytes = cld(nh,8)*coverage
    bases = binomial(big(nh),m)
    for (name,value) in (("directions",nh),("directions_at_ones",last(h)),
            ("all_nonempty_subsets_at_ones",(big(1) << last(h))-1),
            ("all_columns_subsets_at_ones",coverage),("bytes_per_dense_bit_record",cld(nh,8)),
            ("bytes_if_all_witnessed_covering_supports_listed",bytes),
            ("years_at_1e9_bytes_per_second",Float64(bytes)/(1e9*31557600)),
            ("unordered_full_size_bases_before_rank_filter",bases),
            ("raw_assigned_full_size_matrices",bases*q^m))
        emit(io,family,m,name,value)
    end
    bases*q^m
end

# Full-rank support S={e_1,...,e_m,e_1+e_2+e_3}. Its row basis is already the identity.
# Stream q^m target assignments, keep those satisfying nonzero axes and the last row.
function fixed_count(target, m)
    count = 0
    alphabets = ntuple(_ -> target, m)
    for b in Iterators.product(alphabets...)
        any(iszero,b) && continue
        b[1]+b[2]+b[3] in target && (count += 1)
    end
    count
end

function repeated_fixed(target, m, repeats)
    total = 0
    for i in 1:repeats
        total += fixed_count(target,m)
    end
    total
end

# Materialize just the small sample, never the population of bases/RHS assignments.
function assigned_samples(rows, target, m, rng)
    samples = Vector{Vector{Vector{eltype(target)}}}()
    for _ in 1:SAMPLE_COUNT
        indices = sort(randperm(rng,length(rows))[1:m])
        push!(samples,[vcat(rows[i],rand(rng,target)) for i in indices])
    end
    samples
end

# These are the production RREF and coordinate tests. In validation mode every
# full-rank point, including those with a zero coordinate, is substituted back.
function sample_batch(samples, m; validate=false)
    inconsistent = deficient = nonzero_points = zero_points = 0
    for aug in samples
        r = EL.rref_aug(aug,m)
        if isnothing(r)
            inconsistent += 1
        elseif length(r) < m
            deficient += 1
        else
            keep = EL.nonzero_ok(r,m)
            keep ? (nonzero_points += 1) : (zero_points += 1)
            if validate
                c = zeros(eltype(first(aug)),m)
                for eq in r
                    j = findfirst(!iszero,view(eq,1:m))
                    @assert !isnothing(j) && count(!iszero,view(eq,1:m)) == 1 && isone(eq[j])
                    c[j] = eq[end]
                end
                @assert all(eq -> BC.bilinear(view(eq,1:m),c) == eq[end],aug)
                @assert keep == all(!iszero,c)
            end
        end
    end
    (inconsistent,deficient,nonzero_points,zero_points)
end

function sample_time(f, expected; runs=5)
    @assert f() == expected
    samples = Float64[]
    allocations = Int[]
    for _ in 1:runs
        GC.gc()
        t = @timed f()
        @assert t.value == expected
        push!(samples,t.time)
        push!(allocations,t.bytes)
    end
    (median(samples),Int(median(allocations)))
end

function benchmark(io,family,m)
    target = alphabet(family)
    # Deliberately measure this first, before constructing the direction list and random bases.
    # high-water RSS includes this fresh Julia runtime and JIT-compiled code.
    expected = 6*(length(target)-1)^(m-3)
    repeats = 128
    ts, allocated = sample_time(() -> repeated_fixed(target,m,repeats),repeats*expected)
    emit(io,family,m,"nonzero_solutions_fixed_example",expected)
    emit(io,family,m,"fixed_example_seconds_per_solve",ts/repeats)
    emit(io,family,m,"fixed_example_allocated_bytes_per_solve",allocated/repeats)
    emit(io,family,m,"fixed_example_process_peak_rss_bytes",Int(Sys.maxrss()))
    emit(io,family,m,"free_memory_observed_bytes",Int(Sys.free_memory()))
    rows,_ = CMS.lhs_vectors(CMS.problem(fill(target,m),target))
    population = output_bound(io,family,m,rows)
    family == "Q" && m == 5 && signed_quadripotent_bound(io,rows,target)
    seed = BASE_SEED + 100*m + Int(first(family))
    samples = assigned_samples(rows,target,m,MersenneTwister(seed))
    counts = sample_batch(samples,m;validate=true)
    @assert sum(counts) == SAMPLE_COUNT
    elapsed, allocated = sample_time(() -> sample_batch(samples,m),counts)
    emit(io,family,m,"seed",seed)
    emit(io,family,m,"sampled_assigned_matrices",SAMPLE_COUNT)
    for (tag,number) in zip(("inconsistent","consistent_rank_deficient","full_rank_nonzero_point","full_rank_zero_coordinate"),counts)
        emit(io,family,m,"sample_"*tag,number)
    end
    emit(io,family,m,"sample_rref_seconds",elapsed)
    emit(io,family,m,"sample_rref_allocated_bytes",allocated)
    emit(io,family,m,"rref_trials_per_second",SAMPLE_COUNT/elapsed)
    emit(io,family,m,"raw_rref_scan_years_at_sample_rate",Float64(population)*elapsed/(SAMPLE_COUNT*31557600))
    emit(io,family,m,"completed_worker_peak_rss_bytes",Int(Sys.maxrss()))
end

function file_digest(path)
    open(path) do io
        bytes2hex(sha256(io))
    end
end

# Fully enumerate the feasible closure orbits for two smaller problems as controls.
# Warm-up uses the same exact field with only two inputs. Include symmetry-table
# construction, generation and counting in the measured three-input call.
function closure_control(io,family)
    target = alphabet(family)
    function calculate(m)
        problem = BC.finite_problem(CMS.problem(fill(target,m),target))
        BC.classify(problem)
    end
    calculate(2)
    GC.gc()
    timed = @timed calculate(3)
    stats = timed.value
    expected = family=="T" ? (1899,582,47) : (14779,3367,98)
    @assert (stats.feasible,stats.closed,stats.nonzero_orbits) == expected
    for (key,v) in (("all_labelled_feasible",stats.feasible),
            ("all_labelled_closed",stats.closed),
            ("all_nonzero_input_closed_orbits",stats.nonzero_orbits),
            ("closure_control_seconds",timed.time),
            ("closure_control_allocated_bytes",timed.bytes),
            ("closure_control_process_peak_rss_bytes",Int(Sys.maxrss())))
        emit(io,family,3,key,v)
    end
end

function main(args)
    if length(args)==2 && first(args)=="--closure-control"
        args[2] in ("T","Q") || error("unsupported family")
        return closure_control(stdout,args[2])
    end
    if length(args)==3 && args[1]=="--worker"
        m=parse(Int,args[3])
        (args[2],m) in CASES || error("unsupported case")
        return benchmark(stdout,args[2],m)
    end
    length(args)==1 || error("usage: resource_limits.jl OUTPUT.tsv")
    path = abspath(only(args))
    dir = dirname(path)
    mkpath(dir)
    tmp,io = mktemp(dir)
    try
        println(io,"family\tm\tquantity\tvalue")
        for (k,v) in (("julia",VERSION),("os",Sys.KERNEL),("cpu",first(Sys.cpu_info()).model),
                ("logical_cpus",Sys.CPU_THREADS),("worker_compute_threads",1),
                ("visible_physical_memory_bytes",Int(Sys.total_memory())),
                ("time_utc",Dates.format(now(UTC),dateformat"yyyy-mm-ddTHH:MM:SS")),
                ("resource_driver_sha256",file_digest(@__FILE__)),
                ("engine_sha256",file_digest(joinpath(@__DIR__,"..","src","engine.jl"))),
                ("fields_sha256",file_digest(joinpath(@__DIR__,"..","src","fields.jl"))),
                ("basis_counts_sha256",file_digest(joinpath(@__DIR__,"..","src","basis_counts.jl"))))
            emit(io,"all",0,k,v)
        end
        for (family,m) in CASES
            cmd = `$(Base.julia_cmd()) --startup-file=no --history-file=no --threads=1 $(@__FILE__) --worker $family $m`
            print(io,read(cmd,String))
        end
        for family in ("T","Q")
            cmd = `$(Base.julia_cmd()) --startup-file=no --history-file=no --threads=1 $(@__FILE__) --closure-control $family`
            print(io,read(cmd,String))
        end
        close(io)
        Base.Filesystem.rename(tmp,path)
    finally
        isopen(io) && close(io)
        isfile(tmp) && rm(tmp)
    end
end

end

if abspath(PROGRAM_FILE)==@__FILE__
    SpectralResourceLimits.main(ARGS)
end
