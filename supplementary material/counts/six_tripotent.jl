# From "supplementary material" run julia --startup-file=no counts/six_tripotent.jl
# Append --closures for one row per labelled closure and its signed permutation.
# Only systems with at least 122 rows are counted. Group indices are local.
module SixTripotentCensus
include(joinpath(@__DIR__, "..", "..", "julia codes", "catalogue.jl"))
const SC = SpectralCatalogue
const NAME = "6_tripotent"
const T = (-1,0,1)
const N = 364
const MIN_ROWS = (3^5-1)÷2+1
const ALL = (big(1)<<N)-1
const Word = NTuple{6,Int}
const Action = NTuple{6,Int}
const Images = Dict{BigInt,Action}

# The jth bit (starting with bit zero) represents equation j+1.
function indices(mask)
    rows = Int[]
    while mask!=0
        push!(rows,trailing_zeros(mask)+1)
        mask &= mask-1
    end
    rows
end

# Write w=(c,-1). A support of size k gives at least 2k+1 ternary vectors
# orthogonal to w. If two weights have ratio outside ±{1/2,1,2}, the nine
# sums for this pair are distinct. Fixing the other five coordinates then
# gives at most 3^5 vectors. Above that threshold, pairwise ratios force the
# weights, up to signs and a common scale, to lie in {1,2}. Use all ones
# for the constant case. Each word below is 2c, with positive first entry.
function volumes()
    ternary = Iterators.product(ntuple(_->T,7)...)
    [count(x->sum((i<=d ? 2 : 1)*x[i] for i in 1:7)==0,ternary) for d in 0:6]
end

function coefficient_masks(y)
    @assert length(y.rows)==N && y.m==6
    rows = [Tuple(Int.(r)) for r in y.rows]
    sizes = (volumes().-1).÷2
    masks = Dict{Word,BigInt}()
    for w in Iterators.product(ntuple(_->(1,2),7)...)
        d = count(==(2),w)
        (d==7 || sizes[d+1]<MIN_ROWS) && continue
        for signs in Iterators.product(ntuple(_->(1,-1),5)...)
            c = ntuple(i->div(2*w[i]*(i==1 ? 1 : signs[i-1]),w[7]),6)
            H = big(0)
            for (j,r) in pairs(rows)
                sum(r .* c) in (-2,0,2) && (H |= big(1)<<(j-1))
            end
            @assert count_ones(H)==sizes[d+1] && !haskey(masks,c)
            masks[c] = H
        end
    end
    masks
end

# H(c) is the full set of rows satisfied by c. For |S|>=122 its closure
# is the intersection of every H(c) containing S. Further intersections
# can only decrease size, so rejecting a smaller cut loses no closure.
function closed_sets(masks)
    sets = BigInt[]
    seen = Set{BigInt}()
    function add!(H)
        (count_ones(H)<MIN_ROWS || H in seen) && return
        push!(seen,H)
        push!(sets,H)
    end
    for H in values(masks)
        for i in 1:length(sets)
            add!(H & sets[i])
        end
        add!(H)
    end
    sort!(sets;by=D->(count_ones(D),D))
end

# The signed tuple t sends c to the vector with entries sign(t_j)c_|t_j|.
# Multiplying every sign by -1 leaves all the solution pairs unchanged.
function signed_actions(y)
    [ntuple(i->Int(a.units[i])*a.perm[i],6)
     for a in SC.actions(y.alph,y.units) if isone(a.units[1])]
end

positive(c) = c[1]>0 ? c : (.-c)
image(c,t) = positive(ntuple(i->sign(t[i])*c[abs(t[i])],6))
solutions(S,masks) = sort!([c for (c,H) in masks if H & S == S])

function orbit(words,actions,masks)
    maps = Images()
    for t in actions
        D = ALL
        for c in words
            D &= masks[image(c,t)]
        end
        get!(maps,D,t)
    end
    maps
end

# For equal sizes, the earlier set contains the first differing row.
function earlier(S,D)
    S==D && return false
    isodd(S>>trailing_zeros(xor(S,D)))
end

