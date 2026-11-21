# julia th6_2021.jl [output-directory]
# Standalone exact verification of Theorem 6 as printed, DOI 10.1515/spma-2020-0138.
module SignedTripotentReview
const Q = Rational{Int}
const V = NTuple{3,Q}
const rows = [(x,y,z) for x=-1:1 for y=-1:1 for z=-1:1 if (x,y,z)!=(0,0,0) && first(filter(!iszero,(x,y,z)))==1]
const bits = Dict(a=>1<<(i-1) for (i,a) in enumerate(rows))
canonical(t)=first(filter(!iszero,t))<0 ? map(-,t) : t
rmask(pred)=sum((pred(t) ? bits[t] : 0 for t in rows);init=0)
const allrows=(1<<length(rows))-1
const colm=[rmask(t->!iszero(t[j])) for j=1:3]
nonzero_inputs(s)=all(r->(r&s)!=0,colm)
onmask(s,m)=s & m == s
const target=(-1,0,1)
const perms=((1,2,3),(1,3,2),(2,1,3),(2,3,1),(3,1,2),(3,2,1))
const polys=Dict(
11=>(0,1,-1,0,1,-2,1,-1,1,0),12=>(-3,-3,3,3,6,-12,6,12,-12,0),
13=>(-1,4,-4,1,2,-4,2,-1,1,0),14=>(0,-1,1,0,1,-2,1,1,-1,0),
15=>(3,-3,-3,3,12,24,12,-48,-48,48),16=>(-4,9,-6,1,9,-12,4,-6,4,1),
17=>(4,-18,24,-10,9,-24,16,6,-8,1),18=>(0,-1,2,-1,1,-4,4,2,-4,1),
20=>(-8,-6,12,10,12,-48,48,48,-96,28),21=>(0,-1,-2,-1,2,8,8,-8,-16,10),
22=>(-3,-3,3,3,6,-12,6,12,-12,0),23=>(0,1,1,0,-1,-2,-1,1,1,0),
24=>(-3,3,3,-3,3,6,3,3,3,-3),25=>(-3,3,3,-3,6,12,6,12,12,0),
26=>(0,1,-2,1,1,-4,4,-2,4,1),27=>(15,-27,9,3,-27,18,-3,9,-3,3),
29=>(2,-4,2,0,-4,4,-1,2,-1,0),30=>(0,2,-4,2,1,-4,4,-1,1,0),
31=>(0,1,1,0,1,2,1,1,1,0))
const h=1//2
const q=1//4
const t=1//3
# Each listed vector and its overall negative, with zero included only once.
const tuples=Dict(
2=>[(0,1),(h,h),(h,-h)],3=>[(-1,2),(0,1),(1,-1)],
4=>[(1,0),(0,1),(h,h),(h,-h),(0,0)],5=>[(1,0),(-1,2),(0,1),(1,-1),(0,0)],
6=>[(0,1),(2,-1),(-1,1)],7=>[(1,0),(-1,2),(0,1),(1,-1),(0,0)],
8=>[(1,1),(1,-1),(0,1)],9=>[(1,1),(1,-1),(1,0),(0,1),(0,0)],10=>[(0,1)],
11=>[(-1,1,1),(-h,h,1),(-h,1,h),(1,-h,-h)],
12=>[(h,-h,1),(-h,h,1),(3q,-q,h),(-q,3q,h),(q,q,h),(3q,-q,-h),(-q,3q,-h),(q,q,-h)],
13=>[(-2,2,1),(-1,1,1),(-3h,2,h),(-h,1,h),(3h,-1,-h),(h,-1,h)],
14=>[(1,-1,1),(-1,1,1),(1,-h,h),(-1,3h,h),(1,-3h,h),(-1,h,h)],
15=>[(h,-h,1),(-h,h,1),(h,h,-2),(h,h,-1)],
16=>[(-3,2,2),(-2,1,2),(-2,2,1),(-1,1,1),(2,-1,-1)],
17=>[(3,-4,2),(1,-2,2),(2,-3,2),(2,-2,1),(1,-1,1),(2,-3,1),(1,-2,1)],
18=>[(1,-2,2),(1,-1,1),(-1,1,1),(1,-2,1)],19=>[(0,1),(1,-1)],
20=>[(t,-2t,4t),(2t,-t,2t),(t,4t,-2t),(-t,2t,2t),(2t,2t,-t),(t,t,t),(t,-2t,t),(-2t,t,t),(t,t,-2t)],
21=>[(1,2,-2),(1,1,-1),(1,2,-4),(1,1,-3),(1,2,-3),(1,1,-2)],
22=>[(h,-h,1),(3h,h,-1),(-h,h,1),(h,3h,-1),(1,1,-1),(h,h,-1)],
23=>[(1,1,-1),(1,-1,1),(-1,1,1),(1,1,-3),(1,1,-2)],
24=>[(h,h,h),(h,h,-3h),(h,h,-h),(h,-h,h),(-h,h,3h),(-h,h,h)],
25=>[(h,h,1),(h,h,-1),(h,-h,1),(-h,h,1)],26=>[(-1,2,2),(-1,2,1),(-1,1,2),(-1,1,1)],
27=>[(h,h,h),(h,h,-3h),(h,h,-h),(h,-3h,h),(-3h,h,h),(h,-h,h),(-h,h,h)],
28=>[(1,0),(0,1),(1,-1),(0,0)],29=>[(-2,1,3),(-2,1,1),(-2,1,2),(-1,1,2),(-1,1,1)],
30=>[(-1,2,1),(1,-2,1),(1,-1,1),(-1,1,1)],31=>[(1,1,1),(1,1,-1),(1,-1,1),(-1,1,1)])
const oldnew=(1,2,3,4,4,5,6,7,6,28,8,9,10,11,16,29,13,17,15,14,18,12,19,22,24,37,20,21,23,25,26)
const side=(2,3,6,8,10,19)
function matrix_ok(d,w)
    x,y,z=w
    if d==1;return x==y==z;end
    if d in side;return x==y;end
    if d==4;return x+y==2z;end
    if d==5;return x+2y==z;end
    if d in (7,9,28);return x+y==z;end
    m=(x,x*x*y,x*y*y,y,x*x*z,x*y*z,y*y*z,x*z*z,y*z*z,z)
    sum(m[i]*polys[d][i] for i=1:10)==0
