# From "supplementary material" run julia --startup-file=no -t 8,0 counts/five_tripotent.jl
# Regenerate the counts from the input spectra. No precomputed masks are read.
# The table goes to stdout, progress to stderr. For individual systems use query.jl.
module FiveTripotentCensus
include(joinpath(@__DIR__, "..", "..", "julia codes", "catalogue.jl"))
const SC = SpectralCatalogue
const C = SC.Closures
const Mask = UInt128
const NAME = "5_tripotent"
const N = 121
const ALL = (one(Mask)<<N)-1
const CHOOSE = [binomial(i-1,k) for i in 1:N, k in 1:5]

# A subset of fixed size has colexicographic index 1 + sum(binomial(i_j-1,j)).
@inline function position(s)
    r,j = 1,1
    while !iszero(s)
        r += CHOOSE[trailing_zeros(s)+1,j]
        s &= s-1
        j += 1
    end
    r
end

function subset_at(r,k)
    s = zero(Mask)
    for j in k:-1:1
        i = searchsortedlast(view(CHOOSE,:,j),r-1)
        s |= C.bitat(i)
        r -= CHOOSE[i,j]
    end
    @assert r==1
    s
end

# Store the orbit index and an action taking the subset to its representative.
# The low 11 bits hold the action, since 5! * 2^4 = 1920.
const SHIFT = 11
const LOW = (UInt32(1)<<SHIFT)-1
orbit_id(entry) = Int(entry>>SHIFT)
action_id(entry) = Int(entry & LOW)
function orbit_index(ab,inverses,k)
    entries = zeros(UInt32,binomial(N,k))
    reps = Mask[]
    stabs = Vector{UInt16}[]
    i = 1
    while true
        i = findnext(iszero,entries,i)
        isnothing(i) && break
        s = subset_at(i,k)
        push!(reps,s)
        @assert length(reps) <= typemax(UInt32)>>SHIFT
        code = UInt32(length(reps))<<SHIFT
        stab = UInt16[]
        for a in axes(ab,2)
            v = C.actionbits(s,ab,a)
            v==s && push!(stab,a)
            entries[position(v)] = code | UInt32(inverses[a])
        end
        push!(stabs,stab)
        i += 1
    end
    sizes = div.(size(ab,2),length.(stabs))
    @assert sum(sizes)==length(entries)
    (;entries,reps,stabs,sizes)
end

function geometry()
    spectra,T,U = SC.problem(NAME; with_units=true)
    y = SC.prepare_problem(spectra,T,U)
    ab = C.normalizedbits(y)
    @assert size(ab)==(N,1920) && size(ab,2)<=LOW
    actions = Dict(col=>i for (i,col) in pairs(collect(eachcol(ab))))
    inverses = [actions[col] for col in eachcol(C.inversebits(ab))]
    # Exact machine rationals suffice here. The minors of a ternary matrix
    # of order at most five have absolute value at most 5^(5/2).
    rows = [Tuple(Int.(r)) for r in y.rows]
    small = (;rows, target=T, units=U, m=5)
    cols = C.colbits(y)
    weights = zeros(Mask,5)
    for (i,r) in pairs(rows)
        weights[count(!iszero,r)] |= C.bitat(i)
    end
    (;ab,inverses,small,cols,weights)
end

# H(c) consists of the rows whose values at c belong to T. Every nonempty
# H(c) has a row basis J of size at most five. On the component A_J x=A_J c,
# rows in the span are constant; all satisfied rows are in that span.
# Conversely, avoiding finitely many proper hyperplanes gives a point with
# precisely the indicated rows. Thus these masks generate all closures by
# intersection. We only need masks of size >= 5 for the five-row count.
function small_levels!(g,f,h,o,short)
    masks = Set{Mask}()
    y = g.small
    for k in 1:4
        a = orbit_index(g.ab,g.inverses,k)
        plan = SC.rhs_plan(y.target,y.units,k)
        for (i,s) in pairs(a.reps)
            sol = SC.multiple_rhs(Rational{Int}.(C.matrixof(y,s)),plan)
            isempty(sol.rhs) && continue
            f[k] += a.sizes[i]
            D = C.columns(sol,2)
            compatible = C.compatible(y,sol,D)
            full = (one(Mask)<<length(D))-1
            closure = zero(Mask)
            for (j,bits) in pairs(compatible)
                bits==full && (closure |= C.bitat(j))
            end
            @assert s & closure == s
            closure==s && (h[k] += a.sizes[i])
            if all(col->!iszero(col&s),g.cols)
                closure==s && (o[k] += 1)
                get!(short,C.canonicalbits(closure,g.ab),k)
            end
            length(sol.pivots)==k || continue
            for q in eachindex(D)
                H = zero(Mask)
                for (j,bits) in pairs(compatible)
                    !iszero(bits & C.bitat(q)) && (H |= C.bitat(j))
                end
                count_ones(H)>=5 && push!(masks,H)
            end
        end
    end
    masks