# Apply the group-size recurrence only to the retained sizes. For k>=122
# all terms from smaller, omitted closures vanish.
function count_orbits(sets,masks,actions,levels)
    remaining = Set(sets)
    orbits = Images[]
    hist = Vector{BigInt}[]
    for S in sets
        S in remaining || continue
        pairs = solutions(S,masks)
        maps = orbit(pairs,actions,masks)
        @assert haskey(maps,S) && issubset(keys(maps),remaining)
        setdiff!(remaining,keys(maps))
        n = count_ones(S)
        counts = [binomial(big(n),k) for k in levels]
        for (j,previous) in enumerate(orbits)
            multiplicity = count(D->D & S == D,keys(previous))
            counts .-= multiplicity .* hist[j]
        end
        @assert all(>=(0),counts) && counts[n-MIN_ROWS+1]==1
        push!(orbits,maps)
        push!(hist,counts)
    end
    @assert isempty(remaining)
    orbits,hist
end

function representative(maps,counts,actions,masks)
    D = reduce((x,y)->earlier(x,y) ? x : y,keys(maps))
    # In every orbit here, the first 122 rows of its lexicographically first
    # closure generate that closure. Check this before using it to minimize H.
    rows = indices(D)[1:MIN_ROWS]
    S = sum(big(1)<<(i-1) for i in rows)
    words = solutions(S,masks)
    @assert counts[1]>0 && !isempty(words) && reduce(&,(masks[c] for c in words))==D
    from_rep = orbit(words,actions,masks)
    @assert keys(from_rep)==keys(maps)
    by_size = length(maps) .* counts
    (;H=SC.system_number(N,rows),rows,closure=D,words,maps=from_rep,by_size,total=sum(by_size))
end

"""Return all closure orbits and the counts at sizes 122 through 196.

Group indices are in order of the least system number within this range.
For group g, its solution set consists of ±w/2 for each w in g.words.
g.maps links its representative to every closure in its orbit. A bit mask
has bit j-1 set when row j is present. by_size uses the order of levels.
"""
function census()
    y = SC.prepare_problem(SC.problem(NAME;with_units=true)...)
    masks = coefficient_masks(y)
    closures = closed_sets(masks)
    actions = signed_actions(y)
    levels = MIN_ROWS:maximum(count_ones,closures)
    orbits,hist = count_orbits(closures,masks,actions,levels)
    groups = [representative(orbits[i],hist[i],actions,masks) for i in eachindex(orbits)]
    sort!(groups;by=g->g.H)
    counts = sum(g.by_size for g in groups)
    (;levels,counts,groups,masks,closures)
end

function report(io,r;closures=false)
    if closures
        println(io,"local_group\tclosure_hex\tsigned_permutation")
        for (i,g) in enumerate(r.groups), D in sort!(collect(keys(g.maps)))
            println(io,join((i,string(D;base=16),join(g.maps[D],',')),'\t'))
        end
        return
    end
    println(io,"Sizes: ",first(r.levels)," through ",last(r.levels))
    println(io,"Coefficient pairs: ",length(r.masks))
    println(io,"Labelled closures: ",length(r.closures))
    println(io,"Groups meeting these levels: ",length(r.groups))
    println(io,"Feasible systems in this range: ",sum(r.counts))
    println(io,"Each word w gives the pair of solutions w/2 and -w/2.")
    println(io,"local_group\tH\trows\twords\tclosure_hex\torbit_size\tsystems_in_range")
    for (i,g) in enumerate(r.groups)
        words = join((join(w,',') for w in g.words),' ')
        println(io,join((i,g.H,join(g.rows,','),words,string(g.closure;base=16),
                         length(g.maps),g.total),'\t'))
    end
    println(io,"rows\tfeasible\t",join(("group_$i" for i in eachindex(r.groups)),'\t'))
    for (j,k) in enumerate(r.levels)
        println(io,k,'\t',r.counts[j],'\t',join((g.by_size[j] for g in r.groups),'\t'))
    end
end

if abspath(PROGRAM_FILE)==(@__FILE__)
    isempty(ARGS) || ARGS==["--closures"] || error("Usage: six_tripotent.jl [--closures]")
    report(stdout,census();closures=!isempty(ARGS))
end
end
