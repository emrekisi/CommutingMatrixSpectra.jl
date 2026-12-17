# Algorithm 2. Grouping coefficient systems by their closures.
# Keep the orbit representative from step 8 separate from cl(H) in step 10.
module Closures
import ..SpectralCatalogue as SC

const CASES = ("2_cubic","2_cubic_example_3_5","2_cubic_generic","2_quadripotent","3_tripotent",
    "4_involutive","3_cubic","3_cubic_generic",
    "3_cubic_example_3_12_a","3_cubic_example_3_12_b",
    "3_quadratic","3_quadratic_generic","4_quadratic","4_quadratic_generic",
    "2_tripotent","3_quadripotent","4_tripotent","4_quadripotent")
inputs(name) = SC.problem(name;with_units=true)

# Shared comparability layer. Bit j-1 is row j in the paper's order.
const MaskT=UInt128
bitat(j)=one(MaskT)<<(j-1)
@inline function actionbits(s,ab,a)
    z=zero(MaskT)
    while !iszero(s)
        i=trailing_zeros(s)+1
        s &= s-1
        @inbounds z |= ab[i,a]
    end
    z
end
function canonicalbits(s,ab)
    best=s
    for j in axes(ab,2)
        best=min(best,actionbits(s,ab,j))
    end
    best
end
function multiplicity(s,ab)
    stab=count(j->actionbits(s,ab,j)==s,axes(ab,2))
    @assert size(ab,2)%stab==0
    div(size(ab,2),stab)
end
function colbits(y)
    [sum((bitat(i) for i in eachindex(y.rows) if !iszero(y.rows[i][j]));init=zero(MaskT)) for j=1:y.m]
end

# Uniform row numbering, including a trivial multiplier group and nonidentical alphabets.
normalizedactions(y)=filter(a->isone(a.units[1]),SC.actions(y.alph,y.units))
function normalizedbits(y,acts=normalizedactions(y))
    rows=Dict(Tuple(u.*x)=>i for (i,x) in enumerate(y.rows) for u in y.units)
    ab=Matrix{MaskT}(undef,length(y.rows),length(acts))
    for (j,a) in enumerate(acts), (i,r) in enumerate(y.rows)
        t=similar(y.target,y.m)
        for k in 1:y.m
            t[k] = r[a.perm[k]] / a.units[k]
        end
        ab[i,j]=bitat(rows[Tuple(t)])
    end
    @assert all(ab[:,1].==bitat.(eachindex(y.rows)))
    @assert all(length(Set(col))==length(y.rows) for col in eachcol(ab))
    ab
end

function choose!(f,n,k,start,s)
    if iszero(k)
        f(s)
        return
    end
    for i in start:(n-k+1)
        choose!(f,n,k-1,i+1,s|bitat(i))
    end
end
# Step 2. Enumerate one support from each orbit of candidate bases.
function baseorbits(y,ab,log=devnull)
    n=length(y.rows)
    @assert n<=127 && y.m<=4
    out=MaskT[]
    allsmall=0
    for k in 1:min(y.m,n)
        seen=Set{MaskT}()
        sizehint!(seen,binomial(n,k))
        choose!(n,k,1,zero(MaskT)) do s
            s in seen && return
            push!(out,s)
            for a in axes(ab,2)
                push!(seen,actionbits(s,ab,a))
            end
        end
        @assert length(seen)==binomial(n,k)
        allsmall+=length(seen)
    end
    println(log,"small_supports=",allsmall," orbits=",length(out))
    out
end
function rowindices(s)
    ids = Vector{Int}(undef,count_ones(s))
    for j in eachindex(ids)
        ids[j] = trailing_zeros(s) + 1
        s &= s-1
    end
    ids
end
function matrixof(y,s)
    B=rowindices(s)
    [y.rows[i][j] for i in B,j=1:y.m]
end
# Step 3. Reduce each candidate once. Keep its row mask J with the reduction.
function rankbases(y,ab,log=devnull)
    T = eltype(y.target)
    Basis = @NamedTuple{
        J::MaskT,
        R::Matrix{T},
        E::Matrix{T},
        P::Vector{Int}
    }
    bases = Basis[]

    for s in baseorbits(y,ab,log)
        A = matrixof(y,s)
        R, E, P = SC.elimination(A)
        if length(P) == size(A,1)
            push!(bases, (; J=s, R, E, P))
        end
    end
    bases
