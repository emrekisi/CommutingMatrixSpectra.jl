# Usage: julia --project=. scripts/literature/signed_review/verify.jl OUT [d_review.tsv]
# The optional file is the unmodified output of signed2021/th6_2021.jl.
using LinearAlgebra

const TARGET = (-1, 0, 1)
const Q = Rational{Int}
const LIT = dirname(@__DIR__)
const FINITE = joinpath(LIT, "finite2021")

function number(s)
    parts = split(s, '/')
    parse(Int, parts[1]) // (length(parts) == 2 ? parse(Int, parts[2]) : 1)
end
options(s) = [Tuple(number.(split(t, ','))) for t in split(s, ';')]
with_sign(vs) = Set(sign .* v for v in vs for sign in (1, -1))
coordinates(v) = join((denominator(x) == 1 ? string(numerator(x)) :
                      string(numerator(x), "/", denominator(x)) for x in v), ",")
permutations(n) = [p for p in Iterators.product(ntuple(_ -> 1:n, n)...) if allunique(p)]
signs(n) = Iterators.product(ntuple(_ -> (-1, 1), n)...)
orient(v,p,s) = ntuple(i -> s[i]*v[p[i]], length(p))
function table(path)
    data = split.(readlines(path), '\t'; keepempty=true)
    [Dict(zip(first(data), row)) for row in Iterators.drop(data, 1)]
end

include("tripotents.jl")
include("involutions.jl")
include("coverage.jl")

function main()
    length(ARGS) in (1,2) || error("Usage: verify.jl OUT [d_review.tsv]")
    out = abspath(ARGS[1])
    mkpath(out)
    mktempdir() do scratch
        if length(ARGS) == 2
            th6 = abspath(ARGS[2])
        else
            source = joinpath(LIT, "signed2021", "th6_2021.jl")
            run(`$(Base.julia_cmd()) --startup-file=no $source $scratch`)
            th6 = joinpath(scratch, "d_review.tsv")
        end
        verify_tripots(out, table(th6), joinpath(dirname(th6),"th6_uncovered.tsv"))
    end
    verify_involutions(out)
    cp(joinpath(@__DIR__,"README.md"),joinpath(out,"notes.md");force=true)
    println("Verified the Theorem 6 witnesses, Theorem 7 sign corrections, and all five larger involution orbits.")
end

main()