end
function frames(d)
    pp=d in (5,7) ? ((1,2,3),(2,1,3)) : (d in (1,4,9,11,27,28,31) ? ((1,2,3),) : perms)
    # d1, d11–24 except 19, d26, d27, d29, d30 sign all three;
    # d25 and d31 have unbarred variables and no coordinate sign choices.
    ss=d in (25,31) ? ((1,),(1,),(1,)) : d in side ? ((1,),(-1,1),d==3 ? (-1,1) : (1,)) :
        d in (4,5,7,9,28) ? ((-1,1),(-1,1),(1,)) : ((-1,1),(-1,1),(-1,1))
    [(p,s) for p in pp for s in Iterators.product(ss...)]
end
const Id=(1,2,3)
function transform(v,p,s)
    ntuple(j->s[findfirst(==(j),p)]*v[findfirst(==(j),p)],3)
end
function coeffeq(d)
    d==1 && return [( [(1,1,1)],[v]) for v in target]
    L=(d in side ? [(1,1,0),(0,0,1)] :
       d==4 ? [(1,0,h),(0,1,h)] :
       d==5 ? [(1,0,1),(0,1,2)] :
       d in (7,9,28) ? [(1,0,1),(0,1,1)] : [(1,0,0),(0,1,0),(0,0,1)])
    [(L,collect(u)) for u in unique([map(v->s*v,x) for x in tuples[d] for s in (1,-1)])]
end
function rref(A,B;axes=true)
    M=hcat(reduce(vcat,[permutedims(Q.(collect(row))) for row in A]),Q.(B))
    p=Int[];nr=size(M,1);k=1
    for j=1:3
        ii=findfirst(i->M[i,j]!=0,k:nr)
        isnothing(ii)&&continue
        i=k+ii-1;M[[i,k],:]=M[[k,i],:];M[k,:]./=M[k,j]
        for u=1:nr; u==k || (M[u,:].-=M[u,j].*M[k,:]);end
        push!(p,j);k+=1;k>nr && break
    end
    any(i->M[i,4]!=0,k:nr)&&return nothing
    free=setdiff(1:3,p);part=zeros(Q,3);N=zeros(Q,3,length(free))
    for (i,j) in enumerate(p);part[j]=M[i,4];N[j,:]=-M[i,free];end
    for (i,j) in enumerate(free);N[j,i]=1;end
    axes && any(i->part[i]==0&&all(iszero,N[i,:]),1:3)&&return nothing
    (p=Tuple(part),N=Tuple(Tuple(N[:,j]) for j in 1:length(free)),r=length(p))