end
# Representative columns in R x = d. The direct solver returns each U-orbit
# contiguously and includes a feasible homogeneous column only once.
function columns(f,nu)
    endzero=!isempty(f.rhs) && all(iszero,last(f.rhs))
    n=length(f.rhs)-Int(endzero)
    @assert n%nu==0
    out=f.rhs[1:nu:n]
    endzero && push!(out,last(f.rhs))
    @assert length(out)<=127
    out
end
# On a basis fibre, the expression for row v is constant iff v = v[P]R.
# A row outside the span belongs to no closure represented by this basis.
# Step 5. Find the compatible right-hand sides for each row.
function compatible(y,f,D)
    P=f.pivots
    free=setdiff(1:y.m,P)
    vs=zeros(MaskT,length(y.rows))
    T=eltype(y.target)
    for (i,row) in enumerate(y.rows)
        inside=true
        for col in free
            z=zero(T)
            for j in eachindex(P)
                z+=row[P[j]]*f.R[j,col]
            end
            if z!=row[col]
                inside=false
                break
            end
        end
        inside || continue
        mask=zero(MaskT)
        for (h,d) in enumerate(D)
            v=zero(T)
            @inbounds for j in eachindex(P)
                t=row[P[j]]
                iszero(t) && continue
                v+=isone(t) ? d[j] : t*d[j]
            end
            v in y.target && (mask |= bitat(h))
        end
        vs[i]=mask
    end
    vs
end
# Each state is the surviving subset of the RHS orbits for a fixed row basis.
# Intersecting the same set of columns twice does not create a new state.
# Step 6. Close the nonempty states under intersection.
function allstates(vs,full)
    states=[full]
    found=Set(states)
    for v in unique(vs)
        (v==0 || v==full) && continue
        for i in 1:length(states)
            h=states[i]&v
            iszero(h) && continue
            if !(h in found)
                push!(found,h)
                push!(states,h)
            end
        end
    end
    states
end
function foreachclosure(emit,y,f,nu)
    isempty(f.rhs) && return 0
    D=columns(f,nu)
    full=bitat(length(D)+1)-1
    vs=compatible(y,f,D)
    @assert count(==(full),vs)>=length(f.pivots)
    states=allstates(vs,full)
    # Step 7. A row belongs to the closure if it accepts the whole state.
    for h in states
        s=zero(MaskT)
        for (j,v) in enumerate(vs)
            (h & v)==h && (s|=bitat(j))
        end
        emit(s,h)
    end
    length(states)
end
frombasis!(out,y,f,nu)=foreachclosure((s,h)->push!(out,s),y,f,nu)

# L indexes the U-orbit representatives in columns(ff[basis],nu).
struct ClosureSource
    basis::Int
    L::MaskT
end

# Step 4. Reuse each row-operation matrix for all right-hand sides.
function solvebases(y,bases,plans)
    results=Vector{SC.Families{eltype(y.target)}}(undef,length(bases))
    Threads.@threads :static for j in eachindex(bases)
        b = bases[j]
        k = length(b.P)
        results[j] = SC.multiple_rhs((b.R, b.E, b.P), plans[k])
    end
    results
end
function classes_with_sources(y,ab,ff,log=devnull)
    p=Threads.nthreads()
    localsets=[Dict{MaskT,ClosureSource}() for _=1:p]
    totals=zeros(Int,p)
    Threads.@threads :static for t=1:p
        c=0
        for j=t:p:length(ff)
            c+=foreachclosure(y,ff[j],length(y.units)) do s,h
                get!(localsets[t],s,ClosureSource(j,h))
            end
        end
        totals[t]=c
    end
    # Keep the first basis in step 3 order, independently of the thread count.
    sources=first(localsets)
    for other in Iterators.drop(localsets,1)
        mergewith!((x,y)->x.basis<=y.basis ? x : y,sources,other)
    end
    allraw=collect(keys(sources))
    println(log,"basis_states=",sum(totals)," unique_raw=",length(allraw))
    # Step 8. Store each orbit of closures once.
    canon=similar(allraw)
    Threads.@threads :static for i in eachindex(allraw)
        canon[i]=canonicalbits(allraw[i],ab)
    end
    sort!(unique!(canon),by=x->(count_ones(x),x))
    canon,sources
end
classes(y,ab,ff,log=devnull)=first(classes_with_sources(y,ab,ff,log))
function contained_in_any(s,sets)
    for t in sets
        (s & t)==s && return true
    end
    false
end

