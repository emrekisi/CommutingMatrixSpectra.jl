# Julia 1.12.1; run with the CommutingMatrixSpectra project active.
using CommutingMatrixSpectra
import CommutingMatrixSpectra.BasisCounts as BC
import CommutingMatrixSpectra: Eis, ω
using CommutingMatrixSpectra.TripotentLC: combinations_
const D=Eis[0,1,ω,ω^2]
const U=Eis(0,1) # i*sqrt(3)
const ROWS=[[Eis(0),Eis(1)],[Eis(1),Eis(0)],[Eis(1),Eis(1)],[Eis(1),ω],[Eis(1),ω^2]]
const P=Eis(1//2,1//2)
const M=Eis(1//2,-1//2)
const t=Eis(1//2,1//6)
const v=Eis(1//2,-1//6)
const j3=U/3
const l=ω
const k=ω^2
const cp=Dict(
4=>[(M,P),(v,t),(P,-1),(j3,-v),(-1,M),(-t,-j3),(-j3,j3),(t,-t),(-v,v)],
5=>[(l,(3-U)/2),(k,(3+U)/2),(1,(-3+U)/2),(k,U),(1,(-3-U)/2),(l,-U),(1,-1),(l,M),(k,P)],
7=>[(M,M),(P,P),(v,-j3),(-t,-v),(j3,t),(-1,-1),(t,j3),(-v,-t),(-j3,v)],
8=>[(l,(-3-U)/2),(k,-U),(1,(3+U)/2),(k,(3-U)/2),(1,U),(l,(-3+U)/2),(1,P),(l,-1),(k,M)],
10=>[((3-U)/2,1),((3+U)/2,l),(U,l),((-3+U)/2,k),(-U,1),((-3-U)/2,k),(M,1),(P,l),(-1,k)],
12=>[(a,b) for a in (1,l,k) for b in (1,l,k)])
# Polynomial coefficient order x, x^3*y, x^2*y^2, x*y^3, y.
const pol=Dict(4=>[-1+U,-2-2U,6,-2+2U,-1-U],5=>[0,6-2U,-18,18+6U,-6-4U],
  8=>[0,6+2U,9+9U,12U,-6+4U],10=>[9+U,12U,-18,-4U,0],12=>[0,4,6,4,0])
function btest(i,x,y)
    # The real sqrt(3)*x/9 in the seventh printed predicate lies in
    # sqrt(3)*Q(i*sqrt(3)); the other summands lie in Q(i*sqrt(3)).
    if i==7
        return iszero(x) && iszero(y)
    end
    sum(a*b for (a,b) in zip(pol[i],(x,x^3*y,x^2*y^2,x*y^3,y)))==0
end
hex(s)=string(s,base=16)
function bcases(io)
    p=BC.PatternProblem(ROWS,D,[1,2],2,Matrix{UInt64}[],UInt64[])
    masks=BC.coefficient_masks(p); @assert maximum(count_ones,masks)==2
    for i in sort(collect(keys(cp)))
        vals=[(convert(Eis,a),convert(Eis,b)) for (a,b) in cp[i]]
        active=[BC.rowmask(j for (j,(x,y)) in enumerate(ROWS) if x*a+y*b in D) for (a,b) in vals]
        common=reduce(&,active); z=BC.rowmask(j for (j,(x,y)) in enumerate(ROWS) if btest(i,x,y))
        @assert all(m->m in masks,active)
        println(io,join(("b"*string(i),hex(common),hex(z),length(vals),length(unique(vals)),join(hex.(active),",")),'\t'))
    end
end
function canon(rows, mask)
    m=length(rows[1]); perms=m==3 ? [(a,b,c) for a in 1:3 for b in 1:3 for c in 1:3 if length(unique((a,b,c)))==3] :
         [(a,b,c,d) for a in 1:4 for b in 1:4 for c in 1:4 for d in 1:4 if length(unique((a,b,c,d)))==4]
    best=typemax(UInt64); positions=Dict(Tuple(v)=>i for (i,v) in enumerate(rows))
    for perm in perms, s in Iterators.product(fill((-1,1),m)...)
        curr=UInt64(0)
        for (j,row) in enumerate(rows)
            iszero(mask&BC.rowbit(j)) && continue
            v=[s[h]*row[perm[h]] for h in 1:m]; v[first(findall(!iszero,v))]<0 && (v .*= -1)
            curr |= BC.rowbit(positions[Tuple(v)])
        end
        best=min(best,curr)
    end
    best
end
const TI=[[1,1,1],[1,1,0],[1,1,-1],[1,0,1],[1,0,0],[1,0,-1],[1,-1,1],[1,-1,0],[1,-1,-1],[0,1,1],[0,1,0],[0,1,-1],[0,0,1]]
const IV=[[1,a,b,c] for a in (1,-1) for b in (1,-1) for c in (1,-1)]
function epoly(i,a,b,c,d)
    i==1 && return a==b==c==d
    i==2 && return b==c==d
    i==3 && return a==b && c==d
    i==5 && return a+b+c==d
    i==6 && return a==b
    i==7 && return -4a+3b+3c+3d-2a*b*c-2a*b*d-2a*c*d+b*c*d==0
    i==8 && return -6a-6b+9c+9d+3a*b*c+3a*b*d-6a*c*d-6b*c*d==0
    i==9 && return a+b+c-d+a*b*c-a*b*d-a*c*d-b*c*d==0
    error(i)
end
function signedcases(io)
    dir=@__DIR__
    catalog=Dict{String,UInt64}()
    for ln in readlines(joinpath(dir,"de_catalog.tsv"))[2:end]
        id,indices=split(ln,'\t')
        rows=startswith(id,"d") ? TI : IV
        catalog[id]=canon(rows,BC.rowmask(parse.(Int,split(indices,','))))
    end
    tprob=BC.PatternProblem(TI,[-1,0,1],[1,2,3],3,Matrix{UInt64}[],UInt64[])
    tmasks=BC.coefficient_masks(tprob)
    for ln in readlines(joinpath(dir,"d_generators.tsv"))[2:end]
        id,expected,indices=split(ln,'\t')
        g=BC.rowmask(parse.(Int,split(indices,',')))
        h=reduce(&,[k for k in tmasks if k&g==g])
        @assert canon(TI,h)==catalog[expected]
        println(io,join((id,expected,hex(g),hex(h)),'\t'))
    end
    oldvalues=Dict{Int,Vector{Vector{Rational{Int}}}}()
    qval(x)=begin
        nums=parse.(Int,split(x,"/"))
        nums[1]//(length(nums)==1 ? 1 : nums[2])
    end
    for ln in readlines(joinpath(dir,"e_values.tsv"))[2:end]
        name,values=split(ln,'\t')
        oldvalues[parse(Int,name[2:end])]=[qval.(split(t,',')) for t in split(values,';')]
    end
    for i in 1:9
        # e4 is the three independent row system in its proof-level classification.
        # Mere inequalities of entire columns cannot exclude a fourth joint row.
        if i==4
            s=BC.rowmask([1,3,5])
        else
            s=BC.rowmask(j for (j,r) in enumerate(IV) if epoly(i,r...))
        end
        ids=sort([k for (k,v) in catalog if startswith(k,"e")&&v==canon(IV,s)])
        @assert length(ids)==1
        if i>=7
            intersection=reduce(&,[BC.rowmask(j for (j,r) in enumerate(IV) if sum(r.*v) in (-1,0,1)) for v in oldvalues[i]])
            match=sort([k for (k,v) in catalog if startswith(k,"e")&&v==canon(IV,intersection)])
            @assert length(match)==1
            println(io,join(("e"*string(i)*"_coeff",only(match),hex(intersection),hex(intersection)),'\t'))
        end
        println(io,join(("e"*string(i),only(ids),hex(s),hex(s)),'\t'))
    end
end
function cubic(io)
    p=BC.generic_cubic(2); masks=BC.coefficient_masks(p)
    n=0
    for sz in (1,2), inds in combinations_(collect(1:9),sz)
        n+=1
        # Generic certificate uses first coordinate varying fastest. Published labels use the second.
        order=[1+div(j-1,3)+3*mod(j-1,3) for j in inds]
        s=BC.rowmask(order); @assert s in masks && reduce(&,[h for h in masks if h&s==s])==s
        a,b=p.rows[first(order)]
        if sz==1
            count=length(p.target)
        else
            c,d=p.rows[last(order)];det=a*d-b*c;@assert det!=0
            count=0
            for x in p.target,y in p.target
                h=(d*x-b*y)//det;k=(a*y-c*x)//det
                (iszero(h)||iszero(k)) && continue
                @assert a*h+b*k==x && c*h+d*k==y
                count+=1
            end
        end
        println(io,join(("a"*string(n),join(inds,","),count),'\t'))
    end
end
function main(out)
    mkpath(out)
    open(joinpath(out,"ks2021_cubic.tsv"),"w") do io
        println(io,"clause\tpublished_lex_rows\tadmissible_assignments"); cubic(io)
    end
    open(joinpath(out,"ks2021_quadripotent.tsv"),"w") do io
        println(io,"clause\tcommon_coefficient_mask\tprinted_polynomial_mask\tprinted_pairs\tunique_pairs\tindividual_masks"); bcases(io)
    end
    open(joinpath(out,"ks2021_signed.tsv"),"w") do io
        println(io,"clause\tmanuscript_orbit\tgenerator_mask\tclosure_mask"); signedcases(io)
    end
end
main(isempty(ARGS) ? (@__DIR__) : abspath(ARGS[1]))
