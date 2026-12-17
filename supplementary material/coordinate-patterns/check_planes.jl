# Independent validation of the materialized H_y records. No floating point or modular arithmetic.
include("trip.jl")
function checkdet!(M)
    d=1
    @inbounds for j=1:6
        t=j
        while t<=6 && M[t,j]==0;t+=1;end
        t==7 && return false
        if t!=j
            for k=j:6;M[t,k],M[j,k]=M[j,k],M[t,k];end
        end
        for h=j+1:6,k=j+1:6
            M[h,k]=div(M[h,k]*M[j,j]-M[h,j]*M[j,k],d)
        end
        d=M[j,j]
    end
    true
end
function verifyall()
    yy,ns=readnorms(file)
    data=reinterpret(UInt16,read("T7_planes.bin"))
    @assert length(data)==length(yy)+79665669
    offs=Vector{Int}(undef,length(yy));a=1
    for i in eachindex(yy);offs[i]=a;a+=1+data[a];end
    @assert a==length(data)+1
    L=vec(collect(Iterators.product(ntuple(_->-1:1,7)...)))[1095:end]
    @assert length(L)==1093
    A=vec(collect(Iterators.product(ntuple(_->-1:1,4)...)))
    B=vec(collect(Iterators.product(ntuple(_->-1:1,3)...)))
    Threads.@threads for block=1:48
        seen=zeros(Int,1093); h=zeros(Int,1025);R=zeros(Int,6,6)
        @inbounds for i=(block-1)*length(yy)÷48+1:block*length(yy)÷48
            y=decode(yy[i]); start=offs[i]; n=Int(data[start])
            for k=1:n
                j=Int(data[start+k]); @assert 1<=j<=1093 && seen[j]!=i
                seen[j]=i
                @assert sum(z->L[j][z]*y[z],1:7)==0
                if k<=6
                    for z=1:6;R[k,z]=L[j][z];end
                end
            end
            @assert checkdet!(R)
            for b in B;h[513+sum(t->b[t]*y[t+4],1:3)]+=1;end
            expected=0
            for r in A;expected+=h[513-sum(t->r[t]*y[t],1:4)];end
            for b in B;h[513+sum(t->b[t]*y[t+4],1:3)]=0;end
            @assert expected==2n+1
        end
    end
    println("Verified ",length(yy)," planes, ",length(data)-length(yy)," incidences, all ranks and opposite split counts.")
end
@time verifyall()
