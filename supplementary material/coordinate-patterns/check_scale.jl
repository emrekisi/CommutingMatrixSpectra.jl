# Alternative verification of the seven-input scaling maximum with integer arithmetic.
# Uses the plane incidences and an adjugate in place of 6-by-6 rational elimination.
include("trip.jl")
const allternary=vec(collect(Iterators.product(ntuple(i->-1:1,7)...)))
const dirs7=allternary[1095:end]
function inverse7!(B,M)
    @inbounds for i=1:7,j=1:7
        M[i,j]=B[i,j];M[i,j+7]=Int(i==j)
    end
    old=1
    @inbounds for k=1:7
        j=k
        while j<=7 && M[j,k]==0;j+=1;end
        j>7 && return 0
        if j!=k
            for i=1:14;M[j,i],M[k,i]=M[k,i],M[j,i];end
        end
        a=M[k,k]
        for i=1:7
            i==k && continue
            q=M[i,k]
            for t=1:14
                t==k && continue
                M[i,t]=div(a*M[i,t]-q*M[k,t],old)
            end
            M[i,k]=0
        end
        old=a
    end
    @inbounds for i=1:7,j=1:7
        @assert sum(k->B[i,k]*M[k,j+7],1:7)==(i==j ? old : 0)
    end
    old
end
function block(word,todo)
    winners=Set{NTuple{7,Rational{Int}}}();tested=0;B=zeros(Int,7,7);M=zeros(Int,7,14);nb=0;maxcoeff=0//1
    for (key,pos) in todo
        w=decode(key); n=Int(word[pos]);@assert n<=8
        u=NTuple{7,Int}[];b=NTuple{7,Int}[]
        for v in allternary
            p=sum(i->v[i]*w[i],1:7)
            p==1 && push!(u,v)
            p>=260 && push!(b,v)
        end
        for f=0:(1<<n)-1
            count_ones(f)==6 || continue
            j=1
            for h=1:n
                isodd(f>>(h-1)) || continue
                j+=1
                r=dirs7[word[pos+h]]
                for i=1:7;B[i,j]=r[i];end
            end
            for v in u
                for i=1:7;B[i,1]=v[i];end
                d=inverse7!(B,M)
                d==0 && continue
                nb+=1
                for a in b
                    tested+=1
                    z=ntuple(i->sum(j->M[i,j+7]*a[j],1:7),7)
                    any(iszero,z) && continue
                    sc=sum(abs,z)
                    if sc>=1819*abs(d)
                        @assert sc==1819*abs(d)
                        push!(winners,Tuple(sort!(abs.(collect(z).//d))))
                    end
                end
            end
        end
    end
    tested,nb,winners
end
function verify()
    yy,_=readnorms(file)
    word=reinterpret(UInt16,read("T7_planes.bin"))
    todo=Tuple{UInt64,Int}[];p=1
    for y in yy
        s=sum(decode(y));@assert s<=454
        s>=260 && push!(todo,(y,p))
        p+=1+word[p]
    end
    @assert p==length(word)+1 && length(todo)==154617
    ans=Vector{Any}(undef,64)
    Threads.@threads for h=1:64
        ans[h]=block(word,@view todo[h:64:end])
    end
    tested=sum(a[1] for a in ans)
    @assert tested==5551428
    W=sort!(collect(union([a[3] for a in ans]...)))
    println("Independent check: ",tested," right hand sides from ",sum(a[2] for a in ans)," bases. Max sum = 1819. Maximizing patterns = ",length(W))
    total=0
    open("T7_maximizers.tsv","w") do io
        println(io,"sorted_absolute_values\tmultiplicity")
        for v in W
            k=2^7*factorial(7)
            for e in unique(v);k÷=factorial(count(==(e),v));end
            total+=k
            println(io,join((denominator(t)==1 ? string(numerator(t)) : string(numerator(t),"/",denominator(t)) for t in v),','),'\t',k)
        end
    end
    println("Number of distinct signed ordered maximizers: ",total)
end
@time verify()
