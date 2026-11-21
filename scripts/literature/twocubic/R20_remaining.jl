# Complete the unsampled items 9, 20, 26 and 32 in R20, Theorem 8.
# Usage from repository root:
# julia --project=. path/to/R20_remaining.jl [path/to/R20_check.jl]
using CommutingMatrixSpectra
import CommutingMatrixSpectra.BasisCounts as BasisCounts
if !isempty(ARGS)
    include(abspath(ARGS[1]))
elseif isfile(joinpath(@__DIR__, "R20_check.jl"))
    include(joinpath(@__DIR__, "R20_check.jl"))
else
    include(joinpath(@__DIR__, "..", "twocubic", "R20_check.jl"))
end

# Exact field element a + b*w, w^2 + w - 1 = 0. The algorithms below
# need only ring operations. Both real embeddings are represented exactly.
struct Golden <: Number
    constant::Rational{Int}
    linear::Rational{Int}
end
Golden(a::Integer) = Golden(a,0)
Base.convert(::Type{Golden},a::Integer) = Golden(a,0)
Base.convert(::Type{Golden},a::Rational) = Golden(a,0)
Base.promote_rule(::Type{Golden},::Type{T}) where {T<:Integer} = Golden
Base.promote_rule(::Type{Golden},::Type{T}) where {T<:Rational} = Golden
Base.zero(::Type{Golden}) = Golden(0,0)
Base.one(::Type{Golden}) = Golden(1,0)
Base.:(==)(x::Golden,y::Golden) = x.constant==y.constant && x.linear==y.linear
Base.hash(x::Golden,h::UInt) = iszero(x.linear) ? hash(x.constant,h) : hash((x.constant,x.linear),h)
Base.:+(x::Golden,y::Golden) = Golden(x.constant+y.constant,x.linear+y.linear)
Base.:-(x::Golden) = Golden(-x.constant,-x.linear)
Base.:-(x::Golden,y::Golden) = x+(-y)
Base.:*(x::Golden,y::Golden) = Golden(x.constant*y.constant+x.linear*y.linear,
                                      x.constant*y.linear+x.linear*y.constant-x.linear*y.linear)

function r20_witness(branch, idx, U, V, S, T, output, mask, valid)
    # Both coefficients are 1 and both reference eigenvalues are 0.
    A=idx==1 ? (U,V,zero(U)) : (V,U,zero(U))
    B=(S,T,zero(S)); z=zero(output)
    @assert any(rec->rec[1]==branch && rec[2]==idx && (rec[3]&mask)==mask,
                clause_masks(A,B,1,1,z,output))
    @assert (targetmask(A,B,1,1,z,output)&mask==mask)==valid
    vals=unique([A[i]+B[j] for i in 1:3 for j in 1:3 if occupied(mask,i,j)])
    @assert valid || length(vals)==3
    if valid
        G=typeof(U); rows=[G[A[i],B[j]] for i in 1:3 for j in 1:3]
        input=BasisCounts.PatternProblem(rows,G[z,output],[1,2],2,Matrix{UInt64}[],UInt64[])
        @assert any(m -> (m & UInt64(mask))==UInt64(mask),BasisCounts.coefficient_masks(input))
    end
    return length(vals)
end

function verify_remaining()
    w=Golden(0,1)
    for idx in 1:2
        m9=idx==1 ? 0x10b : 0x119
        n9=r20_witness(9,idx,1,4,-2,1,1,m9,false)
        println("item 9 i=",idx," mask ",id(m9)," accepted; ",n9," actual levels, claimed {0,1}")
        m20=idx==1 ? 0x113 : 0x11a
        n20=r20_witness(20,idx,1,2,3,2,7,m20,false)
        println("item 20 i=",idx," mask ",id(m20)," accepted; ",n20," actual levels, claimed {0,7}")
        m32=idx==1 ? 0x10a : 0x111
        for x in (w,-1-w)
            @assert x*x+x==1
            n32=r20_witness(32,idx,one(Golden),-x,x,-x*x,x,m32,true)
            @assert n32==2
        end
        @assert r20_witness(32,idx,1,-1,1,-1,1,m32,true)==1
        println("item 32 i=",idx," mask ",id(m32)," both quadratic-field conjugates verified with two levels; scalar-zero subcase verified")
    end
    # If an instance of item 26 existed, V-2T=T-2V=0. Summing these
    # equalities with weights 1 and 2 gives -3V=0, contrary to V!=0.
    println("item 26: (V-2T)+2(T-2V)=-3V precludes a realization over C")
end
if abspath(PROGRAM_FILE)==@__FILE__; verify_remaining(); end
