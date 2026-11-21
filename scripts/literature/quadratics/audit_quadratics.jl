# julia audit_quadratics.jl /path/to/CommutingMatrixSpectra.jl [output-folder]
# Exhaustive labelled actual supports (no permutations or antipodal reduction).
module QuadraticSourceAudit
const ROOT = isempty(ARGS) ? normpath(joinpath(@__DIR__, "..", "..")) : abspath(ARGS[1])
include(joinpath(ROOT, "src", "CommutingMatrixSpectra.jl"))
using .CommutingMatrixSpectra.BasisCounts: PatternProblem, coefficient_masks, rowbit
const Q = Rational{Int}
const OUT = length(ARGS)>1 ? abspath(ARGS[2]) : @__DIR__
mkpath(OUT)
const BIT = [(0,0),(0,1),(1,0),(1,1)]
const INV = [(2x-1,2y-1) for (x,y) in BIT]
const MIX = [(x,2y-1) for (x,y) in BIT]
const TRI = [(x,y) for x in (-1,0,1) for y in (-1,1)]
const TT = [(x,y) for x in (-1,0,1) for y in (-1,0,1)]
const TI = [(x,y) for x in (-1,0,1) for y in (0,1)]
const IT = [(x,y) for x in (0,1) for y in (-1,0,1)]
const A3 = [(1,x,y) for (x,y) in BIT]
const IDE = [0,1]
const INVOL = [-1,1]
inds(m,n) = [j for j=1:n if !iszero(m & (1<<(j-1)))]
hex(m) = uppercase(string(m;base=16))
function family(rows, ys)
    A = reduce(vcat, [permutedims(Q.(collect(x))) for x in rows])
    M = hcat(A,ys); n,d=size(A); pivot=Int[]; r=1
    for col=1:d
        ix=findfirst(i->!iszero(M[i,col]),r:n)
        isnothing(ix) && continue
        i=r+ix-1
        M[[r,i],:]=M[[i,r],:]
        M[r,:] ./= M[r,col]
        for j=1:n
            j==r || (M[j,:] .-= M[j,col].*M[r,:])
        end
        push!(pivot,col);r+=1; r>n && break
    end
    for i=r:n
        iszero(M[i,end]) || return nothing
    end
    free=setdiff(1:d,pivot);point=zeros(Q,d);dirs=zeros(Q,d,length(free))
    for (i,j) in enumerate(pivot)
        point[j]=M[i,end]; dirs[j,:]=-M[i,free]
    end
    for (k,j) in enumerate(free); dirs[j,k]=1; end
    # A finite union of proper hyperplanes cannot cover a complex affine space.
    all(i->!iszero(point[i])||any(!iszero,dirs[i,:]),1:d)||return nothing
    (;point,dirs,dim=length(free),basis=M[1:r-1,:])
end
coords(v) = join([denominator(x)==1 ? string(numerator(x)) : string(numerator(x),"/",denominator(x)) for x in v],",")
function candidate(rows0, y0, c)
    isnothing(c) && return "all"
    all(!iszero,c) && all(sum(x[i]*c[i] for i in eachindex(x))==s for (x,s) in zip(rows0,y0)) ? "yes" : ""
