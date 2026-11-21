# From a checkout of CommutingMatrixSpectra.jl:
# julia --project=. path/to/R20_package.jl
# Pass the original nine labelled rows to the manuscript's independent-row
# masks. No projective or input-root quotient is taken in this check.
using CommutingMatrixSpectra
import CommutingMatrixSpectra.BasisCounts as BC
include(joinpath(@__DIR__, "R20_solve.jl"))
function package_check()
    examples = [((1,-1,0),(0,1,-1),1,-1), ((1,-1,0),(-1,0,1),1,0),
                ((-3,-2,0),(-3,2,0),-6,0), ((-3,-2,0),(-3,-2,0),-6,-3),
                ((-2,-1,0),(-2,-1,0),-3,-2), ((0,2,5),(1,4,-2),2,2),
                ((0,1,2),(0,-1,-2),0,0), ((1,4,9),(6,0,3),-1,4)]
    total = 0
    for (A,B,h,l) in examples
        rows=[Rational{Int}[A[i],B[j]] for i in 1:3 for j in 1:3]
        problem=BC.PatternProblem(rows,unique(Rational{Int}[h,l]),[1,2],2,Matrix{UInt64}[],UInt64[])
        package_masks=BC.coefficient_masks(problem)
        feasible=0
        for m in ESS
            coords,homogeneous_lines=prescribed_coefficients(A,B,m,h,l)
            projective=!isempty(coords) || !isempty(homogeneous_lines)
            package=any(z -> UInt64(m) & z == UInt64(m),package_masks)
            @assert package==projective
            feasible+=projective;total+=1
        end
        println(A," ",B," target ",(h,l)," => ",feasible," feasible exact joint supports / ",length(ESS))
    end
    println(total," support-by-problem comparisons with BasisCounts.coefficient_masks passed")
end
if abspath(PROGRAM_FILE)==@__FILE__;package_check();end
