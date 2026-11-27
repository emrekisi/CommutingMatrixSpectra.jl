# Isolated coefficients for tripotent inputs and target. Standard-library Julia.
# Usage: julia scripts/tripotent_isolated.jl INPUT_COUNT OUTPUT.tsv [FIRST LAST]
# A .dvar output uses lossless delta coding. Decode with --unpack FILE.dvar OUT.tsv.
# FIRST and LAST are inclusive indices of first intersecting hyperplanes.
# Partial ranges write a separate table; the union of a partition is exhaustive.
module TripotentIsolated

struct RayData{N,B}
    gap::NTuple{N,Int}
    support::UInt8
    values::Vector{Int16}
    zero::NTuple{B,UInt64}
end

struct SectionData{N,B}
    forms::Vector{NTuple{N,Int}}
    rays::Vector{RayData{N,B}}
    ray_index::Dict{UInt64,Int}
    solutions::Set{UInt64}
    sections::Vector{Int}
end

# Coordinates of a primitive normal in sorted order are cumulative gap sums.
# Every coordinate is a minor of a ternary m by (m+1) matrix, up to division
# by their common gcd. Hadamard gives at most 216 for m <= 6.
function pack(weights)
    key = zero(UInt64)
    for x in weights
        0 <= x <= 255 || error("coordinate exceeds proven packing bound")
        key = (key << 8) | UInt64(x)
    end
    key
end

unpack(key::UInt64, n::Int) = ntuple(i -> Int((key >> (8*(n-i))) & 0xff), n)

function crossing_forms(::Val{N}) where N
    forms = NTuple{N,Int}[]
    for row in Iterators.product(ntuple(_ -> -1:1,N)...)
        left = findfirst(!iszero,row)
        (isnothing(left) || row[left] < 0) && continue
        h = ntuple(j -> sum(row[k] for k in j:N),N)
        minimum(h) < 0 < maximum(h) && push!(forms,h)
    end
    # Fewer nonzero evaluations first. Any fixed order is valid.
    sort!(forms; by=h -> (count(!iszero,h), h))
end

function insert_ray!(ctx::SectionData{N,B}, gap::NTuple{N,Int}) where {N,B}
    key = pack(gap)
    id = get(ctx.ray_index,key,0)
    iszero(id) || return id
    values = Int16[sum(h[i]*gap[i] for i in 1:N) for h in ctx.forms]
    bits = zeros(UInt64,B)
    for i in eachindex(values)
        iszero(values[i]) && (bits[((i-1) >> 6)+1] |= UInt64(1) << ((i-1) & 63))
    end
    support = UInt8(sum(1 << (i-1) for i in 1:N if !iszero(gap[i])))
    push!(ctx.rays,RayData{N,B}(gap,support,values,Tuple(bits)))
    id = length(ctx.rays)
    ctx.ray_index[key] = id
    if gap[1]>0
        push!(ctx.solutions,pack(accumulate(+,gap)))
    end
    id
end

# For a subspace section of the nonnegative orthant, the smallest face
# containing two rays has support equal to the union of their supports.
function adjacent_edges(ctx, ids)
    edges = Tuple{Int,Int}[]
    for i in 1:length(ids)-1, j in i+1:length(ids)
        u, v = ids[i], ids[j]
        support = ctx.rays[u].support | ctx.rays[v].support
        any(k -> k != u && k != v && iszero(ctx.rays[k].support & ~support), ids) && continue
        push!(edges,(u,v))
    end
    edges
end

function intersection(a::NTuple{N,Int}, b::NTuple{N,Int}, ha::Int, hb::Int) where N
    # ha and hb have opposite signs; the positive combination lies in h^perp.
    p, q = abs(hb), abs(ha)
    z = ntuple(i -> p*a[i]+q*b[i],N)
    g = reduce(gcd,z)
    ntuple(i -> div(z[i],g),N)
end

function smallest_added(z::NTuple{B,UInt64}, p::NTuple{B,UInt64}) where B
    for k in eachindex(z)
        new = z[k] & ~p[k]
        iszero(new) || return 64*(k-1)+trailing_zeros(new)+1
    end
    0
