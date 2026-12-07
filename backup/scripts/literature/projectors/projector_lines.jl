# Exact one-parameter membership over C. A set is finite roots(p) or its
# complement. Square-free gcd/lcm suffice; no numerical root-finding is used.
struct Uni <: Number
    c::Vector{Q} # ascending coefficients, [] denotes zero
    function Uni(v::Vector{Q})
        w=copy(v)
        while !isempty(w) && iszero(last(w)); pop!(w);end
        new(w)
    end
end
Uni(x::Union{Integer,Rational})=Uni(Q[x])
Base.convert(::Type{Uni},x::Union{Integer,Rational})=Uni(x)
Base.promote_rule(::Type{Uni},::Type{T}) where T<:Union{Integer,Rational} = Uni
Base.:(==)(x::Uni,y::Uni)=x.c==y.c
Base.iszero(x::Uni)=isempty(x.c)
Base.isone(x::Uni)=x.c==Q[1]
Base.zero(::Type{Uni})=Uni(0)
Base.one(::Type{Uni})=Uni(1)
Base.:-(x::Uni)=Uni(-x.c)
coeff(x::Uni,i)=i<=length(x.c) ? x.c[i] : 0//1
Base.:+(x::Uni,y::Uni)=Uni(Q[coeff(x,i)+coeff(y,i) for i in 1:max(length(x.c),length(y.c))])
Base.:-(x::Uni,y::Uni)=x+(-y)
function Base.:*(x::Uni,y::Uni)
    (iszero(x) || iszero(y)) && return Uni(0)
    a=zeros(Q,length(x.c)+length(y.c)-1)
    for i in eachindex(x.c),j in eachindex(y.c); a[i+j-1]+=x.c[i]*y.c[j];end
    Uni(a)
end
function divrem1(x,y)
    iszero(y) && error("zero polynomial divisor")
    q=Uni(0)
    while !iszero(x) && length(x.c)>=length(y.c)
        v=zeros(Q,length(x.c)-length(y.c)+1);v[end]=x.c[end]/y.c[end]
        q=q+Uni(v);x=x-Uni(v)*y
    end
    q,x
end
monic(x)=iszero(x) ? x : Uni(x.c./x.c[end])
function gcd1(x,y)
    while !iszero(y); x,y=y,last(divrem1(x,y));end
    monic(x)
end
quot(x,y)=first(divrem1(x,y))
lcm1(x,y)=monic(quot(x,gcd1(x,y))*y)
function squarefree(x)
    iszero(x) && error("zero polynomial has infinite zeros")
    derivative=Uni(Q[(i-1)*x.c[i] for i in 2:length(x.c)])
    monic(quot(x,gcd1(x,derivative)))
end
function fm(x::Uni)
    isempty(x.c) && return "0"
    parts=String[]
    for i in eachindex(x.c)
        v=x.c[i];iszero(v) && continue
        ab=abs(v)
        mag=i==1 ? fm(ab) : (ab==1 ? "" : fm(ab)*"*")*(i==2 ? "t" : "t^$(i-1)")
        push!(parts,(v<0 ? "-" : isempty(parts) ? "" : "+")*mag)
    end
    join(parts)
end
struct LineSet
    cofinite::Bool
    boundary::Uni
end
emptyset()=LineSet(false,Uni(1))
empty(s::LineSet)=!s.cofinite && isone(s.boundary)
invert(s::LineSet)=LineSet(!s.cofinite,s.boundary)
function joinsets(x,y)
    if x.cofinite && y.cofinite
        LineSet(true,gcd1(x.boundary,y.boundary))
    elseif !x.cofinite && !y.cofinite
        LineSet(false,lcm1(x.boundary,y.boundary))
    else
        a,b=x.cofinite ? (x,y) : (y,x)
        LineSet(true,quot(a.boundary,gcd1(a.boundary,b.boundary)))
    end
end
intersectsets(x,y)=invert(joinsets(invert(x),invert(y)))
function locus(eqs,ineqs)
    any(iszero,ineqs) && return emptyset()
    g=foldl(gcd1,eqs;init=Uni(0))
    excluded=foldl(lcm1,(squarefree(z) for z in ineqs);init=Uni(1))
    if iszero(g)
        return LineSet(true,excluded)
    end
    g=squarefree(g)
    LineSet(false,quot(g,gcd1(g,excluded)))
