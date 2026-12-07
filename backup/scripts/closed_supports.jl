# Exact closure queries and a streaming lectic enumeration over any number of row directions.
# See docs/closed_supports.md for commands and the partial-run convention.
module ClosedSupports

include("affine_catalogue.jl")
const CMS = AffineCatalogue.CMS
const TL = CMS.TripotentLC

struct Problem{T}
    kind::String
    m::Int
    rows::Vector{Vector{T}}
    target::Vector{T}
end

function Problem(kind::AbstractString,m::Integer)
    m > 0 || throw(ArgumentError("the number of inputs must be positive"))
    target = AffineCatalogue.exact_alphabet(kind)
    input = CMS.problem(fill(target,m),target)
    rows,_ = TL.lhs_vectors(input)
    Problem(String(kind),Int(m),rows,target)
end

"""Return the closure as normalized row indices, or nothing for an infeasible system."""
function closed_support(p::Problem,indices)
    s = BitSet(indices)
    all(i -> 1 <= i <= length(p.rows),s) || throw(ArgumentError("row index out of range"))
    fibres = AffineCatalogue.fixed_support(p.kind,p.m,p.rows[collect(s)])
    isempty(fibres) && return nothing
    keep = trues(length(p.rows))
    for system in fibres
        component = TL.Affine(system)
        for i in eachindex(keep)
            if keep[i] && !(i in s)
                keep[i] = TL.Pooled.satisfies(component,p.rows[i],p.target,p.m)
            end
        end
        count(keep) == length(s) && break
    end
    BitSet(findall(keep))
end

# A finite closure operator is obtained by sending infeasible sets to a formal
# top. That element is last in lectic order, so it can be omitted from the scan.
function next_closed(p::Problem,current::BitSet)
    calls=0
    prefix=copy(current)
    for i in length(p.rows):-1:1
        if i in prefix
            delete!(prefix,i)
            continue
        end
        push!(prefix,i)
        candidate=closed_support(p,prefix)
        calls+=1
        delete!(prefix,i)
        isnothing(candidate) && continue
        all(j->j>=i || j in current,candidate) && return candidate,calls
    end
    nothing,calls
end

"""Visit nonempty feasible closed sets in lectic order. Return whether the range was exhausted.
Set after to a previously visited closed set to resume strictly after it. The limit counts
visited nonempty sets. A run ending exactly at its limit is conservatively marked partial."""
function enumerate_closed(visit,p::Problem; limit::Union{Integer,Nothing}=nothing,after=nothing)
    limit===nothing || limit>=0 || throw(ArgumentError("negative limit"))
    calls=1
    if after===nothing
        state=closed_support(p,Int[])
        state===nothing && error("the empty support must be feasible")
    else
        previous=BitSet(after)
        closed_support(p,previous)==previous || throw(ArgumentError("checkpoint must be a feasible closed set"))
        state,used=next_closed(p,previous)
        calls+=used
    end
    countseen=0
    laststate=after===nothing ? nothing : BitSet(after)
    while state!==nothing
        if !isempty(state)
            if limit!==nothing && countseen>=limit
                return (; count=countseen, complete=false, calls, last=laststate)
            end
            visit(copy(state))
            countseen+=1
            laststate=state
            if limit!==nothing && countseen==limit
                return (;count=countseen,complete=false,calls,last=laststate)
            end
        end
        state,used=next_closed(p,state)
        calls+=used
    end
    (;count=countseen,complete=true,calls,last=laststate)
end

