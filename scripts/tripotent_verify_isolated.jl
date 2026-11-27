# Independent membership and small-case completeness checks.
# julia scripts/tripotent_verify_isolated.jl results
# With --six, every record of the six-input compressed catalogue is checked.
include(joinpath(@__DIR__,"tripotent_isolated.jl"))
using .TripotentIsolated: pack,unpack,read_varint

function ternary_rows(n)
    rows=NTuple{n,Int}[]
    for r in Iterators.product(ntuple(_->-1:1,n)...)
        i=findfirst(!iszero,r)
        !isnothing(i) && r[i]>0 && push!(rows,r)
    end
    rows
end

# Fraction-free Bareiss determinant. Used only for m <= 4.
function determinant(a)
    n=size(a,1)
    n==0 && return 1
    b=copy(a)
    sign=1
    old=1
    for k in 1:n-1
        if b[k,k]==0
            j=findfirst(i->b[i,k]!=0,k+1:n)
            isnothing(j) && return 0
            j+=k
            b[k,:],b[j,:]=b[j,:],b[k,:]
            sign=-sign
        end
        pivot=b[k,k]
        for i in k+1:n, j in k+1:n
            b[i,j]=div(pivot*b[i,j]-b[i,k]*b[k,j],old)
        end
        old=pivot
    end
    sign*b[n,n]
end

function direct_bases(::Val{M}) where M
    rows=ternary_rows(M)
    result=Set{UInt64}()
    rhs=collect(Iterators.product(ntuple(_->-1:1,M)...))
    B=zeros(Int,M,M)
    function process()
        d=determinant(B)
        iszero(d) && return
        adj=[(-1)^(i+j)*determinant(B[[k for k in 1:M if k!=j],[k for k in 1:M if k!=i]]) for i in 1:M,j in 1:M]
        for b in rhs
            a=ntuple(i->sum(j->adj[i,j]*b[j],1:M),M)
            any(iszero,a) && continue
            w=sort!([abs.(a)...,abs(d)])
            g=reduce(gcd,w)
            push!(result,pack(div.(w,g)))
        end
    end
    function select_row(k,first)
        if k>M
            process()
            return
        end
        for j in first:length(rows)-(M-k)
            for c in 1:M
                B[k,c]=rows[j][c]
            end
            select_row(k+1,j+1)
        end
    end
    select_row(1,1)
    result
end

# Split an orthogonality equation into two short, independent signed sums.
# If the rank over F_2 is sufficient, no other elimination is needed.
# In all remaining cases F_251 certifies the rank exactly: every square
# ternary minor of order <= 6 has absolute value <= 6^3 = 216.
struct RankWorkspace{L,R}
    lhs::Vector{NTuple{L,Int}}
    rhs::Vector{NTuple{R,Int}}
    bits_l::Vector{UInt8}
    bits_r::Vector{UInt8}
    head::Vector{Int}
    next::Vector{Int}
    occupied::Vector{Int}
    relation_l::Vector{Int}
    relation_r::Vector{Int}
    binary_basis::Vector{UInt8}
    modular_basis::Matrix{Int}
    row::Vector{Int}
    inverses::Vector{Int}
end

function rank_workspace(::Val{L},::Val{R}) where {L,R}
    lhs=vec(collect(Iterators.product(ntuple(_->-1:1,L)...)))
    rhs=NTuple{R,Int}[ntuple(_->0,R)]
    append!(rhs,ternary_rows(R))
    bits_l=[UInt8(sum((Int(v[i]!=0) << (i-1)) for i in 1:L)) for v in lhs]
    bits_r=[UInt8(sum((Int(v[i]!=0) << (L+i-1)) for i in 1:R)) for v in rhs]
    n=L+R
    RankWorkspace(lhs,rhs,bits_l,bits_r,zeros(Int,2*7*255+1),zeros(Int,length(lhs)),
                  zeros(Int,length(lhs)),zeros(Int,length(lhs)*length(rhs)),zeros(Int,length(lhs)*length(rhs)),
                  zeros(UInt8,n),zeros(Int,n,n),zeros(Int,n),[invmod(i,251) for i in 1:250])
end

@inline function half_sum(row::NTuple{K,Int}, w::NTuple{N,Int}, start) where {K,N}
    s=0
    @inbounds for j in 1:K
        s+=row[j]*w[j+start]
    end
    s
end