end
dot(x,y)=sum(x[i]*y[i] for i=1:3)
constant(F,row)=all(v->dot(row,v)==0,F.N)
satisfies(F,eq)=all(constant(F,a)&&dot(F.p,a)==b for (a,b) in eq)
good(F)=rmask(w->constant(F,w)&&dot(F.p,w) in target)
coords(v)=join([denominator(x)==1 ? string(numerator(x)) : string(numerator(x),"/",denominator(x)) for x in v],",")
showmask(m)=join((join(t,",") for t in rows if m&bits[t]!=0),";")
struct Rule
    d::Int
    M::Int
    diff::Int
    eq::Vector{Tuple{V,Q}}
end
function rules()
    raw=Rule[];known=Set(); canon=Dict{Int,Any}()
    for d=1:31
        for (p,ss) in frames(d)
            wrt(w)=ntuple(i->ss[i]*w[p[i]],3)
            M=rmask(w->matrix_ok(d,wrt(w)))
            diff=d in side ? rmask(w->wrt(w)[1]!=wrt(w)[3]) : allrows
            for (L,u) in coeffeq(d)
                eq=Tuple{V,Q}[(transform(a,p,ss),b) for (a,b) in zip(L,u)]
                k=(d,M,diff,Tuple(eq)); k in known && continue
                push!(known,k);push!(raw,Rule(d,M,diff,eq))
            end
        end
        cf=[rref(x,y) for (x,y) in coeffeq(d)]
        M=rmask(w->matrix_ok(d,w));K=foldl(&,[good(F) for F in cf];init=allrows)
        diff=d in side ? rmask(w->w[1]!=w[3]) : allrows
        bad=[F for F in cf if (M & ~good(F))!=0 && M&diff!=0 && nonzero_inputs(M)]
        canon[d]=(M=M,K=K,diff=diff,cf=cf,bad=bad)
    end
    raw,canon
end
function familygrid()
    rankmask=zeros(Int,allrows);groups=Dict{Any,Any}()
    for i in eachindex(rows),j=0:i-1,k=0:j
        k==j && k!=0 && continue
        js=filter(!iszero,[k,j,i]);A=rows[js]
        F0=rref(A,zeros(Int,length(js));axes=false);F0.r==length(js)||continue
        for y in Iterators.product(ntuple(_->target,length(A))...)
            F=rref(A,collect(y));isnothing(F) && continue;groups[(F.p,F.N)]=F
        end
        m=sum(bits[rows[v]] for v in js)
        for s=m:allrows; onmask(m,s)&&(rankmask[s]=max(rankmask[s],length(js)));end
    end
    @assert all(>(0),rankmask)
    collect(values(groups)),rankmask
end
function masks_orbit(m)
    Set(sum(bits[canonical(ntuple(k->ss[k]*v[p[k]],3))] for v in rows if m&bits[v]!=0) for p in perms for ss in Iterators.product(ntuple(_->(-1,1),3)...))
end
# Package's catalogue representatives copied in the printed index, data only.
const reps=Dict{Int,Vector{NTuple{3,Int}}}()
# Stable canonical support rows enumerated in the package literature concordance.
reps[1]=[(1,1,1)]
reps[2]=[(1,1,1),(1,-1,1)]
reps[3]=[(1,1,1),(0,1,1)]
reps[4]=[(1,1,1),(0,1,-1)]
reps[5]=[(1,1,1),(0,0,1)]
reps[6]=[(0,1,1),(1,0,1)]
reps[7]=[(0,1,1),(1,0,0)]
reps[8]=[(1,1,1),(1,-1,1),(1,1,-1)]
reps[9]=[(1,1,1),(1,-1,1),(1,0,-1)]
reps[10]=[(1,1,1),(0,1,1),(1,-1,1)]
reps[11]=[(1,1,1),(1,-1,1),(0,0,1)]
reps[12]=[(1,1,1),(0,0,1),(1,-1,0)]
reps[13]=[(1,1,1),(0,1,1),(1,0,-1)]
reps[14]=[(1,1,1),(0,1,-1),(1,0,-1)]
reps[15]=[(1,1,1),(0,1,1),(1,0,0)]
reps[16]=[(1,1,1),(0,1,1),(0,1,-1)]
reps[17]=[(1,1,1),(0,1,1),(0,0,1)]
reps[18]=[(1,1,1),(0,0,1),(0,1,-1)]
reps[19]=[(1,1,1),(0,0,1),(0,1,0)]
reps[20]=[(0,1,1),(1,0,1),(1,1,0)]
reps[21]=[(0,1,1),(1,0,1),(1,-1,0)]
reps[22]=[(0,1,1),(1,0,1),(0,1,-1)]
reps[23]=[(0,1,1),(1,0,1),(0,1,0)]
reps[24]=[(0,1,1),(0,1,-1),(1,0,0)]
reps[25]=[(0,1,1),(0,0,1),(1,0,0)]
reps[26]=[(0,0,1),(0,1,0),(1,0,0)]
reps[28]=[(1,1,1),(0,1,1),(1,-1,-1),(1,0,0)]
reps[29]=[(1,1,1),(0,1,1),(1,0,1),(1,-1,0)]
reps[37]=[(0,1,1),(1,0,1),(0,0,1),(1,-1,0)]

