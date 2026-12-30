include("trip.jl")
include("witness7.jl")
# An upper bound test for the global maximum of 1+||c||_1 at m=7.
# If the sum exceeds 1819, then some absolute coordinate exceeds 1819/7.
# For all y, sum(y)<=454, so its scalar-product denominator can only be 1.
function maxima()
    yy,ns=readnorms(file)
    allmax=fill(0//1,6)
    for k in yy
        w=decode(k);p=findfirst(!iszero,w)
        if p!=7
            allmax[7-p]=max(allmax[7-p],sum(w)//w[p])
        end
    end
    println("max scaling factors from T1 through T6: ",allmax)
    @assert maximum(sum(decode(k)) for k in yy)==454
    filter!(k->sum(decode(k))>=260,yy)
    scores=fill(0//1,length(yy)); certs=Vector{Any}(undef,length(yy))
    trials=zeros(Int,length(yy));nbs=zeros(Int,length(yy));nv=zeros(Int,length(yy));countu=zeros(Int,length(yy))
    Threads.@threads for i in eachindex(yy)
        local s,B,b,x
        y=decode(yy[i]); @assert all(>(0),y)
        v=Z[]; u=Z[]; bb=Z[]
        @inbounds for r in digits7
            a=dot7(r,y)
            if a==0
                z=findfirst(!iszero,r)
                if z!==nothing && r[z]>0; push!(v,r);end
            elseif a==1
                push!(u,r)
            elseif a>=260
                push!(bb,r)
            end
        end
        nv[i]=length(v);countu[i]=length(u)
        isempty(u) && continue
        l=length(v)
        M=Matrix{Int}(undef,7,7)
        M[:,1].=0;M[1,1]=1
        for a in 1:l-5,c in a+1:l-4,d in c+1:l-3,e in d+1:l-2,f in e+1:l-1,g in f+1:l
            idx=(a,c,d,e,f,g)
            @inbounds for t=1:6,h=1:7;M[h,t+1]=v[idx[t]][h];end
            R=lu!(M[2:end,2:end].//1;check=false); issuccess(R) || continue
            E=inv(R);nbs[i]+=1
            den=foldl(lcm,denominator.(E))
            ei=Int.(E.*den)
            for r in u,bv in bb
                s=dot7(bv,y)
                # Integer sums after clearing all denominators.
                z=ntuple(j->sum(h->ei[j,h]*(bv[h+1]-s*r[h+1]),1:6),6)
                trials[i]+=1
                any(iszero,z) && continue
                value=1+s+sum(abs,z)//den
                if value>scores[i]
                    B=copy(M);B[:,1]=collect(r); b=collect(bv)
                    x=vcat(s//1,collect(z).//den)
                    @assert B*x==b
                    certs[i]=(s,B,b,x); scores[i]=value
                end
            end
        end
    end
    i=argmax(scores)
    s,B,b,x=certs[i]
    @assert scores[i]>=1820
    println("normals over threshold ",length(yy)," with denominator one ",count(>(0),countu)," max perpendicular row count ",maximum(nv)," independent bases ",sum(nbs)," systems checked ",sum(trials))
    println("Max scale factor ",scores[i]," vector ",x," determinant ",det(B.//1))
    println("B=",B," b=",b)
    open("T7_scaling.tsv","w") do io
        println(io,"coordinate\tcoefficients\tbasis_rows\tassigned_values\tabs_det")
        record(io,s//1,B,b,x)
    end
end
@time maxima()
