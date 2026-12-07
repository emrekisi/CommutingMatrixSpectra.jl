# Run: julia --startup-file=no --project=. scripts/verification_generic/verify.jl OUTPUT
# Check specific rational roots: append --check 'a,b;c,d;e,f' 's,t' instead of OUTPUT.
module SpectralCertificates

using CommutingMatrixSpectra
import CommutingMatrixSpectra.BasisCounts as BC
using CommutingMatrixSpectra.TripotentLC: combinations_

"""A collision-free integer evaluation of minors; each column has its own alphabet."""
function kronecker_alphabets(m, k)
    radix = k + 1
    base = nextpow(2, factorial(m+1) + 2)
    return [[big(base)^(t * radix^j) for t in 1:k] for j in 0:m]
end

function problem_rows(inputs)
    return [collect(t) for t in vec(collect(Iterators.product(inputs...)))]
end

# W contains every (occupied row, assigned target), followed by (e_i,0).
function augmented_rows(inputs, target)
    rows = problem_rows(inputs)
    m, n, k = length(inputs), length(rows), length(target)
    T = promote_type(eltype(first(inputs)), eltype(target))
    W = zeros(T, n*k + m, m+1)
    for (i,row) in pairs(rows), (h,s) in pairs(target)
        a = (i-1)*k+h
        W[a,1:m] = row
        W[a,end] = s
    end
    for i in 1:m
        W[n*k+i,i] = one(T)
    end
    return W
end

# Row sets in colexicographic order. A row set I has 1-based position
# 1 + sum(binomial(I[j]-1,j)); no arrays of all row sets need be stored.
function next_rows!(indices, n)
    for h in eachindex(indices)
        bound = h == length(indices) ? n+1 : indices[h+1]
        if indices[h]+1 < bound
            indices[h] += 1
            for i in 1:h-1
                indices[i] = i
            end
            return true
        end
    end
    return false
end

function next_minor(W, rows, col, previous, ranks)
    r = length(rows)
    # The rank of rows with rows[1] omitted. Adjacent cofactor indices
    # differ in just one entry of the binomial sum.
    pos = 1
    for j in 2:r
        pos += ranks[rows[j],j-1]
    end
    value = zero(eltype(W))
    for h in 1:r
        x = W[rows[h],col]
        d = previous[pos]
        if !iszero(x) && !iszero(d)
            term = x*d
            value += iseven(r+h) ? term : -term
        end
        if h < r
            pos += ranks[rows[h],h] - ranks[rows[h+1],h]
        end
    end
    return value
end

# Check all formally nonzero square minors with indexed multiplicity, recording
# the first obstruction for an optional specialization. At a terminal column
# only counters are retained; lower minors are reused for the cofactor expansion.
function minor_audit(reference, specialization=nothing)
    n, width = size(reference)
    ranks = [binomial(i-1,j) for i in 1:n, j in 1:width]
    total = zeros(Int,width)
    nonzero = zeros(Int,width)
    function visit(cols, previous, previous_specialized, first_col)
        for c in first_col:width
            push!(cols,c)
            r=length(cols)
            rows=collect(1:r)
            number=binomial(n,r)
            keep = c < width
            values = similar(previous, keep ? number : 0)
            observed = isnothing(specialization) ? nothing : similar(previous_specialized, keep ? number : 0)
            for i in 1:number
                generic = next_minor(reference,rows,c,previous,ranks)
                total[r] += 1
                nonzero[r] += !iszero(generic)
                keep && (values[i] = generic)
                if !isnothing(specialization)
                    candidate = next_minor(specialization,rows,c,previous_specialized,ranks)
                    if !iszero(generic) && iszero(candidate)
                        return (; rows=copy(rows), columns=copy(cols))
                    end
                    iszero(generic) && !iszero(candidate) && error("formal zero became nonzero")
                    keep && (observed[i] = candidate)
                end
                i<number && next_rows!(rows,n)
            end
            if keep
                obstruction = visit(cols,values,observed,c+1)
                isnothing(obstruction) || return obstruction
            end
            pop!(cols)
        end
        return nothing
    end
    seed = [one(eltype(reference))]
    other = isnothing(specialization) ? nothing : [one(eltype(specialization))]
    obstruction = visit(Int[],seed,other,1)
    return (; total, nonzero, obstruction)
end

"""First failed guard/minor for our sufficient generic open set, or nothing.
Inputs are given as a collection of labelled alphabets and a target alphabet
of the same size. Use integers, rationals or exact Gaussian rationals.
"""
function first_exception(inputs, target)
    m, k = length(inputs), length(target)
    (m,k) in ((2,3),(3,2),(3,3),(4,2)) || throw(ArgumentError("unsupported generic problem"))
    all(length(a)==k for a in inputs) || throw(ArgumentError("unequal alphabet sizes"))
    exact_type = Union{Integer,Rational,Complex{<:Integer},Complex{<:Rational}}
    all(x isa exact_type for a in (inputs...,target) for x in a) ||
        throw(ArgumentError("use integers, rationals or exact Gaussian rationals"))
    nonreal = any(x->x isa Complex, (x for a in (inputs...,target) for x in a))
    T = nonreal ? Complex{Rational{BigInt}} : Rational{BigInt}
    alph = [T.(a) for a in (inputs...,target)]
    roots = vcat(alph...)
    any(iszero,roots) && return "zero labelled root"
    allunique(roots) || return "coincident labelled roots"
    any(a->iszero(sum(a)),alph[1:end-1]) && return "zero input-alphabet sum"
    model = kronecker_alphabets(m,k)
    ref = augmented_rows(model[1:m],model[end])
    specialized = augmented_rows(alph[1:m],alph[end])
    return minor_audit(ref,specialized).obstruction