end

# A nonsingular five-row basis gives points. Sorting absolute values before
# testing all 121 rows identifies points related by signed permutations.
function point_masks!(masks,g,a)
    y = g.small
    plan = SC.rhs_plan(y.target,y.units,5)
    chunks = collect(Iterators.partition(a.reps,1024))
    partial = [Set{NTuple{5,Rational{Int}}}() for _ in chunks]
    Threads.@threads :greedy for b in eachindex(chunks)
        for s in chunks[b]
            reduced = SC.elimination(Rational{Int}.(C.matrixof(y,s)))
            length(reduced[3])==5 || continue
            sol = SC.multiple_rhs(reduced,plan)
            for i in 1:2:length(sol.rhs)
                push!(partial[b],Tuple(sort!(abs.(sol.rhs[i]))))
            end
        end
    end
    points = reduce(union!,partial)
    for c in points
        d = lcm(denominator.(c)...)
        v = Int.(d .* c)
        H = zero(Mask)
        for (i,r) in pairs(y.rows)
            x = sum(r .* v)
            (iszero(x) || abs(x)==d) && (H |= C.bitat(i))
        end
        @assert count_ones(H)>=5
        push!(masks,H)
    end
    Set(C.canonicalbits(H,g.ab) for H in masks)
end

# Each entry is a labelled mask in the coordinates of the particular
# five-row representative. Include all transports via the stabilizer.
function incidences(masks,g,a)
    above = [Set{Mask}() for _ in a.reps]
    for H in masks
        # Enumerate the five-row subsets of H and their colex indices.
        rows = C.rowindices(H)
        for k5 in 5:length(rows), k4 in 4:k5-1
            p4 = 1+CHOOSE[rows[k5],5]+CHOOSE[rows[k4],4]
            for k3 in 3:k4-1
                p3 = p4+CHOOSE[rows[k3],3]
                for k2 in 2:k3-1
                    p2 = p3+CHOOSE[rows[k2],2]
                    for k1 in 1:k2-1
                        entry = a.entries[p2+CHOOSE[rows[k1],1]]
                        push!(above[orbit_id(entry)],C.actionbits(H,g.ab,action_id(entry)))
                    end
                end
            end
        end
    end
    for i in eachindex(above)
        if length(a.stabs[i])>1
            for H in collect(above[i]), b in a.stabs[i]
                push!(above[i],C.actionbits(H,g.ab,b))
            end
        end
        @assert all(H->H & a.reps[i]==a.reps[i],above[i])
    end
    above
end

# For H, any five of its rows suffice to locate all strict supersets.
# Discard H precisely when their intersection is H. Descending induction
# on size shows that the retained masks generate the same intersections.
function essential_masks(masks,g,a)
    above = incidences(masks,g,a)
    retained = Mask[]
    for H in masks
        s = zero(Mask)
        tail = H
        for _ in 1:5
            bit = tail & -tail
            tail -= bit
            s |= bit
        end
        entry = a.entries[position(s)]
        sets = above[orbit_id(entry)]
        image = C.actionbits(H,g.ab,action_id(entry))
        @assert image in sets
        meet = ALL
        for D in sets
            (D!=image && D & image == image) || continue
            meet &= D
            meet==image && break
        end
        meet!=image && push!(retained,H)
    end
    sort!(retained)
end

# For each infeasible five-set, test its 116 extensions. A pruned six-set
# with d infeasible parents is counted d times, once at each such parent.
function sixth_level(a,ab,above)
    rejected = findall(isempty,above)
    ns = falses(length(a.entries))
    for i in rejected, b in axes(ab,2)
        ns[position(C.actionbits(a.reps[i],ab,b))] = true
    end
    @assert count(ns)==sum(a.sizes[rejected])
    marked = zeros(Int,6)
    for i in rejected
        s = a.reps[i]
        for j in 1:N
            bit = C.bitat(j)
            iszero(s & bit) || continue
            x = s | bit
            d = 1
            tail = s
            while !iszero(tail)
                r = tail & -tail
                d += ns[position(x-r)]
                tail -= r
            end
            marked[d] += a.sizes[i]
        end
    end
    @assert sum(marked)==count(ns)*(N-5) && all(d->marked[d]%d==0,1:6)
    binomial(N,6)-sum(div.(marked,1:6))
