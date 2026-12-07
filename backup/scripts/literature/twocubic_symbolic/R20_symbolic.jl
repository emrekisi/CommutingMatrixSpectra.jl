# Universal sufficient implications for R20. All arithmetic is over Q.
# julia R20_symbolic.jl path/to/R20_predicates.jl
# The seven variables are K,D,C,J,V,S,T. Polynomial term ordering is grevlex.
const N=7
const Mon=NTuple{N,Int}
const Rat=Rational{BigInt}
const EMPTYMON=ntuple(_->0,N)
struct Poly
    terms::Dict{Mon,Rat}
end
Poly()=Poly(Dict{Mon,Rat}())
Poly(n::Integer)=n==0 ? Poly() : Poly(Dict(EMPTYMON=>Rat(n)))
variable(j)=Poly(Dict(ntuple(i->Int(i==j),N)=>one(Rat)))
Base.iszero(p::Poly)=isempty(p.terms)
Base.:(==)(p::Poly,q::Poly)=p.terms==q.terms
Base.:-(p::Poly)=Poly(Dict(m=>-c for (m,c) in p.terms))
function storeterm!(d,m,v)
    z=get(d,m,zero(Rat))+v
    if iszero(z);delete!(d,m);else;d[m]=z;end
end
function Base.:+(p::Poly,q::Poly)
    d=copy(p.terms)
    for (m,c) in q.terms; storeterm!(d,m,c);end
    return Poly(d)
end
Base.:-(p::Poly,q::Poly)=p+(-q)
function Base.:*(p::Poly,q::Poly)
    d=Dict{Mon,Rat}()
    for (m,c) in p.terms,(u,b) in q.terms;storeterm!(d,m .+ u,c*b);end
    return Poly(d)
end
for op in (:+,:-,:*)
    @eval Base.$op(p::Poly,n::Integer)=Base.$op(p,Poly(n))
    @eval Base.$op(n::Integer,p::Poly)=Base.$op(Poly(n),p)
end
ltkey(m)=(sum(m),ntuple(i->-m[N+1-i],N))
function lead(p::Poly)
    m=argmax(ltkey,keys(p.terms))
    return m,p.terms[m]
end
constant(p::Poly)=length(p.terms)==1 && haskey(p.terms,EMPTYMON)
function shiftpoly(p::Poly,m::Mon,z::Rat)
    return Poly(Dict(u .+ m=>b*z for (u,b) in p.terms))
end
monic(p::Poly)=iszero(p) ? p : shiftpoly(p,EMPTYMON,inv(lead(p)[2]))
divides(u,m)=all(k->u[k]<=m[k],1:N)
function plain_divide(p::Poly,g::Poly)
    # Return a quotient only on exact division. A failed leading divisibility
    # test implies the current remainder cannot be a multiple in a term order.
    cur=p;d=Dict{Mon,Rat}();lm,lc=lead(g)
    while !iszero(cur)
        m,c=lead(cur);divides(lm,m) || return nothing
        pow=m .- lm;mul=c/lc;storeterm!(d,pow,mul)
        cur=cur-shiftpoly(g,pow,mul)
    end
    return Poly(d)
end
function strip_units(p,units)
    iszero(p) && return p
    for u in units
        while true
            x=plain_divide(p,u);isnothing(x) && break;p=x
        end
    end
    return monic(p)
end
function normalform(p,G,lts)
    cur=p;d=Dict{Mon,Rat}()
    while !iszero(cur)
        m,c=lead(cur);idx=findfirst(i->divides(lts[i][1],m),eachindex(G))
        if isnothing(idx)
            d[m]=c;cc=copy(cur.terms);delete!(cc,m);cur=Poly(cc)
        else
            k,coef=lts[idx];cur=cur-shiftpoly(G[idx],m .- k,c/coef)
        end
    end
    return Poly(d)
