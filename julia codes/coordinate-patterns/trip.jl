# Exact arithmetic. Julia 1.12.1. Run the file in the results directory.
using SHA
src=get(ENV,"LAA_SRC","")
rp=joinpath(src,"results")
file=isfile("T6_rebuilt.dvar") ? "T6_rebuilt.dvar" : "T6.dvar"
@assert bytes2hex(open(sha256,file))=="97c578360164827b858966f7eef389aa0eac53e4da869bb44f14de4df8e17494"
function readnorms(file)
    out=UInt64[1]
    for m=1:5
        path="normals_$(m).tsv"
        if isfile(path)
            rows=eachline(path)
        elseif m==1
            push!(out,0x0101); continue
        else
            rows=eachline(joinpath(rp,"tripotent_isolated_m$m.tsv"))
        end
        for l in Iterators.drop(rows,1)
            push!(out,foldl((k,x)->(k<<8)+x,parse.(UInt64,split(l));init=UInt64(0)))
        end
    end
    nshort=length(out)
    open(file) do io
        h=split(readline(io)); @assert h[1]=="tripotent-isolated-v1" && h[2]=="7" && parse(Int,h[3])==10016439
        sizehint!(out,nshort+10016439)
        k=UInt64(0)
        for j=1:10016439
            b=read(io,UInt8); sh=0; delta=UInt64(b&127)
            while b>=128
                sh+=7; b=read(io,UInt8);delta|=UInt64(b&127)<<sh
            end
            @assert delta>0
            k+=delta
            push!(out,k)
        end
        @assert eof(io)
    end
    out,nshort
end
decode(k)=ntuple(i->Int((k>>(8*(7-i)))&255),7)
# A bit at j means j is a sum of digits 0,1,2 times the weights.
function sums!(A,w)
    fill!(A,0);A[1]=1;h=0
    @inbounds for a in w
        a==0 && continue
        for j=(h>>6)+1:-1:1
            b=A[j]
            for sh in (a,2a)
                idx=j+(sh>>6)
                A[idx]|=b<<(sh&63)
                A[idx+1]|=(b>>1)>>(63-(sh&63))
            end
        end
        h+=2a
    end
    s=h>>1
    @inbounds for j=1:(s>>6)+1
        idx=j+(s>>6)
        A[j]=(A[idx]>>(s&63)) | ((A[idx+1]<<1)<<(63-(s&63)))
    end
    s
end
function pass(yy,range,nshort)
    A=zeros(UInt64,32);occ=falses(256,256);N=0
    cert=zeros(UInt32,512,512); seen=zeros(UInt64,8,512);full=falses(512)
    largest=0; bestidx=0; prefix=0; preidx=0;cnt=0;mx=0
    @inbounds for i in range
        w=decode(yy[i]); @assert issorted(w) && reduce(gcd,w)==1
        if i>nshort
            @assert w[1]>0
            den=1;run=1
            for a=1:7
                if a>1 && w[a]==w[a-1];run+=1;den*=run;else;run=1;end
                for b=a+1:7;occ[w[a],w[b]]=true;end
            end
            N+=322560÷den
        end
        s=sums!(A,w); @assert 0<s<512
        if s>largest;largest=s;bestidx=i;end
        z=1
        while z<=1+(s>>6) && A[z]==typemax(UInt64);z+=1;end
        h=z>1+(s>>6) ? s : min(s,(z-1)*64+trailing_ones(A[z])-1)
        if h>prefix;prefix=h;preidx=i;end
        for g=1:1+(s>>6)
            ab=A[g] & (g==1 ? ~UInt64(1) : typemax(UInt64))
            while ab!=0
                k=((g-1)<<6)+trailing_zeros(ab); ab&=ab-1
                full[k] && continue
                filled=true
                for j=1:g
                    lim=j<g ? typemax(UInt64) : typemax(UInt64)>>(63-(k&63))
                    fresh=A[j]&lim&~seen[j,k]
                    seen[j,k]|=fresh
                    filled &= seen[j,k]==lim
                    while fresh!=0
                        other=((j-1)<<6)+trailing_zeros(fresh);fresh&=fresh-1
                        other!=0 && (cert[other,k]=i)
                    end
                end
                full[k]=filled
            end
        end
    end
    (;cert,occ,N,largest,bestidx,prefix,preidx)