# Steps 9–10. Use all proper closed subsets for the counts and retain
# the inclusion-maximal ones for the search for H.
function counts_by_size(masks,ab,log=devnull)
    mults=[multiplicity(s,ab) for s in masks]
    loc=Dict{MaskT,Int32}()
    sizehint!(loc,sum(mults))
    for (i,s) in pairs(masks)
        for a in axes(ab,2)
            h=actionbits(s,ab,a)
            @assert get!(loc,h,Int32(i))==i
        end
    end
    @assert length(loc)==sum(mults)
    println(log,"labelled_closures=",length(loc))
    flush(log)
    sizes=count_ones.(masks)
    @assert maximum(sizes)<=32
    counts=Vector{Vector{Int}}(undef,length(masks))
    maximal=Vector{Vector{MaskT}}(undef,length(masks))
    for n=1:maximum(sizes)
        indices=searchsorted(sizes,n)
        Threads.@threads :static for i in indices
            s=masks[i]
            table=[binomial(n,j) for j=1:n]
            freq=Dict{Int32,Int}()
            proper=MaskT[]
            x=(s-1)&s
            while !iszero(x)
                o=get(loc,x,Int32(0))
                if o!=0
                    freq[o]=get(freq,o,0)+1
                    # Descending submasks visit every strict superset of x first.
                    contained_in_any(x,proper) || push!(proper,x)
                end
                x=(x-1)&s
            end
            for (g,c) in freq
                @assert sizes[g]<n
                for j in eachindex(counts[g])
                    table[j]-=c*counts[g][j]
                end
            end
            @assert all(>=(0),table) && last(table)==1
            counts[i]=table
            maximal[i]=proper
        end
    end
    hist=[mults[i].*counts[i] for i in eachindex(counts)]
    mults,hist,maximal
end

# Step 10. The system number in (3) is computed only for the winning row set.
struct Representative
    kmin::Int
    H::BigInt
    rows::Vector{Int}
    closure::MaskT
end

function inversebits(ab)
    inverse=similar(ab)
    for a in axes(ab,2), i in axes(ab,1)
        inverse[trailing_zeros(ab[i,a])+1,a]=bitat(i)
    end
    inverse
end

# For D = hat_tau(C), enumerate subsets of D in their own lexicographic order.
# A candidate S generates D iff its inverse image lies in no proper closed
# subset of C. It suffices to test the maximal ones.
function first_generator(d,k,proper,inverse,a)
    count_ones(d)==k && return d
    ids=rowindices(d)
    answer=Ref(zero(MaskT))
    SC.each_subset(length(ids),k) do positions
        preimage=zero(MaskT)
        for j in positions
            preimage |= inverse[ids[j],a]
        end
        contained_in_any(preimage,proper) && return true
        for j in positions
            answer[] |= bitat(ids[j])
        end
        false  # Stop at the first generator of D.
    end
    @assert count_ones(answer[])==k
    answer[]
end

# For equal sizes, the earlier system contains the first row where the sets differ.
function lex_before(s,t)
    diff=xor(s,t)
    !iszero(diff) && isodd(s >> trailing_zeros(diff))
end

function representative(c,ab,inverse,hist,mult,maximal)
    k=findfirst(>(0),hist)::Int
    proper=filter(e->count_ones(e)>=k,maximal)
    seen=Set{MaskT}()
    best=zero(MaskT)
    closure=zero(MaskT)
    for a in axes(ab,2)
        d=actionbits(c,ab,a)
        d in seen && continue
        push!(seen,d)
        s=first_generator(d,k,proper,inverse,a)
        if iszero(best) || lex_before(s,best)
            best=s
            closure=d
        end
    end
    @assert length(seen)==mult && count_ones(best)==k && (best & closure)==best
    ids=rowindices(best)
    Representative(k,SC.system_number(size(ab,1),ids),ids,closure)
end

# Output. Recover all columns in the orbits selected by L (Lemma 2.6).
# The last orbit has length one if it consists of the zero column.
function selected_families(f,L,nu)
    rhs=similar(f.rhs,0)
    for j in rowindices(L)
        append!(rhs,view(f.rhs,(j-1)*nu+1:min(j*nu,length(f.rhs))))
    end
    SC.Families(f.R,f.pivots,rhs)
end

# Substitute c[p[j]] = y[j]/u[j]. Reorder and scale the equations so the
# transformed pivot columns still form an identity matrix, without elimination.
function image_families(f,a)
    p,u=a.perm,a.units
    newp=invperm(p)[f.pivots]
    order=sortperm(newp)
    P=newp[order]
    R=[f.R[order[i],p[j]]*u[P[i]]/u[j] for i in eachindex(P), j in eachindex(p)]
    rhs=[[d[order[i]]*u[P[i]] for i in eachindex(P)] for d in f.rhs]
    SC.Families(R,P,rhs)
