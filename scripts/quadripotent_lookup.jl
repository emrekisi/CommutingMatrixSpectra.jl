# Reconstruct an isolated coefficient vector in Q(omega) from a modular orbit key.
# julia quadripotent_lookup.jl M HEXKEY
# julia quadripotent_lookup.jl M --shard PATH_TO_MANIFEST SHARD_NUMBER RECORD_NUMBER
module QuadripotentLookup
include("quadripotent_limit.jl")
include(joinpath(@__DIR__,"..","src","CommutingMatrixSpectra.jl"))
using SHA
const K=QuadripotentLimit
const Q=K.Q
const CMS=CommutingMatrixSpectra
const E=CMS.Eis
const ALPHABET=[E(0),E(1),CMS.ω,CMS.ω^2]
exactrow(code)=[ALPHABET[Int(ch-'0')+1] for ch in code]

function decode_exponents(key,m)
    out=zeros(Int,m+1)
    for i in m+1:-1:2
        out[i]=Int(key&0x7fff)
        key>>=15
    end
    key==0 && issorted(out) && maximum(out)<K.L || error("invalid projective key")
    out
end

function lookup(m,key::UInt128)
    2<=m<=5 || error("M must lie between two and five")
    exponent=decode_exponents(key,m)
    K.compact_key!(copy(exponent))==key || error("noncanonical key")
    n=[powermod(K.generator,e,Q.P) for e in exponent]
    all(n.!=0) || error("zero normal coordinate")
    codes=Q.row_codes(m+1)
    rootrows=String[]
    reduced=zeros(Int,0,m+1)
    incidence=Bool[]
    for code in codes
        row=Q.decode(code)
        member=mod(sum(row.*n),Q.P)==0
        push!(incidence,member)
        member && length(rootrows)<m || continue
        R,piv=Q.rref(vcat(reduced,permutedims(row)))
        if length(piv)>length(rootrows)
            push!(rootrows,code)
            reduced=R
        end
    end
    length(rootrows)==m || error("the key is not an isolated quadripotent solution")
    B=reduce(vcat,(permutedims(exactrow(s)) for s in rootrows))
    A=B[:,1:m]
    t=B[:,m+1]
    det=CMS.BasisCounts.minor_det(A)
    iszero(det) && error("inadmissible affine chart")
    coeff=map(1:m) do i
        copyA=copy(A)
        copyA[:,i]=t
        CMS.BasisCounts.minor_det(copyA)/det
    end
    all(!iszero,coeff) || error("zero coefficient")
    for (i,code) in pairs(codes)
        v=exactrow(code)
        (sum(v[j]*coeff[j] for j in 1:m)==last(v)) == incidence[i] || error("exact incidence mismatch")
    end
    (basis=rootrows,coeff=coeff,incidences=count(incidence))
end

function shard_key(m,manifest,s,r)
    lines=readlines(manifest)
    1<=s<=K.NPART && 1<=r || error("invalid shard/record")
    cells=split(lines[s+1],'\t')
    parse(Int,cells[1])==m && parse(Int,cells[2])==1 && parse(Int,cells[6])==s || error("expected a full manifest")
    retained=parse(Int,cells[8])
    r<=retained || error("record exceeds shard")
    file=manifest*".shard$(lpad(s,3,'0')).bin"
    filesize(file)==retained*sizeof(UInt128) || error("invalid shard size")
    open(io->bytes2hex(sha256(io)),file)==cells[10] || error("shard hash mismatch")
    key=open(file) do io
        seek(io,(r-1)*sizeof(UInt128))
        ltoh(read(io,UInt128))
    end
    K.shard(key)==s || error("wrong shard")
    key
end

# In the package's exact representation sqrt(-3)=1+2omega.
coordinates(c)=(c.a+c.b,2*c.b)
function report(m,key)
    a=lookup(m,key)
    cs=join([join(coordinates(c),',') for c in a.coeff],';')
    println(join((m,string(key;base=16),join(a.basis,','),cs,a.incidences),'\t'))
end
if abspath(PROGRAM_FILE)==@__FILE__
    length(ARGS) in (2,5) || error("usage: M KEY or M --shard MANIFEST SHARD RECORD")
    m=parse(Int,ARGS[1])
    key = if length(ARGS)==2
        parse(UInt128,ARGS[2];base=16)
    else
        ARGS[2]=="--shard" || error("expected --shard")
        shard_key(m,ARGS[3],parse(Int,ARGS[4]),parse(Int,ARGS[5]))
    end
    println("inputs\tcanonical_key_hex\tbasis_rows\tcoefficients_as_a_b_in_a_plus_b_weight_omega\tadmitted_directions")
    report(m,key)
end
end