end
describe(v::LineSet)=(v.cofinite ? "nonzeros(" : "zeros(")*fm(v.boundary)*")"

function assigned_basis(R)
    for r in (3,2)
        choices=CommutingMatrixSpectra.TripotentLC.combinations_(collect(1:3),r)
        for ii in CommutingMatrixSpectra.TripotentLC.combinations_(collect(eachindex(R)),r)
            B=BC.basis_matrix(R,ii)
            for piv in choices
                d=BC.minor_det(B[:,piv])
                !iszero(d) && return B,piv,d
            end
        end
    end
    error("three distinct nonzero binary columns have rank at least two")
end
function cramer(B,piv,d,values,freeval)
    free=setdiff(1:3,piv)
    rhs=collect(values)
    if !isempty(free); rhs-=B[:,only(free)]*freeval;end
    out=fill(freeval,3)
    for (i,j) in enumerate(piv)
        A=B[:,piv]; A[:,i]=rhs
        out[j]=BC.minor_det(A)/d
    end
    out
end
function all_triples(io; degenerate=false)
    # Omit row 000: it is automatically satisfied by the idempotency target
    # and by every polynomial matrix identity and does not change source labels.
    rows=[Q[x,y,z] for x in 0:1 for y in 0:1 for z in 0:1 if x+y+z>0]
    npoint=0; nline=0; missingpoint=0; missingline=0; eligible=0
    statpoints=zeros(Int,15);statlines=zeros(Int,15)
    firstwitness=nothing
    nplane=degenerate ? rank_one_triple(io,0,Vector{Q}[]) : 0
    for (mask,R) in supports(rows)
        distinct_nonzero=all(j->any(row->!iszero(row[j]),R),1:3) &&
            all(ij->any(row->row[ij[1]]!=row[ij[2]],R),[(1,2),(1,3),(2,3)])
        degenerate==distinct_nonzero && continue
        eligible+=1
        if length(R)==1
            nplane+=rank_one_triple(io,mask,R)
            continue
        end
        B,piv,d=assigned_basis(R)
        for rhs in Iterators.product(ntuple(_->BIN,length(piv))...)
            c0=cramer(B,piv,d,rhs,0//1)
            all(row->sum(row.*c0) in BIN,R) || continue
            if length(piv)==3
                any(iszero,c0) && continue
                labels=String[]
                for k in 1:15
                    E,N=deng_triple(k,c0...,R)
                    if all(iszero,E) && !any(iszero,N)
                        statpoints[k]+=1;push!(labels,string(k))
                    end
                end
                incidence(io,:R11,"T2.4",string(mask;base=16),R,c0,labels)
                npoint+=1
                if isempty(labels)
                    missingpoint+=1
                    isnothing(firstwitness) && (firstwitness=(R,c0))
                end
            else
                c1=cramer(B,piv,d,rhs,1//1)
                C=[Uni(Q[c0[i], c1[i]-c0[i]]) for i in 1:3]
                @assert all(row->iszero(sum(row.*(c1-c0))),R)
                admissible=locus(Uni[],C); empty(admissible) && continue
                covered=emptyset();labels=String[]
                for k in 1:15
                    e,n=deng_triple(k,C...,R)
                    part=locus(e,n)
                    if !empty(part)
                        statlines[k]+=1
                        push!(labels,"$k:"*describe(part));covered=joinsets(covered,part)
                    end
                end
                missing=intersectsets(admissible,invert(covered))
                if !empty(missing)
                    push!(labels,"UNCOVERED:"*describe(missing));missingline+=1
                end
                incidence(io,:R11,degenerate ? "T2.4-degenerate-affine" : "T2.4-affine",string(mask;base=16),R,C,labels)
                nline+=1
            end
        end
    end
    if degenerate
        println("R11 T2.4 supplementary repeated/zero columns: nonempty eligible supports=$eligible plus all-zero, rank-two fibres=$nline (some uncovered on $missingline), rank-zero/one symbolic loci=$nplane")
        return
    end
    println("R11 T2.4 distinct nonzero binary columns; 000 optional; eligible=$eligible full-rank true incidences=$npoint missed=$missingpoint; true affine fibres=$nline with a nonempty uncovered subset=$missingline")
    println("R11 T2.4 clause matches (full-rank incidence / affine fibre present): ",join(["$k:$(statpoints[k])/$(statlines[k])" for k in 1:15],", "))
    isnothing(firstwitness)||println("A missed R11 T2.4 full-rank point: ",firstwitness)
end

# On rank-one supports the nonzero row supplies a+b, a or b; the other
# coefficient remains a free complex parameter. Evaluate the printed guards
# on that line and preserve isolated points at which clauses overlap.
function affine_pairs(io)
    function showfamily(src,th,R,c,branches)
        disc=locus(Uni[],c); empty(disc) && return 0
        out=String[]; covered=emptyset()
        for (label,E,N) in branches
            # E,N contain exact univariate polynomials (zero constants allowed).
            part=locus(E,vcat(collect(c),N))
            if !empty(part)
                push!(out,label*":"*describe(part))
                covered=joinsets(covered,part)
            end
        end
        missed=intersectsets(disc,invert(covered))
        !empty(missed) && push!(out,"UNCOVERED:"*describe(missed))
        incidence(io,src,th,"affine",R,c,out)
        1
    end
    t=Uni(Q[0,1]); families=0
    for s in TRI
        a=t;b=s-a;R=[Q[1,1]]
        # On equality, (a1),(a3),(a4),(a5),(a6),(a8) retain isolated pairs.
        fixed=[("a1",(2,-1)),("a3",(1,-1)),("a4",(1,-2)),
               ("a5",(-1,2)),("a6",(-1,1)),("a8",(-2,1))]
        br=[(k,Uni[a-x,b-y],Uni[]) for (k,(x,y)) in fixed]
        push!(br,("a9",Uni[],Uni[]))
        families+=showfamily(:R06,"T-equality",R,(a,b),br)
    end
    for s in SGN
        a=t;b=s-a;R=[Q[1,1]]
        br=[(lab,Uni[a-A,b-B],Uni[]) for (lab,(A,B)) in
            [("a2",(1,-2)),("a2",(-1,2)),("a3",(2,-1)),("a3",(-2,1))]]
        families+=showfamily(:R09,"T2.5-equality",R,(a,b),br)
    end
    for (x,y) in ((0,1),(1,0),(1,1)),s in BIN
        a,b = y==1 ? (t,s-x*t) : (Uni(s),t)
        R=[Q[x,y]]
        for n in (22,23)
            if n==22
                br=[("i",Uni[a+1,b-1,x*y-x],Uni[]),
                    ("ii",Uni[a-1,b-1,x*y],Uni[]),
                    ("iii",Uni[b-1,x],Uni[a+1,a-1]),
                    ("iv",Uni[a+b-1,x-x*y,(1-x)*y],Uni[]),
                    ("v",Uni[y-x*y,b*(2a+b-1)*y-a*(1-a)*x],Uni[a+b-1,b-1])]
            else
                br=[("i",Uni[a-1,b+1,x*y-y],Uni[]),
                    ("ii",Uni[a-1,y],Uni[b+1,b-1]),
                    ("iii",Uni[a+b-1,y-x*y,(1-y)*x],Uni[]),
                    ("iv",Uni[x-x*y,a*(2b+a-1)*x-b*(1-b)*y],Uni[a+b-1,a-1])]
            end
            families+=showfamily(:R11,"T2.$(n%10)-rank1",R,(a,b),br)
        end
    end
    if !isnothing(io)
       # With P=Q=0 every coefficient pair works, so state the guards exactly.
       println(io,"R11\tT2.2-rank0\tzero\t(0,0)\t(a,b); ab!=0\ti:a=-1,b=1|ii:a=b=1|iii:b=1,a!=+/-1|iv:a+b=1|v:a+b!=1,b!=1")
       println(io,"R11\tT2.3-rank0\tzero\t(0,0)\t(a,b); ab!=0\ti:a=1,b=-1|ii:a=1,b!=+/-1|iii:a+b=1|iv:a+b!=1,a!=1|UNCOVERED:(1,1)")
    end
    println("Equal-input/zero-column two-input cases: $families complex affine fibres plus both-zero loci.")
end


# In a rank-one or all-zero Boolean triple there are at least two free
# coefficients. Display each printed branch as its exact multivariate zero
# and nonzero conditions. No sampling or assumed factorization is involved.
struct Multi <: Number
    terms::Dict{NTuple{3,Int},Q}
    function Multi(x::Dict{NTuple{3,Int},Q})
        new(filter(kv->!iszero(last(kv)),x))
    end
end
const MC=(0,0,0)
Multi(c::Union{Integer,Rational})=Multi(Dict(MC=>Q(c)))
Base.convert(::Type{Multi},c::Union{Integer,Rational})=Multi(c)
Base.promote_rule(::Type{Multi},::Type{S}) where S<:Union{Integer,Rational}=Multi
Base.iszero(x::Multi)=isempty(x.terms)
Base.zero(::Type{Multi})=Multi(0)
Base.one(::Type{Multi})=Multi(1)
Base.:-(x::Multi)=Multi(Dict(k=>-v for (k,v) in x.terms))
function Base.:+(x::Multi,y::Multi)
    d=copy(x.terms)
    for (k,v) in y.terms;d[k]=get(d,k,0//1)+v;end
    Multi(d)
end
Base.:-(x::Multi,y::Multi)=x+(-y)
function Base.:*(x::Multi,y::Multi)
    d=Dict{NTuple{3,Int},Q}()
    for (s,v) in x.terms,(t,w) in y.terms
        k=s.+t;d[k]=get(d,k,0//1)+v*w
    end
    Multi(d)
end
function fm(p::Multi)
    iszero(p)&&return "0"
    terms=String[];names=("t","u","v")
    for k in sort!(collect(keys(p.terms)))
        c=p.terms[k]; factors=String[]
        for i in eachindex(k)
            k[i]>0&&push!(factors,k[i]==1 ? names[i] : names[i]*"^"*string(k[i]))
        end
        if isempty(factors)||abs(c)!=1;pushfirst!(factors,fm(abs(c)));end
        push!(terms,(c<0 ? "-" : isempty(terms) ? "" : "+")*join(factors,"*"))
    end
    join(terms)
end
ismconstant(p::Multi)=all(==(MC),keys(p.terms))
normalized(p::Multi)=fm(Multi(Dict(k=>v/p.terms[maximum(keys(p.terms))] for (k,v) in p.terms)))
function formula(e,n)
    any(p->ismconstant(p)&&!iszero(p),e) && return nothing
    any(iszero,n) && return nothing
    equal=sort!(unique(normalized(p) for p in e if !ismconstant(p)))
    unequal=sort!(unique(normalized(p) for p in n if !ismconstant(p)))
    isempty(intersect(equal,unequal)) || return nothing
    join(vcat([s*"=0" for s in equal],[s*"!=0" for s in unequal])," & ")
end
function rank_one_triple(io,mask,R)
    vars=Multi[Multi(Dict(ntuple(j->Int(i==j),3)=>1//1)) for i in 1:3]
    rhs=isempty(R) ? [0] : BIN
    n=0
    for s in rhs
        C=copy(vars)
        if !isempty(R)
            row=only(R);pivot=findlast(!iszero,row)
            free=setdiff(1:3,[pivot]);C[free]=vars[1:2]
            C[pivot]=s-sum(row[j]*C[j] for j in free)
        end
        any(iszero,C)&&continue
        labels=String[]
        for k in 1:15
            E,N=deng_triple(k,C...,R)
            rule=formula(E,N)
            isnothing(rule)||push!(labels,"$k:{"*rule*"}")
        end
        # For this multivariate representation each clause specifies its exact
        # constructible subset. The rest of the off-axis parameter space is uncovered.
        push!(labels,"UNCOVERED:complement of displayed subsets within abc!=0")
        incidence(io,:R11,"T2.4-degenerate-predicate",string(mask;base=16),R,C,labels)
        n+=1
    end
    n
end