end

function zero_set(ctx::SectionData{N,B}, ids) where {N,B}
    ntuple(B) do k
        a = typemax(UInt64)
        for i in ids
            a &= ctx.rays[i].zero[k]
        end
        a
    end
end

function final_section!(ctx::SectionData{N}, ids, last) where N
    length(ids)==2 || error("A pointed two-dimensional section has two extreme rays")
    a,b = ctx.rays[ids[1]],ctx.rays[ids[2]]
    # Repeated cuts can produce the same ray; only the earliest index is
    # compatible with the greedy basis of this ray's annihilating flats.
    # A set of the positive cut slopes identifies repeated cuts exactly.
    seen = Set{Tuple{Int16,Int16}}()
    for k in eachindex(ctx.forms)
        x, y = Int(a.values[k]), Int(b.values[k])
        x*y < 0 || continue
        g = gcd(x,y)
        slope = (Int16(div(abs(x),g)), Int16(div(abs(y),g)))
        slope in seen && continue
        push!(seen,slope)
        k>last || continue
        gap = intersection(a.gap,b.gap,x,y)
        gap[1]>0 || error("strict section lies in the chamber boundary")
        push!(ctx.solutions,pack(accumulate(+,gap)))
    end
end

function sections!(ctx::SectionData{N,B}, ids, zparent, last, dim, first_range) where {N,B}
    ctx.sections[dim]+=1
    dim==2 && return final_section!(ctx,ids,last)
    edges = adjacent_edges(ctx,ids)
    indices = dim==N ? first_range : last+1:length(ctx.forms)
    for h in indices
        positive = negative = false
        for i in ids
            v = ctx.rays[i].values[h]
            positive |= v>0
            negative |= v<0
            positive && negative && break
        end
        positive && negative || continue
        next = [i for i in ids if ctx.rays[i].values[h]==0]
        for (i,j) in edges
            a,b = ctx.rays[i],ctx.rays[j]
            x,y = Int(a.values[h]),Int(b.values[h])
            x*y < 0 || continue
            t = intersection(a.gap,b.gap,x,y)
            push!(next,insert_ray!(ctx,t))
        end
        length(next)>=dim-1 || error("missing extreme rays")
        zeros = zero_set(ctx,next)
        smallest_added(zeros,zparent)==h || continue
        sections!(ctx,next,zeros,h,dim-1,first_range)
    end
    nothing
end

function catalogue(::Val{N}, forms, ::Val{B}, first_range) where {N,B}
    ctx=SectionData{N,B}(forms,RayData{N,B}[],Dict{UInt64,Int}(),Set{UInt64}(),zeros(Int,N))
    ids = [insert_ray!(ctx,ntuple(j -> Int(i==j),N)) for i in 1:N]
    sections!(ctx,ids,ntuple(_->UInt64(0),B),0,N,first_range)
    ctx
end

function vector_count(w)
    m=length(w)-1
    # A distinct target weight gives one signed permutation orbit of m inputs.
    # Equivalently choose which of the m+1 distinct positions is denominator
    # in an ordered multiset of length m+1, then choose m signs.
    count = (2^m)*factorial(m+1)
    for a in unique(w)
        count = div(count,factorial(sum(==(a),w)))
    end
    count
end

function write_varint(io, x::UInt64)
    while x >= 0x80
        write(io,UInt8((x & 0x7f) | 0x80))
        x >>= 7
    end
    write(io,UInt8(x))
end

function read_varint(io)
    x = zero(UInt64)
    for shift in 0:7:63
        b = read(io,UInt8)
        shift == 63 && b > 1 && error("out-of-range delta")
        x |= UInt64(b & 0x7f) << shift
        b < 0x80 && return x
    end
    error("unterminated delta")
end

function write_heading(io,n)
    println(io,join(("w$i" for i in 1:n),'\t'))
end

function write_weights(io,w)
    for i in eachindex(w)
        i>1 && write(io,UInt8('\t'))
        print(io,w[i])
    end
    write(io,UInt8('\n'))