const out=length(ARGS)>0 ? abspath(ARGS[1]) : @__DIR__
mkpath(out)
rr,cc=rules(); fs,ranks=familygrid()
no=0;yes=0;uncovered=Dict{Int,Int}(); goodfam=Set();uncoveredS=Set(); allS=Set(); srcmiss=Int[]
# Evaluate a concrete instance directly in each printed, signed frame without
# invoking the affine-containment test or its cached pattern masks.
function directly_accepted(S,c)
    hits=Int[]
    for d=1:31
        for (p,ss) in frames(d)
            w(v)=ntuple(i->ss[i]*v[p[i]],3)
            cs=w(c);a,b,z=cs
            coeff=d==1 ? (sum(cs) in target) : begin
                v=d in side ? (a+b,z) : d==4 ? (a+z/2,b+z/2) : d==5 ? (a+z,b+2z) :
                  d in (7,9,28) ? (a+z,b+z) : cs
                v in tuples[d] || map(-,v) in tuples[d]
            end
            coeff || continue
            sr=[w(row) for row in rows if bits[row]&S!=0]
            all(row->matrix_ok(d,row),sr)||continue
            d in side && !any(row->row[1]!=row[3],sr) && continue
            push!(hits,d);break
        end
    end
    hits
end
function witness(F,f)
    for u in 1:2000
        c=ntuple(i->F.p[i]+sum((u^j*v[i] for (j,v) in enumerate(F.N));init=0),3)
        if all(!iszero,c)&&f(c);return c;end
    end
    error("could not realize the promised witness")
end
function checked_diagonal(F,M,diff)
    c=witness(F,c->any(v->M&bits[v]!=0 && dot(c,v) ∉ target,rows))
    goodmask=rmask(v->dot(c,v) in target)
    choices=[s for s in 1:allrows if onmask(s,M)&&s&diff!=0&&nonzero_inputs(s)&&!onmask(s,goodmask)]
    sort!(choices;by=s->(count_ones(s),s))
    c,first(choices)
end
function cubic_tests(c)
    a,b,c=c
    (a^3-a,3a*a*b,3a*b*b,b^3-b,3a*a*c,6a*b*c,3b*b*c,3a*c*c,3b*c*c,c^3-c)
end
function samepoly(a,b)
    j=findfirst(!iszero,b);!isnothing(j)&&a[j]!=0&&all(i->a[i]*b[j]==b[i]*a[j],eachindex(a))
end
function checkunion()
 uncovered_n=0;covered_n=0
 open(joinpath(out,"th6_uncovered.tsv"),"w") do io
    println(io,"support_rows\trank\tparticular\tdirections\tconcrete_uncovered_coefficients")
    for F in sort(fs;by=x->(x.r,x.p,x.N))
        G=good(F);M=G
        avail=[r for r in rr if satisfies(F,r.eq)]
        while M!=0
            if nonzero_inputs(M)&&ranks[M]==F.r
                push!(allS,M)
                if any(r->onmask(M,r.M)&&M&r.diff!=0,avail)
                    covered_n+=1
                else
                    uncovered_n+=1;push!(uncoveredS,M)
                    uncovered[F.r]=get(uncovered,F.r,0)+1
                    cx=witness(F,c->isempty(directly_accepted(M,c))); @assert all(v->!onmask(bits[v],M)||dot(cx,v) in target,rows)
                    println(io,join((showmask(M),F.r,coords(F.p),join([coords(x) for x in F.N],";"),coords(cx)),'\t'))
                end
            end
            M=(M-1)&G
        end
    end
 end
 covered_n,uncovered_n
