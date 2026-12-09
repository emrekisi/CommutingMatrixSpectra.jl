# Exact arithmetic in Z[omega] with omega^2=-1-omega. No modular rank test.
const E=Tuple{Int,Int}
const V=NTuple{3,Int}
const O=(0,0); const I=(1,0);const U=(I,(0,1),(-1,-1));const D=(O,U...)
plus(a,b)=(a[1]+b[1],a[2]+b[2])
minus(a)=(-a[1],-a[2])
mul(a,b)=(a[1]*b[1]-a[2]*b[2],a[1]*b[2]+a[2]*b[1]-a[2]*b[2])
star(a)=(a[1]-a[2],-a[2])
sq(a)=a[1]^2-a[1]*a[2]+a[2]^2
phase(a)=min(a,mul(a,U[2]),mul(a,U[3]))
function ratio(a,b)
    x,y=mul(a,star(b));z=sq(b);g=gcd(gcd(x,y),z)
    (x÷g,y÷g,z÷g)
end
sqrat(a)=sq(a)//a[3]^2
unitrat(a,u)=(mul(a,u)...,a[3])
rot(a)=(phase((a[1],a[2]))...,a[3])
function detE(A)
    n=size(A,1)
    n==0 && return I
    n==1 && return A[1,1]
    n==2 && return plus(mul(A[1,1],A[2,2]),minus(mul(A[2,1],A[1,2])))
    a=O
    for j=1:n
        A[1,j]==O && continue
        z=mul(A[1,j],detE(A[2:end,[k for k=1:n if k!=j]]))
        a=plus(a,isodd(j) ? z : minus(z))
    end
    a
end
function adj(A)
    m=size(A,1)
    [(isodd(i+j) ? minus : identity)(detE(A[[h for h=1:m if h!=j],[h for h=1:m if h!=i]])) for i=1:m,j=1:m]
end
matmul(M,x,::Val{N}) where N=ntuple(i->foldl(plus,(mul(M[i,j],x[j]) for j=1:N);init=O),N)
function perm(n)
    n==1 && return [[1]]
    [vcat(p[1:j-1],n,p[j:end]) for p in perm(n-1) for j=1:n]
end
function dirs(::Val{N}) where N
    [r for r in vec(collect(Iterators.product(ntuple(_->D,N)...))) if any(!=(O),r) && r[findfirst(!=(O),r)]==I]
end
function canonrow(r)
    a=star(r[findfirst(!=(O),r)])
    map(x->mul(x,a),r)
end
function sym(rows,::Val{N}) where N
    idx=Dict(r=>i for (i,r) in enumerate(rows))
    out=Vector{Int}[]
    for p in perm(N), s in Iterators.product((I,),ntuple(_->U,N-1)...)
        t=[idx[canonrow(ntuple(i->mul(r[p[i]],s[i]),N))] for r in rows]
        @assert sort(t)==collect(1:length(rows))
        push!(out,t)
    end
    out
end
function augkey(v)
    # projective representative modulo independent cube roots and permutation
    lo=minimum(sq,v)
    minimum(Tuple(sort!([rot(ratio(a,z)) for a in v])) for z in v if sq(z)==lo)
end
function countordered(y)
    seen=Set{Tuple}();n=0
    for i in eachindex(y)
        r=Tuple(sort!([rot(ratio(minus(y[j]),y[i])) for j in eachindex(y) if j!=i]))
        r in seen && continue
        push!(seen,r)
        k=length(y)-1; tot=3^k*factorial(k)
        for a in unique(r);tot÷=factorial(count(==(a),r));end
        n+=tot
    end
    n