end

function closure_solution(c,sources,ff,nu,acts,inverse)
    # Action 1 is the identity. Otherwise find a step 7 closure whose image
    # is cl(H), and apply the same coefficient map to its families (Theorem 2.5).
    for a in eachindex(acts)
        src=actionbits(c,inverse,a)
        w=get(sources,src,nothing)
        isnothing(w) && continue
        f=selected_families(ff[w.basis],w.L,nu)
        return a==1 ? f : image_families(f,acts[a])
    end
    error("No step 7 closure in the orbit of cl(H)")
end

"""
List the groups for nonzero input matrices in increasing order of H.
Use the returned index with closure_maps. The full field describes F(H)
by R*c = d for each d in rhs, with all coordinates of c nonzero.
"""
function catalogue_groups(z)
    map(eachindex(z.listed)) do number
        i=z.listed[number]
        r=z.reps[i]
        (; number, index=i, H=r.H, rows=r.rows, full=z.full[i],
           closure=rowindices(r.closure), orbit_size=z.mults[i], kmin=r.kmin,
           by_size=z.hist[i], total=sum(z.hist[i]))
    end
end

"""
Return one coefficient map tau for each distinct closure in the orbit of
cl(H) at internal index i. Its jth coordinate is tau.units[j]*c[tau.perm[j]].
Compute the maps for this group on demand, starting with the identity.
"""
function closure_maps(z,i)
    c=z.reps[i].closure
    seen=Set{MaskT}()
    out=NamedTuple{(:closure,:tau),Tuple{Vector{Int},eltype(z.acts)}}[]
    sizehint!(out,z.mults[i])
    for (a,tau) in pairs(z.acts)
        d=actionbits(c,z.ab,a)
        d in seen && continue
        push!(seen,d)
        push!(out,(; closure=rowindices(d), tau))
    end
    @assert length(out)==z.mults[i]
    out
end

"""
Return closure orbits, counts by size and the least-numbered system of each group.
For group index i, reps[i] gives kmin, the system number H, its rows and the
mask of cl(H). The step 8 mask masks[i] can be a different member of this orbit.
full[i] gives F(H) for every group, including those with a zero column.
For a step 7 mask s, sources[s] identifies the basis mask in basis_rows and
the subset L of its ordered column orbits. acts[a] induces column a of ab.
Use catalogue_groups for the filtered list and closure_maps for its maps.
"""
function algorithm2(name::AbstractString; log=devnull)
    name in CASES || throw(ArgumentError("Supported cases: " * join(CASES,", ")))
    t0=time_ns()
    elapsed(t)=(time_ns()-t)/1.e9
    # Step 1. Ordered representatives and induced row permutations.
    y=SC.prepare_problem(inputs(name)...)
    acts=normalizedactions(y)
    ab=normalizedbits(y,acts)
    bases=rankbases(y,ab,log)
    plans=[SC.rhs_plan(y.target,y.units,k) for k in 1:y.m]
    byrank = [count(b -> length(b.P) == k, bases) for k in 1:y.m]
    nonzero=[length(y.target)^k-Int(any(iszero,y.target)) for k=1:y.m]
    rawn=sum(byrank.*nonzero)
    println(log,"basis_orbits=",byrank," nonzero_rhs=",rawn," rhs_representatives=",rawn÷length(y.units))
    flush(log)
    start=elapsed(t0)
    ff=solvebases(y,bases,plans)
    ftime=elapsed(t0)
    masks,sources=classes_with_sources(y,ab,ff,log)
    mtime=elapsed(t0)
    println(log,"canonical=",length(masks)," time_now=",mtime)
    flush(log)
    mults,hist,maximal=counts_by_size(masks,ab,log)
    inverse=inversebits(ab)
    reps=Vector{Representative}(undef,length(masks))
    full=similar(ff,length(masks))
    Threads.@threads for i in eachindex(masks)
        reps[i]=representative(masks[i],ab,inverse,hist[i],mults[i],maximal[i])
        full[i]=closure_solution(reps[i].closure,sources,ff,length(y.units),acts,inverse)
    end
    cols=colbits(y)
    listed=findall(r->all(t->!iszero(t & r.closure),cols),reps)
    sort!(listed,by=i->reps[i].H)
    basis_rows=[b.J for b in bases]
    (; y, ab, masks, mults, hist, start, ftime, mtime, reps,
       acts, sources, basis_rows, full, listed)
end
end
