# Algorithm 1. Determining the coefficient sets (Section 2.3).
# Included by catalogue.jl in the SpectralCatalogue module.

"""Enumerate the coefficient sets in Algorithm 1. Supply the common group U.
A maxlevel prefix is partial unless the stopping criterion proves the suffix empty.
Use row_solution in query.jl for individual systems from large alphabets."""
function algorithm1(spectra, target, multipliers=nothing; maxlevel=typemax(Int), batchsize=96)
    maxlevel isa Integer && batchsize isa Integer && maxlevel >= 1 && batchsize >= 1 ||
        throw(ArgumentError("positive integer maxlevel and batchsize required"))
    # Step 1. Choose and number row representatives in the given order.
    data = prepare_problem(spectra, target, multipliers)
    n = length(data.rows)
    total = n < 8*sizeof(Int)-1 ? (one(Int) << n)-1 : (big(1) << n)-1
    enumerate_levels(data, total, maxlevel, batchsize)
end

# Steps 2–3. Only the ordered registration pass changes this state.
mutable struct Registry{T,I<:Integer}
    groups::Vector{Group{T}}
    index::GroupIndex
    acts::Vector{Action{T}}
    zmc::ZeroColumnIndex
    ns::NoSolutionIndex{I}
    p::I
    feasible::Int
end

function Registry(data, ::Type{I}) where I
    T = eltype(data.target)
    acts = actions(data.alph, data.units)
    Registry(Group{T}[], GroupIndex(), acts, zero_columns(data.rows, data.m),
             NoSolutionIndex(UnitRange{I}[]), zero(I), 0)
end

function enumerate_levels(data, total::I, maxlevel, batchsize) where I
    n = length(data.rows)
    s = Registry(data, I)
    counts = NamedTuple[]
    columns = Vector{I}[]
    upper = zero(I)
    for k in 1:min(n, maxlevel)
        upper += I(binomial(big(n), k))
        # Step 4. The same description of B is shared by all systems of size k.
        plan = k <= data.m ? rhs_plan(data.target, data.units, k) : nothing
        level = solve_level!(s, data, k, columns, upper, plan, batchsize)
        push!(counts, level)
        # Step 12. The stopping criterion applies after either branch, even at a pilot boundary.
        if k < n && level.feasible < k+1
            record_ns!(s.ns, upper+1, total)
            s.p = total
            break
        end
    end
    (; data..., s.acts, s.groups, counts, s.zmc, s.ns, complete=(s.p == total))
end

function solve_level!(s, data, k, columns, upper, plan, batchsize)
    s.feasible = 0
    buffer = Candidate[]
    evaluated = 0
    function enqueue(item)
        evaluated += 1
        push!(buffer, item)
        if length(buffer) == batchsize
            process_batch!(s, buffer, data.rows, plan, columns, upper)
        end
        nothing
    end
    n = length(data.rows)
    if k <= data.m
        each_subset(n, k) do ids
            enqueue(Candidate(ids))
        end
    else
        while length(columns) < k
            extend_ranks!(columns, n)
        end
        # Steps 6–7. Join feasible parents and test the remaining parents in NS.
        each_intersection_candidate(enqueue, s.groups, k, s.ns, columns)
    end
    process_batch!(s, buffer, data.rows, plan, columns, upper)
    # Step 11 also handles a level from which every candidate was pruned.
    record_ns!(s.ns, s.p+1, upper)
    s.p = upper
    (; k, evaluated, feasible=s.feasible)
end

# Step 5. One reduction per system, including singular systems.
function solve_candidate(s, rows, item, plan::RHSPlan)
    A = [rows[i][j] for i in item.ids, j in eachindex(first(rows))]
    multiple_rhs(A, plan)
end

# Step 8. Restore both parents before intersecting their solution sets.
function solve_candidate(s, rows, item, ::Nothing)
    g, a = item.left
    h, b = item.right
    intersect_members(s.groups[g].full, s.acts[a], s.groups[h].full, s.acts[b])
end

function process_batch!(s::Registry{T}, buffer, rows, plan, columns, upper) where T
    isempty(buffer) && return
    results = Vector{Families{T}}(undef, length(buffer))
    if length(buffer) == 1 || Threads.nthreads() == 1
        for i in eachindex(buffer)
            results[i] = solve_candidate(s, rows, buffer[i], plan)
        end
    else
        Threads.@threads for i in eachindex(buffer)
            results[i] = solve_candidate(s, rows, buffer[i], plan)
        end
    end
    # Steps 9–11. Register in system-number order, including zero columns.
    for (item, f) in zip(buffer, results)
        q = isnothing(plan) ? candidate_number(columns, upper, item.ids) : s.p+1
        register!(s, q, item.ids, f)
    end
    empty!(buffer)
    nothing
end

# Steps 9–11. A rejected candidate creates a gap, including when the next
# evaluated candidate is itself infeasible.
function register!(s::Registry, q, ids, f)
    q > s.p || error("registration out of order")
    record_ns!(s.ns, s.p+1, q-1)
    s.p = q
    if isempty(f.rhs)
        record_ns!(s.ns, q, q)
        return
    end
    s.feasible += 1
    z = has_zero_column(s.zmc, ids)
    group_member!(s.groups, s.index, s.acts, f, z, ids, q)
    nothing
end