end
function makebasis(gens)
    G=Poly[];lts=Tuple{Mon,Rat}[];pairs=Tuple{Int,Int}[]
    function add!(p)
        iszero(p) && return
        p=monic(p);m,c=lead(p);j=length(G)+1
        for i in eachindex(G)
            # Coprime leading monomials give a reducible S-polynomial.
            any(k->m[k]>0 && lts[i][1][k]>0,1:N) && push!(pairs,(i,j))
        end
        push!(G,p);push!(lts,(m,c))
    end
    for p in gens
        z=normalform(p,G,lts);constant(z) && return [Poly(1)],[(EMPTYMON,one(Rat))];add!(z)
    end
    i=1
    while i<=length(pairs)
        u,v=pairs[i];i+=1;mu,cu=lts[u];mv,cv=lts[v];mm=max.(mu,mv)
        z=normalform(shiftpoly(G[u],mm .- mu,inv(cu))-shiftpoly(G[v],mm .- mv,inv(cv)),G,lts)
        constant(z) && return [Poly(1)],[(EMPTYMON,one(Rat))];add!(z)
    end
    # Any member of a computed basis is a consequence of the generators.
    # Interreduction can expose a known-nonzero factor in such a consequence.
    keep=[i for i in eachindex(G) if !any(j->i!=j && divides(lts[j][1],lts[i][1]) && (lts[j][1]!=lts[i][1] || j<i),eachindex(G))]
    GG=G[keep]; LL=lts[keep];reduced=Poly[]
    for i in eachindex(GG)
        others=filter(!=(i),eachindex(GG));z=normalform(GG[i],GG[others],LL[others]);!iszero(z)&&push!(reduced,monic(z))
    end
    return reduced,lead.(reduced)
end

function branch_functions(path)
    text=read(path,String);fn=Dict{Tuple{Symbol,Int},Any}()
    for (kind,part) in [( :scalar,first(split(text,"function row_clause"))),(:row,last(split(text,"function row_clause")))]
        for m in eachmatch(r"(?ms)^    (?:if|elseif) branch == (\d+)\n        return (.*?)(?=\n    (?:elseif|end))",replace(part,"\r\n"=>"\n"))
            eqs=Expr[]; nz=Expr[]
            for cond in split(m[2],"&&")
                cut=split(cond,"!=");parts=split(cut[1],"==")
                for i in 2:length(parts)
                    push!(eqs,Expr(:call,:-,Meta.parse(strip(parts[i-1])),Meta.parse(strip(parts[i]))))
                end
                if length(cut)>1
                    @assert strip(cut[2])=="0";p=Meta.parse(strip(last(parts)));push!(nz,Expr(:call,:+,p,0))
                end
            end
            body=Expr(:tuple,Expr(:vect,eqs...),Expr(:vect,nz...))
            args=Meta.parse("(c1,c2,c3,c4,c5,p,q,s,t,u,v,dx,dy,k,ui,x,y,left,right)")
            fn[(kind,parse(Int,m[1]))]=Core.eval(@__MODULE__,Expr(:->,args,body))
        end
    end
    @assert length(fn)==68
    return fn
end
aspoly(x::Poly)=x
aspoly(x::Integer)=Poly(x)
function check_cell(fn,branch,i,X,Y; corrected_index=false)
    K,D,C,J,V,S,T=variable.(1:N);O=Poly(1);Z=Poly(0)
    x=(O,V,Z)[X];y=(S,T,Z)[Y];left=X!=3;right=Y!=3
    u=O;v=V;p,q=i==1 ? (O,V) : (V,O)
    # Only the literal second orientation of (25) can include the independent basepoint difference.
    ui=(branch==25 && i==2 && !corrected_index) ? J : O
    args=(1+V-D,C,-V,-S*T,K,p,q,S,T,u,v,u-v,S-T,2,ui,x,y,Poly(left),Poly(right))
    eq1,nz1=Base.invokelatest(fn[:scalar,branch],args...);eq2,nz2=Base.invokelatest(fn[:row,branch],args...)
    units=aspoly.([V,V-1,S,T,S-T,nz1...,nz2...]);any(iszero,units)&&return '-'
    units=monic.(filter(u->!constant(u),units))
    gens=filter(!iszero,aspoly.(vcat(eq1,eq2)))
    gens=[strip_units(p,units) for p in gens]
    residual=(x+y)*(x+y)-D*(x+y)+K+(C-S-T+D)*y
    for iteration in 1:8
        any(constant,gens)&&return '-'
        G,lts=makebasis(gens)
        any(constant,G)&&return '-'
        iszero(normalform(residual,G,lts))&&return '+'
        ng=[strip_units(z,units) for z in G]
        all(z->iszero(normalform(z,G,lts)),ng)&&return '?'
        gens=ng
    end
    return '?'
end
function run_uniform(path)
    fn=branch_functions(path)
    println("item\torientation\tformal_Eq8_cells")
    for k in 1:34, idx in (k==25 ? (1,2) : (1,))
        out=join(check_cell(fn,k,idx,rx,cy) for rx in 1:3 for cy in 1:3)
        println(k,"\t",idx,"\t",out);flush(stdout)
    end
end
if abspath(PROGRAM_FILE)==@__FILE__
    input=isempty(ARGS) ? joinpath(@__DIR__,"..","twocubic","R20_predicates.jl") : abspath(ARGS[1])
    run_uniform(input)
end