end

include("five_row_anchors.jl")

# A zero column leaves its coefficient free. Removing it gives the problem
# with one fewer input. Apply inclusion-exclusion for prescribed zero columns.
function zero_columns(n)
    systems,closed = zeros(Int128,n),zeros(Int128,n)
    for m in 1:4
        hist = m==1 ? [[1]] : SC.algorithm2("$(m)_tripotent").hist
        factor = (-1)^(4-m)*binomial(5,m)
        for counts in hist
            systems[eachindex(counts)] .+= factor .* counts
            closed[length(counts)] += factor*last(counts)
        end
    end
    systems,closed
end

"""Count systems for five tripotent inputs and full-column closure orbits by size.

The first index of f, h and o is size one. The first two vectors include
zero columns. short maps full-column closures (one per orbit generated by
at most five rows) to their minimum generator sizes. No list of all member
systems is constructed. Use query.jl for a given support.
"""
function census(;log=devnull)
    g = geometry()
    f,h,o = zeros(Int128,N),zeros(Int128,N),zeros(Int,N)
    short = Dict{Mask,Int}()
    masks = small_levels!(g,f,h,o,short)
    a = orbit_index(g.ab,g.inverses,5)
    println(log,"Five-row orbits: ",length(a.reps))
    flush(log)
    allmasks = point_masks!(masks,g,a)
    generators = essential_masks(allmasks,g,a)
    n = maximum(count_ones,generators)
    resize!(f,n)
    resize!(h,n)
    resize!(o,n)
    println(log,"Generating masks of size at least five: ",length(allmasks),
            " orbits, ",length(generators)," retained")
    flush(log)
    above = incidences(generators,g,a)
    println(log,"Labelled incidences: ",sum(length,above))
    flush(log)
    for i in eachindex(above)
        isempty(above[i]) && continue
        all(col->!iszero(col & a.reps[i]),g.cols) || continue
        D = reduce(&,above[i])
        get!(short,C.canonicalbits(D,g.ab),5)
    end
    six = sixth_level(a,g.ab,above)
    count_above!(g,a,above,f,h,o,log)
    @assert f[5]==sum(a.sizes[i] for i in eachindex(above) if !isempty(above[i]))
    @assert count(D->count_ones(D)<=5,keys(short))==sum(o[1:5])
    zf,zh = zero_columns(n)
    @assert all(f .>= h) && all(h .>= o) && all((f-zf) .>= (h-zh)) && all((h-zh) .>= o)
    all_od = sum(o)-length(short)
    any_od = sum(o[6:end])
    rref = sum(binomial(N,k) for k in 1:5)
    # Count every intersection at level six. At later levels the feasible
    # systems alone give a lower bound on the number of intersections.
    lower = six+sum(f[7:end])
    (;f,h,o,listed=f-zf,listed_closed=h-zh,short,all_od,any_od,mixed=any_od-all_od,
      rref,six,lower,orbits=length(a.reps),masks=length(allmasks),generators)
end

function report(io,r)
    println(io,"rows\tfeasible\tclosures\tfull_column_feasible\tfull_column_closures\tfull_column_orbits")
    for k in eachindex(r.f)
        println(io,join((k,r.f[k],r.h[k],r.listed[k],r.listed_closed[k],r.o[k]),'\t'))
    end
    println(io,"Feasible systems: ",sum(r.f))
    println(io,"Feasible systems with no zero column: ",sum(r.listed))
    println(io,"Groups: ",sum(r.o))
    println(io,"Groups consisting entirely of overdetermined systems: ",r.all_od)
    println(io,"Groups containing at least one overdetermined system: ",r.any_od)
    println(io,"Mixed groups: ",r.mixed)
    println(io,"RREF: ",r.rref)
    println(io,"Intersections at six rows: ",r.six)
    println(io,"Minimal infeasible six-row systems: ",r.six-r.f[6])
    println(io,"Lower bound on intersections: ",r.lower)
end

if abspath(PROGRAM_FILE)==(@__FILE__)
    report(stdout,census(log=stderr))
end
end
