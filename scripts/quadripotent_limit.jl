# Disk-partitioned exact enumeration of the last rank from codimension-two parents.
# julia -t 2 scripts/quadripotent_limit.jl M PARENTS.tsv SUMMARY.tsv [stride] [work_directory]
# A stride above one visits only the specified deterministic sample of parent orbits.
module QuadripotentLimit
include("quadripotent_catalogue.jl")
using SHA
const Q=QuadripotentCatalogue
const L=div(Q.P-1,3)
const generator=first(x for x in 2:Q.P-1 if all(q->powermod(x,div(Q.P-1,q),Q.P)!=1,(2,3,5,7,13)))
const LOGCLASS=let table=fill(-1,Q.P), a=1
    for exponent in 0:Q.P-2
        table[a+1]=mod(exponent,L)
        a=mod(a*generator,Q.P)
    end
    table
end

# Each nonzero field element modulo multiplication by cube roots is one
# cyclic exponent modulo L. A projective vector up to monomial changes is
# therefore a multiset of exponents up to simultaneous cyclic translation.
function compact_key!(x)
    sort!(x)
    d=length(x)
    best=typemax(UInt128)
    for i in 1:d
        i>1 && x[i]==x[i-1] && continue
        value=UInt128(0)
        for k in (i+1):d
            value=(value<<15)|UInt128(x[k]-x[i])
        end
        for k in 1:i-1
            value=(value<<15)|UInt128(x[k]-x[i]+L)
        end
        best=min(best,value)
    end
    best
end

function orbit_weight(key,d)
    a=zeros(Int,d)
    for i in d:-1:2
        a[i]=Int(key&0x7fff)
        key>>=15
    end
    counts=Dict{Int,Int}()
    for x in a
        counts[x]=get(counts,x,0)+1
    end
    mult=count(t->all(k->get(counts,mod(k+t,L),0)==counts[k],keys(counts)),keys(counts))
    div(factorial(d)*3^(d-1),mult*prod(factorial,values(counts)))
end

const NPART=128
function shard(key)
    a=UInt64(key&typemax(UInt64)) ⊻ (UInt64(key>>64)*0x9e3779b97f4a7c15)
    a=(a ⊻ (a>>30))*0xbf58476d1ce4e5b9
    a=(a ⊻ (a>>27))*0x94d049bb133111eb
    1+Int((a ⊻ (a>>31))&UInt64(NPART-1))
end

function source_data(m,path,::Val{D}) where D
    codes=Q.row_codes(D)
    rows=Q.decode.(codes)
    idx=Dict(c=>i for (i,c) in pairs(codes))
    parents=Vector{NTuple{D-2,Int}}()
    for line in Iterators.drop(eachline(path),1)
        r,dim,orbit,c=split(line,'\t')
        parse(Int,r)==m-1 || continue
        push!(parents,Tuple(idx[s] for s in split(c,',')))
    end
    # Four quadripotents: validate the small full rank. For five, the parent
    # count is also independently reproducible from the all-rank generator.
    expected=Dict(2=>2,3=>12,4=>506,5=>352764)
    length(parents)==expected[m] || error("incomplete or wrong parent catalogue")
    parents,rows,[Tuple(v) for v in rows]
end

function write_pass(m,path,root,stride,::Val{D}) where D
    parents,rows,table=source_data(m,path,Val(D))
    selected=1:stride:length(parents)
    workers=Threads.nthreads()
    emitted=zeros(Int64,workers)
    Threads.@threads :static for worker in 1:workers
        file(p)=joinpath(root,"worker-$(worker)-$(p).bin")
        streams=[open(file(s),"w") for s in 1:NPART]
        buckets=[UInt128[] for s in 1:NPART]
        stamps=zeros(Int,Q.P+1)
        x=zeros(Int,D)
        try
            for pos in worker:workers:length(selected)
                id=selected[pos]
                M=reduce(vcat,(permutedims(rows[j]) for j in parents[id]))
                W,piv=Q.rref(M)
                C=Q.orthogonal(W,piv)
                c1=ntuple(i->C[1,i],D)
                c2=ntuple(i->C[2,i],D)
                for v in table
                    t1=mod(sum(v[i]*c1[i] for i in 1:D),Q.P)
                    t2=mod(sum(v[i]*c2[i] for i in 1:D),Q.P)
                    iszero(t1)&&iszero(t2)&&continue
                    slope=iszero(t2) ? Q.P : mod(t1*Q.INV[t2+1],Q.P)
                    stamps[slope+1]==id && continue
                    stamps[slope+1]=id
                    admissible=true
                    for i in 1:D
                        val=slope==Q.P ? c2[i] : mod(c1[i]-slope*c2[i],Q.P)
                        if iszero(val)
                            admissible=false
                            break
                        end
                        x[i]=LOGCLASS[val+1]
                    end
                    admissible || continue
                    key=compact_key!(x)
                    s=shard(key)
                    push!(buckets[s],key)
                    emitted[worker]+=1
                    if length(buckets[s])==1024
                        write(streams[s],buckets[s])
                        empty!(buckets[s])
                    end
                end
            end
        finally
            for s in 1:NPART
                write(streams[s],buckets[s])
                close(streams[s])
            end
        end
    end
    (parents=length(parents),visited=length(selected),direction_trials=length(selected)*length(rows),emitted=sum(emitted))
