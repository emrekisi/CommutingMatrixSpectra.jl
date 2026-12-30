# Materialize every ternary direction orthogonal to each possible
# seven-entry primitive left normal, and verify rank 6 in exact integers.
include("trip.jl")
balanced(s,n)=ntuple(i->begin a=div(s+(3^n-1)÷2,3^(i-1));a-3*div(a,3)-1 end,n)
const ux=[balanced(i,3) for i=-13:13]
const vx=[balanced(i,4) for i=0:40]
const rowvec=[balanced(i,7) for i=1:1093]
function section(yy,ids,chunk)
    head=zeros(Int,1025);prev=zeros(Int,27)
    buf=Vector{UInt16}(undef,365);A=zeros(Int,6,6);row=zeros(Int,6)
    total=zeros(Int,365);maxN=0;labelled=Int128(0);pairs=Int128(0)
    open(chunk,"w") do io
        @inbounds for ix in ids
            w=decode(yy[ix])
            for p=1:27
                h=513+sum(z->ux[p][z]*w[z],1:3)
                prev[p]=head[h];head[h]=p
            end
            n=0
            for j=1:41
                h=513-sum(z->vx[j][z]*w[z+3],1:4)
                i=head[h]
                while i!=0
                    code=i-14+27*(j-1)
                    if code>0
                        n+=1;buf[n]=code
                    end
                    i=prev[i]
                end
            end
            for p=1:27
                h=513+sum(z->ux[p][z]*w[z],1:3)
                head[h]=0
            end
            @assert 6<=n<=364
            fill!(A,0); nr=0
            for i=1:n
                t=rowvec[buf[i]]
                @assert sum(z->w[z]*t[z],1:7)==0
                nr==6 && continue
                for k=1:6;row[k]=t[k];end
                for k=1:6
                    b=row[k];b==0 && continue
                    a=A[k,k]
                    if a==0
                        for h=k:6; A[k,h]=row[h];end
                        nr+=1
                        buf[i],buf[nr]=buf[nr],buf[i]
                        break
                    end
                    for h=k+1:6;row[h]=a*row[h]-b*A[k,h];end
                end
            end
            @assert nr==6
            # Binary block: an unsigned 16-bit count, then n unsigned 16-bit codes.
            write(io,UInt16(n));unsafe_write(io,Ptr{UInt8}(pointer(buf)),UInt(2n))
            total[n]+=1;maxN=max(n,maxN)
            k=count(!iszero,w); mult=(1<<(k-1))*factorial(7)
            run=1
            for j=2:7
                if w[j]==w[j-1];run+=1;mult÷=run;else;run=1;end
            end
            labelled+=mult
            pairs+=mult*n
        end
    end
    (;total,maxN,labelled,pairs)
end
function planecheck()
    yy,ns=readnorms(file);n=length(yy)
    nt=Threads.nthreads();out=Vector{Any}(undef,nt)
    Threads.@threads for h=1:nt
        out[h]=section(yy,1+(h-1)*n÷nt:h*n÷nt,"T7_sub$(h).tmp")
    end
    hist=sum(o.total for o in out)
    @assert sum(hist)==n
    println("T7 primitive hyperplane keys ",n," labelled hyperplanes ",sum(o.labelled for o in out)," directions in records ",sum(i*hist[i] for i=1:length(hist))," records with only six directions ",hist[6]," max directions ",maximum(o.maxN for o in out))
    open("T7_histogram.tsv","w") do io
        println(io,"directions_in_hyperplane\tnormals")
        for i in eachindex(hist);hist[i]>0 && println(io,i,'\t',hist[i]);end
    end
    open("T7_planes.bin","w") do f
        for h=1:nt
            chunk="T7_sub$(h).tmp"
            write(f,read(chunk));rm(chunk)
        end
    end
    open("T7_normals.dvar","w") do io
        println(io,"tripotent-isolated-v1\t7\t$n")
        old=UInt64(0)
        for k in yy
            @assert k>old
            v=k-old
            while v>=0x80
                write(io,UInt8((v&0x7f)|0x80)); v>>=7
            end
            write(io,UInt8(v));old=k
        end
    end
    println("planes SHA256 ",bytes2hex(open(sha256,"T7_planes.bin")))
end
@time planecheck()