end
signature(s,points) = all(x->x in points,s)
function clauses(D,mask,ij,ys,F,grid)
    S=grid[ij]; hits=String[]
    add(lab,pred=true,c=nothing) = if pred && candidate(S,ys,c)!=""
        push!(hits,lab*(isnothing(c)||F.dim==0 ? "" : "[point]"))
    end
    if D in ("R13.T3.3","R14.C2.5")
        for a in (-1,1),b in (-1,1);add("i1",mask&~6==0,(a,b));end
        for s in (-1,1)
            add("i2",mask&~12==0,(s,-2s));add("i3",mask&~10==0,(-2s,s))
        end
    elseif D=="R13.T3.4" || D=="R13.T3.5"
        for s in (-1,1);add("ii",true,(s,-2s,D=="R13.T3.4" ? 2s : -2s));end
    elseif D=="R13.final-remark"
        # Both statements assert emptiness on the commuting sector.
    elseif D in ("R13.C2.6","R14.C2.3","R16.C2.8")
        for (lab,h,c) in (("a",7,(-1//2,-1//2)),("b",14,(1//2,1//2)),("c",11,(-1//2,1//2)),("d",13,(1//2,-1//2)))
            printed=D=="R16.C2.8" ? Dict("a"=>"1b","b"=>"1c","c"=>"1a","d"=>"1d")[lab] : lab
            add(printed, D=="R16.C2.8" ? mask==h : mask&~h==0, c)
        end
    elseif D=="R14.C2.4" || D=="R16.C2.9"
        # Neither source lists a positive commuting case.
    elseif D=="R14.C2.2"
        for (lab,s,c) in (("i1",(6,7),(1,1)),("i2",(12,13),(1,-1)),("i3",(10,11),(-1,1)))
            add(lab,mask in s,c)
        end
    elseif D=="R16.C2.4"
        for (lab,m,c) in (("1a",6,(1,1)),("1b",11,(-1,1)),("1c",7,(1,1)),("1d",13,(1,-1)))
            add(lab,mask==m,c)
        end
    elseif D=="R16.C2.5"
        for a=(-1,1),b=(-1,1);add("1",mask==6,(a,b));end
    elseif D=="R16.C2.6"
        for (lab,m,c) in (("1a",9,(2,-1)),("1b",9,(1,-1)),("1c",6,(2,1)),("1d",6,(1,1)))
            add(lab,mask==m,c)
        end
    elseif D=="R16.C2.7"
        for s in (-1,1)
            for (lab,m,c) in (("1a",9,(2s,-s)),("1b",6,(2s,s)),("1c",11,(2s,-s)),("1d",7,(2s,s)))
                add(lab,mask==m,c)
            end
        end
    elseif D=="R15.T2.4"
        for s in (-1,1)
            function same(rows); Set(S)==Set(rows);end
            add("1",same([(-1,s),(0,s)]),(1,s))
            add("2",same([(1,-s),(0,s)])||same([(1,-s),(0,s),(-1,s)]),(1,s))
            add("3",same([(1,s),(0,s)]),(-1,s))
            add("4",same([(-1,-s),(0,s)])||same([(-1,-s),(0,s),(1,s)]),(-1,s))
            add("5",same([(-1,-s),(0,s)]),(-2,s))
            add("6",same([(1,-s),(0,s)]),(2,s))
        end
        for (lab,x,y) in (("7",-1,1),("8",-1,-1),("9",1,1),("10",1,-1))
            add(lab,S==[(x,y)])
        end
        if length(S)==2 && all(t->!iszero(first(t)),S) && length(unique(s[1] for s in S))==2 && length(unique(s[1]*s[2] for s in S))==1
            # Here a+sign*b=0 over C. The printed modulus/product-sign
            # condition recovers the real line only under the intended block sign.
            add("11[intended real slice]")
        end
    elseif D=="R15.T2.5"
        add("1",any(t->iszero(first(t)),S))
        add("2[negative eigenspace sign]",all(t->!iszero(first(t)),S))
    elseif D=="R15.T2.1"
        add("commuting slice",all(t->t[1]==t[2],S))
    elseif D=="R15.T2.2"
        add("ker(Q-I)=0",all(t->t[2]==-t[1],S))
        add("ker(Q+I)=0",all(t->t[2]==t[1],S))
    elseif startswith(D,"R15.Table2.")
        add("support equation[problem index]")
    elseif D=="R15.Rem2.6"
        add("14[method remark]")
    end
    join(sort(unique(hits)),";")
end
both_essential(S)=all(i->length(unique(t[i] for t in S))==2,1:2)
different(S)=any(t->t[1]!=t[2],S)
independent_invol(S)=different(S)&&any(t->t[1]!=-t[2],S)
nonzero_inputs(S)=all(i->any(t->!iszero(t[i]),S),1:2)
const domains=[
 ("R13.C2.6",INV,IDE,independent_invol),("R13.T3.3",BIT,INVOL,S->true),
 ("R13.T3.4",A3,INVOL,S->any(t->t[2]>t[3],S)&&all(t->t[2]>=t[3],S)),
 ("R13.T3.5",A3,INVOL,S->all(t->t[2]*t[3]==0,S)),
 ("R13.final-remark",A3,INVOL,S->true),
 ("R14.C2.2",BIT,IDE,S->different(S)&&nonzero_inputs(S)),
 ("R14.C2.3",INV,IDE,independent_invol),("R14.C2.4",INV,INVOL,independent_invol),
 ("R14.C2.5",BIT,INVOL,S->true),("R15.T2.1",BIT,[0],nonzero_inputs),
 ("R15.T2.2",IT,[0],nonzero_inputs),("R15.T2.4",TRI,IDE,nonzero_inputs),
 ("R15.T2.5",TRI,INVOL,nonzero_inputs),
 ("R15.Table2.01",TRI,IDE,S->true),("R15.Table2.02",TT,IDE,S->true),
 ("R15.Table2.05",BIT,[0],S->true),("R15.Table2.06",IT,[0],S->true),
 ("R15.Table2.07",TT,[0],S->true),("R15.Table2.08",INV,[0],S->true),
 ("R15.Table2.13",TRI,INVOL,S->true),("R15.Table2.14",IT,INVOL,S->true),
 ("R15.Table2.16",TT,INVOL,S->true),("R15.Table2.18",TT,[-1,0,1],S->true),
 ("R15.Table2.19",INV,[-1,0,1],S->true),("R15.Table2.20",TI,[-1,0,1],S->true),
("R15.Rem2.6",IT,INVOL,nonzero_inputs),
 ("R16.C2.4",BIT,IDE,S->different(S)&&both_essential(S)),
 ("R16.C2.5",BIT,INVOL,S->different(S)&&both_essential(S)),
 ("R16.C2.6",MIX,IDE,both_essential),("R16.C2.7",MIX,INVOL,both_essential),
 ("R16.C2.8",INV,IDE,S->both_essential(S)&&different(S)),("R16.C2.9",INV,INVOL,different)]
function enumerate_families(io,fo)
    println(io,"domain\tsupport_hex\trows\ttarget_tuple\trref_coefficients_and_rhs\tfree_dimension\tprinted_counterpart")
    println(fo,"domain\tadmissible_supports\tfeasible_supports\tsupport_target_families\tpositive_dimension\tno_printed_clause\tpartial_or_typographic")
    for (D,grid,T,pred) in domains
        width=length(first(grid)); problem=PatternProblem([collect(row) for row in grid],T,collect(1:width),width,Matrix{UInt64}[],UInt64[])
        # coefficient_masks omits an unconstrained always-zero row on its empty seed;
        # the explicit rank-zero case below covers the singleton zero input row.
        coeff=coefficient_masks(problem)
        feasible=Set{Int}(); counted=affine=missing=partial=allowed=0
        for mask in 1:(1<<length(grid))-1
            ij=inds(mask,length(grid));S=grid[ij];pred(S)||continue; allowed+=1
            before=counted
            for y in Iterators.product(ntuple(_->T,length(S))...)
                ys=collect(y);F=family(S,ys);isnothing(F)&&continue
                if D in ("R15.T2.1","R15.T2.2")  # normalize the first homogeneous coefficient to one
                    S0=vcat(S,[ntuple(j->j==1 ? 1 : 0,width)])
                    F=family(S0,vcat(ys,1));isnothing(F)&&continue
                end
                push!(feasible,mask);counted+=1;affine+=(F.dim>0)
                lab=clauses(D,mask,ij,ys,F,grid)
                missing+=isempty(lab);partial+=occursin("[point]",lab)||occursin("slice]",lab)||occursin("sign]",lab)
                eq=join((coords(row) for row in eachrow(F.basis)),";")
                println(io,join((D,hex(mask),join([join(x,",") for x in S],";"),join(y,","),eq,F.dim,lab),'\t'))
            end
            package_ok=any(x->(UInt64(mask)&x)==UInt64(mask),coeff) || (0 in T && all(x->all(iszero,x),S))
            @assert package_ok==(counted>before) (D,mask)
        end
        println(fo,join((D,allowed,length(feasible),counted,affine,missing,partial),'\t'))
    end
end
function parametric()
    partition=Dict(6=>"i.a",7=>"i.a",12=>"i.b12",13=>"i.b12",10=>"i.b21",11=>"i.b21",14=>"i.c",15=>"i.c")
    comparisons=0; structural=0
    for m=1:15
        S=BIT[inds(m,4)]
        if nonzero_inputs(S)&&different(S)
            @assert haskey(partition,m)
            for b=-2:2,x=(-2,-1,1,2),y=(-2,-1,1,2),l=-2:2,u=l:2
                f(s)=(s-l)*(s-u); vals=[b+i*x+j*y for (i,j) in S]
                actual=all(v->iszero(f(v)),vals);tag=partition[m]
                branch = if tag=="i.a"
                    f(b+x)==f(b+y)==0 && (m==6 || f(b)==0)
                elseif tag=="i.b12" || tag=="i.b21"
                    h,k=tag=="i.b12" ? (x,y) : (y,x)
                    2h+k+2b==l+u && f(b+h)==0 && ((0,0) ∉ S || f(b)==0)
                else
                    f(b+x)==f(b+y)==0 && all(f(b)*(i+j-1)==2x*y*i*j for (i,j) in S)
                end
                @assert actual==branch (m,x,y,b,l,u);comparisons+=1
            end
        end
        both_essential(S)||continue
        # Enumerate all two-colour assignments as names X/Y. An edge with
        # either input difference nonzero must receive different target values.
        colourings=[c for c in Iterators.product(ntuple(_->0:1,length(S))...) if
          all(i==j || sum(S[i][k]!=S[j][k] for k=1:2)!=1 || c[i]!=c[j] for i in eachindex(S),j in eachindex(S))]
        # On four rows additive output obeys the parallelogram identity,
        # excluding the last checkerboard. Opposite-pair rows need no edge constraint.
        if m==15; @assert all(c->c[1]+c[4]!=c[2]+c[3],colourings)
        else; @assert length(colourings)==(count_ones(m)==2 ? 4 : 2);structural+=1;end
    end
    for a in (-2,-1,0,1,2),b in (-2,-1,0,1,2),d in (-2,-1,0,1,2),e in (-2,-1,0,1,2)
        (a!=b&&d!=e)||continue
        for (m,inc1,inc2,cx,cy) in ((11,1,-1,a*d+b*e-2d*b,d*b-a*e),(7,1,1,a*e+d*b-2b*e,b*e-a*d),
            (14,-1,-1,a*e+d*b-2a*d,a*d-b*e),(13,-1,1,a*d+b*e-2a*e,a*e-d*b))
            for u=-2:2,v=-2:2
                u==v&&continue
                t=inc1*(u-v)//(a-b);s=inc2*(u-v)//(d-e)
                # R16.2.3 prescribed ordering of the y-coloured row
                yrow=Dict(11=>(0,1),7=>(0,0),14=>(1,1),13=>(1,0))[m]
                good=all(((i,j),)->t*(i==1 ? a : b)+s*(j==1 ? d : e)==((i,j)==yrow ? v : u),BIT[inds(m,4)])
                @assert good==(cx*u+cy*v==0)
            end
        end
    end
    @assert structural==6
    return comparisons
end
function cycles()
    for h=1:16
        # cyclotomic indices 0:h-1 and a separate zero symbol h; no floating point
        neg(i) = i==h ? h : iseven(h) ? mod(i+h÷2,h) : -1
        valid=[(i,j) for i=0:h for j=0:h if i!=j && i!=neg(j)]
        @assert length(valid)==2h+h*(h-1-iseven(h))
        @assert count(x->x[1]==h,valid)==h
        @assert count(x->x[2]==h,valid)==h
    end
end
function witnesses()
    x=[(1,0),(0,1)];@assert [3-2u-4v for (u,v) in x]==[1,-1]
    @assert all(t->t!=0,(3,-2,-4))
    @assert [3-2u-2v for (u,v) in [(1,0),(1,1)]]==[1,-1]
    @assert [1+u-2v for (u,v) in [(0,0),(1,0)]]==[1,2]
    @assert [1+u-v for (u,v) in [(0,0),(1,0)]]==[1,2]
    @assert (3-2)^2==1  # P1=P2=I
    X=[(1,1),(1,-1),(-1,1)]
    @assert [(u+v)//2 for (u,v) in X]==[1,0,0]
    @assert length(unique(v for (u,v) in X if u==1))==2
    for p in (-1,1)
        @assert p-p==0 && (2p-p)^2==1
        @assert im*p + im*(-p)==0 # printed product c1*c2=-1, yet Q=-P
    end
end
open(joinpath(OUT,"quadratic_families.tsv"),"w") do io
 open(joinpath(OUT,"quadratic_counts.tsv"),"w") do fo
    enumerate_families(io,fo)
 end
end
checks=parametric();cycles();witnesses()
println("Exact family enumeration agrees with package coefficient_masks; generalized-quadratic checks = ",checks,"; all four three-corner consistency conditions verified on a separate small rational grid; symbolic scope/argument in notes. Root-of-unity parity counts checked for k=2:17; diagonal witnesses passed.")
end # module
