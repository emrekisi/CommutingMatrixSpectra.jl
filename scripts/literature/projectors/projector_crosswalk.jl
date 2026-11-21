# julia --project=. projector_crosswalk.jl [path/to/incidences.tsv]
# This script runs with the package at revision 064e498 or later.
using CommutingMatrixSpectra
const BC = CommutingMatrixSpectra.BasisCounts
include("projector_predicates.jl")
const output_file = isempty(ARGS) ? nothing : first(ARGS)
function supports(rows)
    ((mask, rows[findall(i->!iszero(mask & (1<<(i-1))),eachindex(rows))])
        for mask in 1:(1<<length(rows))-1)
end
function full_rank_pairs(R, target)
    T=eltype(first(R))
    for i in eachindex(R), j in i+1:length(R)
        B=BC.basis_matrix(R,[i,j])
        d=BC.minor_det(B)
        iszero(d) && continue
        found=Tuple{T,T}[]
        for u in target,v in target
            a=(u*B[2,2]-v*B[1,2])/d
            b=(B[1,1]*v-B[2,1]*u)/d
            if !iszero(a) && !iszero(b) && all(r->(a*r[1]+b*r[2]) in target,R)
                push!(found,(a,b))
            end
        end
        return found
    end
    nothing
end
fm(x::Rational) = denominator(x)==1 ? string(numerator(x)) : string(numerator(x),"/",denominator(x))
fm(x::Eis) = iszero(x.b) ? fm(x.a) : string("(",fm(x.a),",",fm(x.b),"*sqrt(-3))")
rowstr(R) = join(("("*join(fm.(r),",")*")" for r in R)," ")
function incidence(io,paper,theorem,tag,R,coef,labels)
    isnothing(io) || println(io,join((paper,theorem,tag,rowstr(R),
        join(fm.(coef),","),isempty(labels) ? "UNCOVERED" : join(labels,"|")),'\t'))
end
function census(io,paper,theorem,rows,target,check; distinct=false)
    count=0; eligible=0; feasible=0; missing=0; stats=Dict{String,Int}()
    for (mask,R) in supports(rows)
        all(j->any(r->!iszero(r[j]),R),1:2) || continue
        distinct && !any(r->r[1]!=r[2],R) && continue
        candidates=full_rank_pairs(R,target)
        isnothing(candidates) && continue
        eligible+=1
        !isempty(candidates) && (feasible+=1)
        for coef in candidates
            labels=check(R,coef)
            count+=1; isempty(labels) && (missing+=1)
            for k in labels;stats[k]=get(stats,k,0)+1;end
            incidence(io,paper,theorem,string(mask;base=16),R,coef,labels)
        end
    end
    statstr=join(["$k=$(stats[k])" for k in sort!(collect(keys(stats)))],",")
    println("$paper $theorem full-rank supports=$eligible feasible=$feasible incidences=$count uncovered=$missing $statstr")
    (eligible,feasible,count,missing)
end

# The 15 labelled nonzero quadripotent rows fall into five U3-orbits, with
# at most one representative needed per occupied direction. Both the target
# and each predicate above are unchanged by simultaneous U3 scaling of a row.
const directions = [Eis[1,0],Eis[0,1],Eis[1,1],Eis[1,ω],Eis[1,ω^2]]
grid(A,B)=[eltype(A)[x,y] for x in A for y in B]
include("projector_lines.jl")
include("projector_checks.jl")

function certificates()
    E = Eis[1 0;0 1]
    H = Eis[1 ω-1;0 ω]; L=(1+ω)*E-H
    star(A) = permutedims(map(z->Eis(z.a,-z.b),A))
    @assert H^3==L^3==E
    K=H*star(H)-star(H)*H
    @assert K[1,1]==3 && !iszero(K)
    @assert isempty(hgp([Eis[1,1],Eis[1,ω]],(1+ω,Eis(-1)); normal=false))
    @assert hgp([Eis[1,1],Eis[1,ω]],(1+ω,Eis(-1)))==["vi"]
    @assert isempty(sarduvan([Q[1,1]],(3,-2),25))
    @assert isempty(deng_pair([Q[1,0],Q[0,1]],(1,1),23))
    @assert deng_pair([Q[1,0],Q[0,1]],(1,1),22)==["ii"]
    println("Explicit witnesses: R08 Thm 3(vi) nonsingular, nonnormal, commutator (1,1)=3; R09 Thm 2.5(a) equality; R11 Thm 2.3 disjoint sum.")
    # The R06 correction concerns noncommuting matrices; verify directly.
    P=Q[1 0;0 0]; Q1=Q[1//2 1//2;1//2 1//2]; Q2=Q[1 1;0 0]
    @assert P^2==P && Q1^2==Q1 && Q2^2==Q2
    @assert P*Q1!=Q1*P && 2*(P-Q1)^3==P-Q1 # (sqrt(2)(P-Q1))^3=sqrt(2)(P-Q1)
    @assert P*Q2!=Q2*P && (3P-2Q2)^3==3P-2Q2
    println("R06 c1,c2 noncommuting examples checked by direct powers.")
end
function main(io)
    isnothing(io) || println(io,"source\ttheorem\tsupport_hex\tsupport_rows\tcoefficients\tprinted_clauses")
    idrows=[Q[0,1],Q[1,0],Q[1,1]]
    for src in [:R03,:R06]
        @assert census(io,src,"T1",idrows,TRI,(r,c)->two_idem_trip(r,c,src))[4] == 0
    end
    @assert census(io,:R08,"T3-normal",directions,QP4,(r,c)->hgp(r,c))[4]==0
    # Nonzero rank one for a common binary column is treated symbolically in the table.
    for (n,rows,target) in ((21,grid(SGN,SGN),TRI),(22,grid(SGN,SGN),BIN),
                            (23,grid(TRI,TRI),SGN),(24,grid(SGN,SGN),SGN),
                            (25,grid(BIN,BIN),SGN))
        @assert census(io,:R09,"T2.$(n%10)",rows,target,(r,c)->sarduvan(r,c,n))[4]==0
    end
    for n in (22,23)
        cens=census(io,:R11,"T2.$(n%10)",idrows,BIN,(r,c)->deng_pair(r,c,n))
        @assert cens[4]==(n==22 ? 0 : 1)
    end
    affine_pairs(io)
    all_triples(io)
    all_triples(io;degenerate=true)
    certificates()
    finite_reverse()
    independent_three()
end
if isnothing(output_file)
    main(nothing)
else
    open(main,output_file,"w")
end