end
covered,uncovered_n=checkunion()
open(joinpath(out,"d_review.tsv"),"w") do io
 println(io,"source_item\tprinted_page\tnew_generator_item\tmatrix_predicate_mask\tcoefficient_common_mask\tcoefficient_families\tnon_sufficient_families\tcommon_mask_matches_mapped_orbit\tpolynomial_or_relation\tcoefficient_representatives\tone_bad_row\tbad_coefficient_particular\tbad_coefficient_directions\tconcrete_false_positive_rows\tconcrete_false_positive_coefficients\tpolynomial_matches_single_trip_coefficients\tmatrix_mask_matches_mapped_orbit")
 for d=1:31
    v=cc[d];name=oldnew[d];rep=sum(bits[canonical(t)] for t in reps[name]);orb=masks_orbit(rep)
    f=isempty(v.bad) ? nothing : first(v.bad);badrow=isnothing(f) ? "" : join(first(w for w in rows if v.M&bits[w]!=0&&good(f)&bits[w]==0),",")
    form=haskey(polys,d) ? "monomial weights "*join(polys[d],",") : d==1 ? "x=y=z" : d in side ? "x=y and matrices X!=Z" : d==4 ? "x+y=2z" : d==5 ? "x+2y=z" : "x+y=z"
    witnessrow=isnothing(f) ? nothing : checked_diagonal(f,v.M,v.diff)
    if !isnothing(witnessrow)
        wc,ws=witnessrow
        @assert d in directly_accepted(ws,wc)
        @assert any(row->ws&bits[row]!=0 && dot(wc,row) ∉ target,rows)
    end
    cp=haskey(polys,d) ? [c for c in tuples[d] if samepoly(polys[d],cubic_tests(c))] : []
    cf=d==1 ? "sum in {-1,0,1}" : join([coords(z) for z in tuples[d]],";")
    println(io,join(("R18 Th.6(d$d)",d<=19 ? 316 : 317,"d$name",showmask(v.M),showmask(v.K),length(v.cf),length(v.bad),v.K in orb,form,cf,badrow,isnothing(f) ? "" : coords(f.p),isnothing(f) ? "" : join([coords(z) for z in f.N],";"),isnothing(witnessrow) ? "" : showmask(witnessrow[2]),isnothing(witnessrow) ? "" : coords(witnessrow[1]),join(coords.(cp),";"),v.M in orb),'\t'))
 end
end
# An independent support-first parametrization uses one basis per support;
# the union audit instead generated all possible coefficients and descended
# through the submasks of their universally valid row tests.
function support_first()
 total=0;basis_cache=Dict{Tuple,Any}()
 for mask=1:allrows
    nonzero_inputs(mask)||continue
    b=Int[]
    for (i,row) in enumerate(rows)
        bits[row]&mask==0&&continue
        v=[b;i]
        rref(rows[v],zeros(Int,length(v));axes=false).r>length(b)&&push!(b,i)
    end
    key=Tuple(b)
    G=get!(basis_cache,key) do
        basisrows=rows[b]
        fs0=[rref(basisrows,collect(y)) for y in Iterators.product(ntuple(_->target,length(b))...)]
        [good(f) for f in fs0 if !isnothing(f)]
    end
    total+=count(g->onmask(mask,g),G)
 end
 total
end
@assert support_first()==covered+uncovered_n
false_neg=sum(bits[canonical(w)] for w in [(0,1,1),(1,-1,1)])
@assert isempty(directly_accepted(false_neg,(5,2,-3)))
false_pos=sum(bits[canonical(w)] for w in [(1,1,-1),(1,-1,1),(-1,1,1)])
@assert 31 in directly_accepted(false_pos,(1,1,-1))
println("Labelled valid (support,assignment) families: ",covered+uncovered_n,"; covered on entirety by some printed variant: ",covered,"; not entirely covered: ",uncovered_n,"; uncovered by rank: ",sort(collect(uncovered)))
println("Admissible actual nonempty nonzero-input supports: ",length(allS),"; with some uncovered assignment: ",length(uncoveredS))
println("Canonical-frame positive and negative witnesses in d_review.tsv. Condition 16 interprets the undefined X_i as T_i.")
end