end

function summarize(m,root,output,info,stride;keep=false)
    total_orbits=0
    total_labelled=Int128(0)
    total_raw=0
    d=m+1
    maximum_shard=0
    io=IOBuffer()
    println(io,"m\tstride\tparent_orbits\tvisited_parents\tdirection_trials\tshard\traw_keys\tdistinct_normals\tlabelled_normals\tsha256")
    for s in 1:NPART
        paths=[joinpath(root,"worker-$(w)-$(s).bin") for w in 1:Threads.nthreads()]
        raw=sum(filesize,paths)÷sizeof(UInt128)
        total_raw+=raw
        maximum_shard=max(maximum_shard,raw*sizeof(UInt128))
        values=Vector{UInt128}(undef,raw)
        offset=1
        for file in paths
            n=filesize(file)÷sizeof(UInt128)
            open(file,"r") do f
                read!(f,view(values,offset:offset+n-1))
            end
            offset+=n
            rm(file)
        end
        sort!(values;alg=QuickSort)
        unique!(values)
        weight=sum((Int128(orbit_weight(key,d)) for key in values);init=Int128(0))
        # The retained catalogue uses little-endian UInt128 records on every host.
        portable=htol.(values)
        digest=bytes2hex(sha256(reinterpret(UInt8,portable)))
        total_labelled+=weight
        total_orbits+=length(values)
        println(io,join((m,stride,info.parents,info.visited,info.direction_trials,s,raw,length(values),weight,digest),'\t'))
        if keep
            target=output*".shard$(lpad(s,3,'0')).bin"
            open(f->write(f,portable),target,"w")
        end
    end
    total_raw==info.emitted || error("spool is incomplete")
    write(output,take!(io))
    println("m=$m stride=$stride visited=$(info.visited)/$(info.parents) trials=$(info.direction_trials) emitted=$(info.emitted) spool_bytes=$(16*info.emitted) largest_shard_bytes=$maximum_shard distinct_orbits=$total_orbits labelled_normals=$total_labelled")
    (total_orbits,total_labelled)
end

function run(m,source,output,stride=1,work=tempdir();keep=false)
    2<=m<=5 && stride>=1 || error("require 2 <= m <= 5 and a positive stride")
    mkpath(dirname(abspath(output)))
    mkpath(work)
    mktempdir(work) do dir
        elapsed=@elapsed info=write_pass(m,source,dir,stride,Val(m+1))
        elapsed_merge=@elapsed totals=summarize(m,dir,output,info,stride;keep)
        println("generate_seconds=$(round(elapsed;digits=3)) merge_seconds=$(round(elapsed_merge;digits=3)) threads=$(Threads.nthreads())")
        if stride==1 && m<5
            @assert totals==Dict(2=>(3,90),3=>(46,20088),4=>(7701,65478456))[m]
        end
    end
end

if abspath(PROGRAM_FILE)==@__FILE__
    length(ARGS) in 3:5 || error("usage: quadripotent_limit.jl M PARENTS.tsv SUMMARY.tsv [stride] [work-directory]")
    run(parse(Int,ARGS[1]),ARGS[2],ARGS[3],length(ARGS)>=4 ? parse(Int,ARGS[4]) : 1,
        length(ARGS)>=5 ? ARGS[5] : tempdir();keep=get(ENV,"QUADRIPOTENT_KEEP_SHARDS","0")=="1")
end
end