function check_rank!(d::RankWorkspace{L,R}, w) where {L,R}
    n=L+R
    @inbounds for i in d.occupied
        i>0 && (d.head[i]=0)
    end
    @inbounds for i in eachindex(d.lhs)
        s=7*255+1+half_sum(d.lhs[i],w,0)
        d.next[i]=d.head[s]
        d.head[s]=i
        d.occupied[i]=s
    end
    fill!(d.binary_basis,0x00)
    nrank=0
    matches=0
    @inbounds for j in eachindex(d.rhs)
        s=7*255+1-half_sum(d.rhs[j],w,L)
        i=d.head[s]
        while i!=0
            bits=d.bits_l[i]|d.bits_r[j]
            if bits!=0
                matches+=1
                d.relation_l[matches]=i
                d.relation_r[matches]=j
            end
            while bits!=0
                q=trailing_zeros(bits)+1
                p=d.binary_basis[q]
                if iszero(p)
                    d.binary_basis[q]=bits
                    nrank+=1
                    nrank==n-1 && return 2
                    break
                end
                bits⊻=p
            end
            i=d.next[i]
        end
    end
    fill!(d.modular_basis,0)
    nrank=0
    @inbounds for k=1:matches
        a=d.lhs[d.relation_l[k]]
        b=d.rhs[d.relation_r[k]]
        for j in 1:L
            d.row[j]=mod(a[j],251)
        end
        for j in 1:R
            d.row[j+L]=mod(b[j],251)
        end
        for q=1:n
            coeff=d.row[q]
            iszero(coeff) && continue
            if d.modular_basis[q,q]==0
                inv=d.inverses[coeff]
                for j=q:n
                    d.modular_basis[q,j]=mod(d.row[j]*inv,251)
                end
                nrank+=1
                nrank==n-1 && return 251
                break
            end
            for j=q+1:n
                d.row[j]=mod(d.row[j]-coeff*d.modular_basis[q,j],251)
            end
        end
    end
    error("primitive normal does not have full ternary orthogonal rank: $w")
end

function audit(path::String,::Val{N}) where N
    ws=rank_workspace(Val(fld(N,2)),Val(cld(N,2)))
    fast=0
    slow=0
    raw=falses(256,256)
    ts=time()
    seen=N<=5 ? Set{UInt64}() : nothing
    prior=zero(UInt64)
    function check(w)
        first(w)>0 && issorted(w) && reduce(gcd,w)==1 || error("not a canonical primitive normal")
        key=pack(w)
        key>prior || error("canonical table is out of order")
        prior=key
        !isnothing(seen) && push!(seen,key)
        for i in 1:N-1,j in i+1:N
            raw[w[i],w[j]]=true
        end
        if check_rank!(ws,w)==2
            fast+=1
        else
            slow+=1
        end
    end
    open(path,"r") do f
        if endswith(path,".dvar")
            h=split(readline(f),'\t')
            h[1]=="tripotent-isolated-v1" && parse(Int,h[2])==N || error("bad packed header")
            k=zero(UInt64)
            for _ in 1:parse(Int,h[3])
                k+=read_varint(f)
                check(unpack(k,N))
            end
            eof(f) || error("unexpected trailing records")
        else
            readline(f)==join(("w$j" for j in 1:N),'\t') || error("bad TSV header")
            for line in eachline(f)
                fields=split(line,'\t')
                length(fields)==N || error("bad TSV column count")
                check(ntuple(j->parse(Int,fields[j]),N))
            end
        end
    end
    if !isnothing(seen)
        seen==direct_bases(Val(N-1)) || error("direct determinant enumeration differs")
    end
    vals=Set{Rational{Int}}()
    for ij in findall(raw)
        a,b=Tuple(ij)
        push!(vals,a//b,b//a)
    end
    println("m=$(N-1) rank_certificates=$(fast+slow) F2=$fast F251=$slow magnitudes=$(length(vals)) extreme=$(maximum(vals)) direct_basis_comparison=$(!isnothing(seen)) seconds=$(round(time()-ts;digits=2))")
end

length(ARGS) in (1,2) && (length(ARGS)==1 || ARGS[2]=="--six") || error("julia tripotent_verify_isolated.jl RESULTS [--six]")
for m in 2:(length(ARGS)==2 ? 6 : 5)
    ext=m==6 ? ".dvar" : ".tsv"
    audit(joinpath(ARGS[1],"tripotent_isolated_m$m$ext"),Val(m+1))
end

