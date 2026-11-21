# Compare every printed orientation for fixed roots, coefficients and target.
# Use exact scalar types, e.g. Rational{BigInt}, for exact certificates.
include(joinpath(@__DIR__, "R20_check.jl"))

"""
    compare_target(A, B, a, b, h, l; corrected=false, corrected_index=false)

For two triples of distinct roots and nonzero coefficients, return every
essential support accepted by the true target test and by each printed
orientation of Theorem 8. The third root in each triple is the source's
distinguished root. Set corrected=true to substitute Eq. (7)'s c2. Separately,
corrected_index=true uses r_1 in the last scalar equality of (25).
"""
function compare_target(A, B, a, b, h, l; corrected=false, corrected_index=false)
    length(A) == length(B) == 3 || throw(ArgumentError("two root triples required"))
    length(unique(A)) == length(unique(B)) == 3 || throw(ArgumentError("roots within each triple must be distinct"))
    !iszero(a) && !iszero(b) || throw(ArgumentError("both coefficients must be nonzero"))
    truemask = targetmask(A, B, a, b, h, l)
    valid = submasks(truemask)
    matches = Dict((k,i) => m for (k,i,m) in clause_masks(A,B,a,b,h,l; corrected,corrected_index))
    comparisons = NamedTuple[]
    covered = Set{Int}()
    for k in 1:34, i in 1:2
        sourcemask = get(matches, (k,i), 0)
        accepted = submasks(sourcemask)
        shared = submasks(sourcemask & truemask)
        extra = setdiff(accepted, shared)
        union!(covered, shared)
        push!(comparisons, (; item=k, index=i, sourcemask, shared, extra))
    end
    return (; truemask, valid, comparisons, missing=setdiff(valid, covered))
end

function comparison_certificates(io)
    println(io, "example\titem\tindex\ttrue_mask\tsource_mask\tmatched_actual_supports\tspurious_actual_supports\tomitted_by_printed_union")
    examples = [
        ("item11", (-3,-2,0), (-3,2,0), 1, 1, -6, 0),
        ("shifted", (5,1,3), (0,4,1), 2, -1, 6, 10),
        ("rational", (1//2,1//3,1//5), (0,1,-1), 2, 1//3, 1, 2//3),
    ]
    for (name,A,B,a,b,h,l) in examples
        result = compare_target(A,B,a,b,h,l)
        for S in ESS
            direct = all(a*A[i]+b*B[j] in (h,l) for i in 1:3, j in 1:3 if occupied(S,i,j))
            @assert (S in result.valid) == direct
            covered = any(c->S in c.shared, result.comparisons)
            @assert (S in result.missing) == (direct && !covered)
        end
        reprm(xs) = join(id.(sort(collect(xs))), ",")
        for c in result.comparisons
            @assert Set(c.shared) == intersect(Set(submasks(c.sourcemask)),Set(result.valid))
            @assert isempty(intersect(c.shared,c.extra))
            @assert isempty(c.extra) == (c.sourcemask & ~result.truemask == 0)
            println(io, join((name,c.item,c.index,id(result.truemask),id(c.sourcemask),
                reprm(c.shared),reprm(c.extra),reprm(result.missing)), '\t'))
        end
        if name == "item11"
            witness = bit(1,2) | bit(2,1) | bit(3,3)
            @assert witness in only(c.extra for c in result.comparisons if c.item==11 && c.index==1)
        end
    end
end

if abspath(PROGRAM_FILE) == @__FILE__
    directory = get(ENV,"R20_OUTDIR",pwd())
    mkpath(directory)
    open(comparison_certificates,joinpath(directory,"R20_target_comparisons.tsv"),"w")
end