end

function generic_report(io)
    println(io,"problem\torder\tindexed_minors\tformally_nonzero\tidentically_zero\tcoordinate_only_nonzero")
    for (m,k,label) in ((2,3,"two-cubic"),(3,2,"three-quadratic"),(3,3,"three-cubic"),(4,2,"four-quadratic"))
        alph=kronecker_alphabets(m,k)
        input=alph[1:m]
        alphabet=alph[end]
        rows=problem_rows(input)
        raw=BC.PatternProblem(rows,alphabet,collect(1:m),m,Matrix{UInt64}[],UInt64[])
        package_problem = k==2 ? BC.generic_quadratic(m) : BC.generic_cubic(m)
        BC.coefficient_masks(raw)==BC.coefficient_masks(package_problem) ||
            error("direct labelled-root masks disagree for $label")
        W=augmented_rows(input,alphabet)
        audit=minor_audit(W)
        for r in 1:m+1
            total=binomial(size(W,1),r)*binomial(m+1,r)
            audit.total[r]==total || error("incomplete minor census for $label, order $r")
            println(io,join((label,r,total,audit.nonzero[r],total-audit.nonzero[r],binomial(m,r)),'\t'))
        end
        println(stderr,"$label: $(sum(audit.nonzero)) nonzero of $(sum(audit.total)) indexed minors")
    end
end

# F_307 is used only for determinant comparisons. The affine realization
# theorem remains over C. If x=a+b*sqrt(-3), then sqrt(-3)=2*omega+1 maps to 35.
struct F307 <: Number
    residue::Int
    F307(n::Integer) = new(mod(n,307))
end
Base.zero(::Type{F307}) = F307(0)
Base.one(::Type{F307}) = F307(1)
Base.iszero(x::F307) = x.residue==0
Base.:+(x::F307,y::F307) = F307(x.residue+y.residue)
Base.:-(x::F307,y::F307) = F307(x.residue-y.residue)
Base.:*(x::F307,y::F307) = F307(x.residue*y.residue)
Base.:(==)(x::F307,y::F307) = x.residue==y.residue

reduce307(q::Rational) = F307(mod(numerator(q),307)*invmod(mod(denominator(q),307),307))
reduce307(x::Eis) = reduce307(x.a) + F307(35)*reduce307(x.b)

function modular_report(io)
    println(io,"problem\treduced_rows\tmod307_masks\teisenstein_masks")
    reduce307(CommutingMatrixSpectra.ω)==F307(17) || error("incorrect embedding")
    for (m,label,expected) in ((2,"two-quadripotent",16),(3,"three-quadripotent",2278))
        alphabet=CommutingMatrixSpectra.QUADRIPOTENT
        p=BC.finite_problem(CommutingMatrixSpectra.problem(fill(alphabet,m),alphabet))
        rows=[reduce307.(row) for row in p.rows]
        target=reduce307.(p.target)
        reduced=BC.PatternProblem(rows,target,p.axes,m,Matrix{UInt64}[],p.columns)
        # Independently use every labelled basis over F_307; the reference
        # exact computation uses Q(omega) and the package symmetry action.
        modular=BC.coefficient_masks(reduced)
        exact=BC.coefficient_masks(p)
        modular==exact || error("quadripotent mask families differ for $m inputs")
        length(modular)==expected || error("unexpected number of masks")
        println(io,join((label,length(rows),length(modular),length(exact)),'\t'))
    end
end

function main(args)
    if length(args)==3 && args[1]=="--check"
        parse_root(s) = parse(Rational{BigInt},replace(strip(s),r"(?<!/)/(?!/)"=>"//"))
        parse_set(s) = parse_root.(split(s,','))
        obstruction=first_exception(parse_set.(split(args[2],';')),parse_set(args[3]))
        if isnothing(obstruction)
            println("Inside the specified generic open set.")
        else
            println("Outside the specified generic open set: ",obstruction)
        end
        return
    end
    length(args)==1 || throw(ArgumentError("supply OUTPUT_DIRECTORY or --check 'input1;input2;...' 'target'"))
    out=abspath(only(args))
    mkpath(out)
    open(generic_report,joinpath(out,"generic_minor_counts.tsv"),"w")
    open(modular_report,joinpath(out,"mod307_masks.tsv"),"w")
end

end # module

if abspath(PROGRAM_FILE)==@__FILE__
    SpectralCertificates.main(ARGS)
end