end

function unpack_file(input, output)
    abspath(input)==abspath(output) && error("choose a different output path")
    staged=tempname(dirname(abspath(output)))
    try
        open(input,"r") do src
            cols=split(chomp(readline(src)),'\t')
            length(cols)==3 && cols[1]=="tripotent-isolated-v1" || error("invalid header")
            n,count=parse.(Int,cols[2:3])
            3<=n<=7 && count>0 || error("invalid dimensions or record count")
            open(staged,"w") do dest
                write_heading(dest,n)
                key=zero(UInt64)
                for _ in 1:count
                    delta=read_varint(src)
                    newkey=key+delta
                    newkey>key && (newkey >> (8*n))==0 || error("invalid key order or width")
                    key=newkey
                    w=unpack(key,n)
                    first(w)>0 && issorted(w) && reduce(gcd,w)==1 || error("invalid weights")
                    write_weights(dest,w)
                end
                eof(src) || error("unexpected trailing records")
            end
        end
        mv(staged,output;force=true)
    finally
        isfile(staged) && rm(staged)
    end
end

function save_results(path, keys, n)
    staged = tempname(dirname(abspath(path)))
    try
        open(staged,"w") do io
            ordered=sort!(collect(keys))
            if endswith(lowercase(path),".dvar")
                println(io,"tripotent-isolated-v1\t",n,'\t',length(keys))
                last=zero(UInt64)
                for k in ordered
                    write_varint(io,k-last)
                    last=k
                end
            else
                write_heading(io,n)
                for k in ordered
                    write_weights(io,unpack(k,n))
                end
            end
        end
        mv(staged,path;force=true)
    finally
        isfile(staged) && rm(staged)
    end
end

function summary(keys,::Val{N}) where N
    occurring=falses(256,256)
    total=0
    for k in keys
        w=unpack(k,N)
        total+=vector_count(w)
        for i in 1:N-1, j in i+1:N
            occurring[w[i],w[j]]=true
        end
    end
    magnitudes=Set{Rational{Int}}()
    for ij in findall(occurring)
        a,b=Tuple(ij)
        push!(magnitudes,a//b,b//a)
    end
    (;total,magnitudes)
end

function run(m,path,lo=1,hi=typemax(Int))
    2<=m<=6 || throw(ArgumentError("this implementation supports 2 to 6 inputs"))
    n=m+1
    forms=crossing_forms(Val(n))
    hi=min(hi,length(forms))
    1<=lo<=hi<=length(forms) || throw(ArgumentError("invalid first-plane range"))
    t0=time()
    ctx=catalogue(Val(n),forms,Val(cld(length(forms),64)),lo:hi)
    t1=time()-t0
    save_results(path,ctx.solutions,n)
    stats=summary(ctx.solutions,Val(n))
    t2=time()-t0
    println("m=$m range=$lo:$hi/$(length(forms)) orbits=$(length(ctx.solutions)) signed_vectors=$(stats.total) positive_magnitudes=$(length(stats.magnitudes)) extreme=$(maximum(stats.magnitudes)) boundary_cache=$(length(ctx.rays)) sections=$(ctx.sections) search_seconds=$(round(t1;digits=3)) output_and_summary_seconds=$(round(t2-t1;digits=3)) process_peak_bytes=$(Sys.maxrss())")
    nothing
end

end # module

if abspath(PROGRAM_FILE)==@__FILE__
    if length(ARGS)==3 && ARGS[1]=="--unpack"
        TripotentIsolated.unpack_file(ARGS[2],ARGS[3])
    else
        length(ARGS) in (2,4) || error("julia tripotent_isolated.jl INPUT_COUNT OUTPUT.tsv|OUTPUT.dvar [FIRST LAST]")
        m=parse(Int,ARGS[1])
        if length(ARGS)==2
            TripotentIsolated.run(m,ARGS[2])
        else
            TripotentIsolated.run(m,ARGS[2],parse(Int,ARGS[3]),parse(Int,ARGS[4]))
        end
    end
end