end
function writevalues(m,v)
    vals=sort!(collect(v))
    @assert all(x->inv(x) in v,vals)
    D=sort!(unique(denominator.(vals)))
    holes=sort!([(p,q) for p in D,q in D if gcd(p,q)==1 && p//q ∉ v])
    H=maximum(D)
    missing=[(p,q) for q=1:H+1 for p=1:q if gcd(p,q)==1 && p//q ∉ v]
    K=missing[1][2]-1
    @assert all(x->x in v, (p//q for p=1:2^(m-1) for q=1:2^(m-1)))
    println("T",m," size=",length(vals)," min=",minimum(vals)," max=",maximum(vals)," K=",K," first=",first(missing)," missing_at_first=",filter(x->x[2]==K+1,missing)," denominators=",length(D)," gaps=",setdiff(1:H,D)," missing_pairs=",length(holes))
    open("T$(m)_magnitudes.tsv","w") do io
        println(io,"numerator\tdenominator")
        for x in vals;println(io,numerator(x),'\t',denominator(x));end
    end
    open("T$(m)_holes.tsv","w") do io
        println(io,"numerator\tdenominator")
        for x in holes;println(io,join(x,'\t'));end
    end
    if isfile(joinpath(rp,"tripotent_coordinate_values.tsv"))
        orig=Set{Rational{Int}}()
        fil=m==7 ? "tripotent_coordinate_values_m7.tsv" : "tripotent_coordinate_values.tsv"
        for line in Iterators.drop(eachline(joinpath(rp,fil)),1)
            a=parse.(Int,split(line)); (m==7 || a[1]==m) && push!(orig,a[end-1]//a[end])
        end
        @assert Set(vals)==orig
        println("T$m verified fraction by fraction against the archived table")
    end
end
function main()
    yy,ns=readnorms(file);nt=Threads.nthreads()
    @assert ns==1+1+2+8+113+11219
    z=Vector{Any}(undef,nt)
    Threads.@threads for i=1:nt
        z[i]=pass(yy,(length(yy)*(i-1)÷nt+1):(length(yy)*i÷nt),ns)
    end
    cert=z[1].cert;occ=z[1].occ
    for a in z[2:end]
        occ .|= a.occ
        for i in eachindex(cert);cert[i]==0 && (cert[i]=a.cert[i]);end
    end
    for a in (:largest,:prefix)
        v=z[argmax([getproperty(o,a) for o in z])]
        println(a," = ",getproperty(v,a)," at ",decode(yy[a==:largest ? v.bestidx : v.preidx]))
    end
    @assert sum(a->a.N,z)==3093654628800
    v6=Set{Rational{Int}}()
    for p in findall(occ);a,b=Tuple(p);push!(v6,a//b,b//a);end
    writevalues(6,v6)
    v7=Dict{Rational{Int},NTuple{3,Int}}()
    for p in findall(!iszero,cert)
        a,b=Tuple(p);idx=Int(cert[p])
        get!(v7,a//b,(idx,a,b));get!(v7,b//a,(idx,b,a))
    end
    @assert issubset(v6,keys(v7))
    writevalues(7,keys(v7))
    open("T7_sources.tsv","w") do io
        println(io,"p\tq\tp_unreduced\tq_unreduced\tnormal")
        for x in sort!(collect(keys(v7)))
            i,a,b=v7[x]
            println(io,join((numerator(x),denominator(x),a,b,join(decode(yy[i]),',')),'\t'))
        end
    end
    println("T7 witness sources ",length(unique(first.(values(v7)))))
end
if abspath(PROGRAM_FILE)==(@__FILE__)
    @time main()
end