# Cross-checks restricted to the small published cases. The enumeration itself
# uses arbitrary-length BitSet objects and never stores earlier closed systems.
function check_small(kind,m)
    p=Problem(kind,m)
    length(p.rows)<=32 || error("small-control routine only")
    mask(rows)=foldl((s,i)->s | (UInt32(1)<<(i-1)),rows;init=UInt32(0))
    closed=UInt32[]
    stat=enumerate_closed(s->push!(closed,mask(s)),p)
    components=CMS.problem(fill(p.target,m),p.target)
    actions=TL.symmetry_group(components,p.rows)
    actions=unique(actions)
    push!(closed,0)
    sort!(closed;by=c->(count_ones(c),c))
    gen=Vector{Vector{Int}}()
    orbit_count=beyond=0
    maxsize=0
    total=0
    for (i,c) in enumerate(closed)
        k=count_ones(c)
        maxsize=max(maxsize,k)
        freq=[binomial(k,j) for j=0:k]
        for j in 1:i-1
            c&closed[j]==closed[j] || continue
            v=gen[j]
            for ell in eachindex(v)
                freq[ell]-=v[ell]
            end
        end
        all(>=(0),freq) || error("invalid generator count")
        push!(gen,freq)
        c==0 && continue
        total+=sum(freq)
        rows=[i for i in eachindex(p.rows) if c & (UInt32(1)<<(i-1)) != 0]
        all(axis->any(r->!iszero(p.rows[r][axis]),rows),1:m) || continue
        minimum(mask(perm[rows]) for perm in actions)==c || continue
        orbit_count+=1
        minimum_size=findfirst(>(0),freq)-1
        beyond+=minimum_size>m
    end
    expected=CMS.BasisCounts.classify(CMS.BasisCounts.finite_problem(components))
    got=(total,stat.count,orbit_count,beyond,maxsize)
    want=(expected.feasible,expected.closed,expected.nonzero_orbits,expected.beyond_m,expected.max_size)
    got==want || error("lectic and independent counts differ: $got vs $want")
    (;stat,got)
end

function bench(path)
    dir=dirname(abspath(path))
    mkpath(dir)
    temp,io=mktemp(dir)
    try
        println(io,"operation\tspectrum\tinputs\tdirections\tcomplete\tvisited_nonempty_closures\toracle_calls\tfeasible_supports\tnonzero_closure_orbits\torbits_beyond_m\tmaximum_size\telapsed_seconds\tjulia_threads")
        for kind in ("tripotent","quadripotent"), m in (2,3)
            p=Problem(kind,m)
            t=@elapsed rec=check_small(kind,m)
            f,h,o,b,k=rec.got
            println(io,join(("lectic_control",kind,m,length(p.rows),rec.stat.complete,h,rec.stat.calls,f,o,b,k,round(t;digits=6),Threads.nthreads()),'\t'))
            flush(io)
            println(stderr,"$kind $m: f,h,o,b,k=",rec.got," time=$t")
        end
        for m in (5,6)
            p=Problem("tripotent",m)
            t=@elapsed rec=enumerate_closed(x->nothing,p;limit=100)
            println(io,join(("lectic_prefix","tripotent",m,length(p.rows),rec.complete,rec.count,rec.calls,"","","","",round(t;digits=6),Threads.nthreads()),'\t'))
            flush(io)
            println(stderr,"T$m prefix ",rec.count," in ",t," seconds")
        end
        close(io)
        mv(temp,path;force=true)
    finally
        isopen(io) && close(io)
        ispath(temp) && rm(temp)
    end
end

function main(args)
    if length(args)==2 && args[1]=="bench"
        bench(args[2]); return
    elseif length(args)==4 && args[1]=="query"
        p=Problem(args[2],parse(Int,args[3]))
        input=isempty(args[4]) ? Int[] : parse.(Int,split(args[4],','))
        c=closed_support(p,input)
        println(c===nothing ? "infeasible" : join(c,',')); return
    elseif length(args) in (4,5) && args[1]=="list"
        p=Problem(args[2],parse(Int,args[3]))
        lim=args[4]=="all" ? nothing : parse(Int,args[4])
        after=length(args)==4 ? nothing : parse.(Int,split(args[5],','))
        rec=enumerate_closed(s->println(join(s,',')),p;limit=lim,after)
        println(stderr,"complete=",rec.complete," count=",rec.count," oracle_calls=",rec.calls)
        return
    end
    throw(ArgumentError("bench OUTPUT.tsv | query KIND M INDICES | list KIND M LIMIT|all [AFTER_INDICES]"))
end

end

if abspath(PROGRAM_FILE)==@__FILE__
    ClosedSupports.main(ARGS)
end
