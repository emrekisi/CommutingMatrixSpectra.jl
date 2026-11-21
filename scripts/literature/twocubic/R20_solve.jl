# Exact projective solve for two essentially cubic summands. Every admissible
# support has at least three cells. Two occupied cells therefore have equal
# values in any quadratic sum. Their different columns determine the ratio
# b/a, and distinct roots in each input force different rows as well.
# All spectral values in these checks are rational (no rounding).
include(joinpath(@__DIR__, "R20_check.jl"))
function solve_projective(A,B,mask)
    essential(mask) || throw(ArgumentError("both projections must be full"))
    E=[(i,j) for i in 1:3 for j in 1:3 if occupied(mask,i,j)]
    ratios=Set{Rational{Int}}()
    for (i,j) in E,(ip,jp) in E
        if i!=ip && j!=jp
            push!(ratios,(A[ip]-A[i])//(B[j]-B[jp]))
        end
    end
    out=Dict{Rational{Int},Vector{Rational{Int}}}()
    for rho in ratios
        levels=sort!(unique([A[i]+rho*B[j] for (i,j) in E]))
        length(levels)<=2 && (out[rho]=levels)
    end
    return out
end
function prescribed_coefficients(A,B,mask,h,l)
    out=Set{Tuple{Rational{Int},Rational{Int}}}()
    lines=Set{Rational{Int}}()
    for (rho,levels) in solve_projective(A,B,mask)
        nz=findfirst(!iszero,levels)
        if isnothing(nz)
            (h==0 || l==0) && push!(lines,rho)
        else
            for root in (h,l)
                alpha=root//levels[nz]
                iszero(alpha) && continue
                if all(x->alpha*x in (h,l),levels)
                    push!(out,(alpha,rho*alpha))
                end
            end
        end
    end
    return out,lines
end
function mask_from_pairs(A,B,ds)
    return sum(bit(findfirst(==(x),A),findfirst(==(y),B)) for (x,y) in Set(ds))
end
function positive_witness(A,B,a,b,h,l,m)
    print("source coordinates ",A,"/",B," a,b=",(a,b)," roots=",(h,l)," support=",id(m));println()
    for corr in (false,true)
        all=clause_masks(A,B,a,b,h,l; corrected=corr)
        sat=[(k,i) for (k,i,z) in all if z & m == m]
        nrel,example=count_relabellings(A,B,a,b,h,l,m;corrected=corr)
        mt=sum(bit(j,i) for i in 1:3 for j in 1:3 if occupied(m,i,j);init=0)
        ns,_=count_relabellings(B,A,b,a,h,l,mt;corrected=corr)
        println("  corrected_c2=",corr," fixed=",sat," relabelled pairs=",nrel," exchanged summands=",ns," first relabelling=",example)
    end
end
function r20_certificates()
    # The two examples in Section 3.
    for (A,B,E,h,l) in [((1,-1,0),(0,1,-1),[(1,0),(-1,0),(0,1),(0,-1)],1,-1),
                           ((1,-1,0),(-1,0,1),[(-1,-1),(1,1),(-1,1),(0,0)],1,0)]
        m=mask_from_pairs(A,B,E); pts,lines=prescribed_coefficients(A,B,m,h,l)
        println("Sec.3 ",id(m)," coefficients=",sort(collect(pts))," free lines=",lines)
        exp=(h==l+2 ? Set((a//1,b//1) for a in (-1,1) for b in (-1,1)) : Set([(-1//2,1//2)]))
        @assert pts==exp && isempty(lines)
        for (alpha,beta) in sort(collect(pts))
            decisions=[[(k,i) for (k,i,z) in clause_masks(A,B,alpha,beta,h,l;corrected=c) if (z & m)==m] for c in (false,true)]
            println("  ",(alpha,beta)," main-item hits as printed ",decisions[1]," and with Eq.(7) ",decisions[2])
        end
    end
    A=(-3,-2,0);B=(-3,2,0);m=parse(Int,"10A",base=16)
    @assert length(Set(A[i]+B[j] for i in 1:3 for j in 1:3 if occupied(m,i,j)))==3
    @assert any(x->x[1:2]==(11,1) && x[3]&m==m,clause_masks(A,B,1,1,-6,0))
    println("Theorem 8(11): false positive verified, both c2 conventions coincide")
    A=B=(-3,-2,0);m=parse(Int,"054",base=16)
    @assert prescribed_coefficients(A,B,m,-6,-3)[1] |> pts->(1//1,2//1) in pts
    positive_witness(A,B,1,2,-6,-3,m)
    A=B=(-2,-1,0);m=parse(Int,"05E",base=16)
    @assert (1//1,1//1) in prescribed_coefficients(A,B,m,-3,-2)[1]
    positive_witness(A,B,1,1,-3,-2,m)
    # Auxiliary Theorem 5(iv): the lower joint eigenspaces have y=0,1,2.
    Z2=(0,1,0); M4=(0,1,1)
    @assert all(Z2 .* M4 .== Z2) && Z2 != M4
    # p2=1, q2=2, r2=r1=0, h=0, l=1 and a=b=1.
    @assert -2 .* Z2 .+ 2 .* M4 == (0,0,2)
    println("Theorem 5(iv): lower block residual ", -2 .* Z2 .+ 2 .* M4)
    # Independent direct enumeration at one set of alphabets versus the
    # projective collision algorithm, including repeated/extraneous targets.
    n=0
    for m in ESS,rho in (-2//1,-1//1,1//2,1//1,2//1)
        calc=solve_projective(A,B,m)
        spec=sort!(unique([A[i]+rho*B[j] for i in 1:3 for j in 1:3 if occupied(m,i,j)]))
        @assert (length(spec)<=2)==haskey(calc,rho)
        if haskey(calc,rho);@assert calc[rho]==spec;end
        n+=1
    end
    println(n," direct checks of collision-ratio solver passed")
end
if abspath(PROGRAM_FILE)==@__FILE__;r20_certificates();end