end
function direct(::Val{N}) where N
    rows=dirs(Val(N));n=length(rows);tab=sym(rows,Val(N))
    C=[binomial(i-1,j) for i=1:n,j=1:N]
    pos(v)=1+sum(j->C[v[j],j],1:N)
    used=falses(binomial(n,N)); idx=collect(1:N); item=similar(idx)
    seen=Dict{NTuple{N+1,V},NTuple{N+1,E}}()
    coords=Set{V}();nc=nb=0
    while true
        if !used[pos(idx)]
            nc+=1
            for t in tab
                for i in 1:N;item[i]=t[idx[i]];end
                sort!(item); used[pos(item)]=true
            end
            A=[rows[idx[i]][j] for i=1:N,j=1:N]
            z=detE(A)
            if z!=O
                nb+=1
                M=adj(A)
                for b in Iterators.product(ntuple(_->D,N)...)
                    r=matmul(M,b,Val(N))
                    any(==(O),r) && continue
                    for t in r,h in U;push!(coords,ratio(mul(h,t),z));end
                    w=(r...,minus(z))
                    key=augkey(w)
                    if !haskey(seen,key);seen[key]=w;end
                end
            end
        end
        j=N
        while j>=1 && idx[j]==n-N+j;j-=1;end
        j==0 && break
        idx[j]+=1
        for h=j+1:N; idx[h]=idx[h-1]+1;end
    end
    @assert all(used)
    vals=sort!(collect(values(seen)))
    cnt=sum(countordered,vals)
    println("Q",N," systems=",length(used)," support_orbits=",nc," nonsingular_orbits=",nb," normal_orbits=",length(vals)," vectors=",cnt," direct_coordinates=",length(coords))
    flush(stdout)
    N==4 && @assert (length(vals),cnt)==(7701,65478456)
    open("Q$(N)_normals.tsv","w") do io
        println(io,"z_1,...,z_$(N+1) as a,b pairs")
        for w in vals; println(io,join((join(a,",") for a in w),'\t'));end
    end
    vals,coords
end
function proj(normals,::Val{N},old) where N
    # Pair only scalar products coming from the SAME normal.
    T=dirs(Val(N));candidates=Dict{E,Int}();elems=E[]
    mx=0//1; win=nothing; total=different=0
    # The determinant bound here is used only for the size of this temporary bitmap.
    seen=falses(10000,10000)
    for y in normals
        vs=Dict{E,NTuple{N,E}}()
        for r in T
            h=foldl(plus,(mul(y[i],r[i]) for i=1:N);init=O)
            h==O && continue
            get!(vs,phase(h),r)
        end
        vals=sort!(collect(keys(vs));by=x->(sq(x),x))
        m=sq(last(vals))//sq(first(vals))
        if m>mx
            mx=m;win=(y,vs[last(vals)],vs[first(vals)])
        end
        ids=Int[]
        for v in vals
            id=get!(candidates,v) do;push!(elems,v);length(elems);end
            push!(ids,id)
        end
        @assert length(elems)<=size(seen,1)
        total+=length(ids)^2
        @inbounds for i in ids,j in ids;seen[i,j]=true;end
    end
    ans=copy(old)
    for i in eachindex(elems),j in eachindex(elems)
        seen[i,j] || continue
        different+=1
        v=ratio(elems[i],elems[j])
        for u in U;push!(ans,unitrat(v,u));end
    end
    println("Q",N," forms=",length(elems)," cooccurrences=",total," distinct_pairs=",different," max_squared=",mx," witness=",win)
    flush(stdout)
    ans,win
end
function stats(n,Eset)
    io=open("Q$(n)_coordinates.tsv","w")
    println(io,"a\tb\td")
    norms=Set{Rational{Int}}();rationals=Set{Rational{Int}}()
    for x in sort!(collect(Eset))
        a,b,d=x
        @assert d>0 && (a!=0 || b!=0) && gcd(gcd(a,b),d)==1
        @assert ratio((d,0),x) in Eset && (star(x)...,d) in Eset && unitrat(x,U[2]) in Eset
        println(io,join(x,'\t'))
        push!(norms,sqrat(x)); b==0 && push!(rationals,a//d)
    end
    close(io)
    open("Q$(n)_norms.tsv","w") do io
        println(io,"p\tq")
        for a in sort!(collect(norms));println(io,numerator(a),'\t',denominator(a));end
    end
    open("Q$(n)_real.tsv","w") do io
        println(io,"p\tq")
        for a in sort!(collect(rationals));println(io,numerator(a),'\t',denominator(a));end
    end
    pp=filter(>(0),rationals)
    hh=first((p,q) for q=1:200 for p=1:q if gcd(p,q)==1 && p//q ∉ pp)
    println("Q",n," coordinates=",length(Eset)," sq_moduli=",length(norms)," min=",minimum(norms)," max=",maximum(norms)," positive_real=",length(pp)," maxpositive=",maximum(pp)," firstgap=",hh," real=",length(rationals)," neg_closed=",all(t->(-t[1],-t[2],t[3]) in Eset,Eset))
    flush(stdout)
end
function main()
    norms=[(I,)];old=Set{V}()
    for n=1:5
        pro,win=proj(norms,Val(n),old)
        open("Q$(n)_extreme.txt","w") do io;println(io,win);end
        if n<5
            norms,vals=direct(Val(n))
            @assert vals==pro
        end
        stats(n,pro)
        old=pro
    end
end
if abspath(PROGRAM_FILE)==(@__FILE__)
    @time main()
end
