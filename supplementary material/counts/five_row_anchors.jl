# A five-row subset A is held fixed in each local count. The family above
# A contains all labelled generating masks containing A. Their nonempty
# intersections are exactly the feasible closures containing A.
function closed_sets(sets)
    seen = Set{Mask}()
    result = Mask[]
    for H in sets  # smallest first
        for i in 1:length(result)
            D = result[i]
            E = D & H
            (E==D || E==H || E in seen) && continue
            push!(seen,E)
            push!(result,E)
        end
        if !(H in seen)
            push!(seen,H)
            push!(result,H)
        end
    end
    result
end

# The feasible supersets of A are the union of the intervals [A,H] for
# maximal H. Combine inclusion-exclusion coefficients on identical cuts.
function feasible_counts(sets,choose)
    maximal = Mask[]
    for H in Iterators.reverse(sets)
        any(D->H & D == H,maximal) || push!(maximal,H)
    end
    weights = Dict{Mask,Int128}()
    for H in maximal
        change = Dict{Mask,Int128}(H=>1)
        for (D,v) in weights
            E = D & H
            change[E] = Base.Checked.checked_sub(get(change,E,Int128(0)),v)
        end
        for (E,v) in change
            t = Base.Checked.checked_add(get(weights,E,Int128(0)),v)
            iszero(t) ? delete!(weights,E) : (weights[E] = t)
        end
    end
    result = zeros(Int128,size(choose,1))
    for (H,v) in weights
        r = count_ones(H)
        for k in 5:r
            term = Base.Checked.checked_mul(v,choose[r,k])
            result[k] = Base.Checked.checked_add(result[k],term)
        end
    end
    @assert result[5]==1 && all(>=(0),result)
    result
end

# Exactly one placement of a full-column closure survives. Prefer the five
# rows of least Hamming weight, then the first orbit of tied choices. Finally
# minimize the image of the entire closure over all transports to that anchor.
@inline function first_placement(D,s,i,a,ab)
    entry = a.entries[position(s)]
    j = orbit_id(entry)
    j==i || return j>i
    image = C.actionbits(D,ab,action_id(entry))
    for t in a.stabs[i]
        C.actionbits(image,ab,t)<D && return false
    end
    true
end

function all_ties(D,tail,s,need,i,a,ab)
    need==0 && return first_placement(D,s,i,a,ab)
    while !iszero(tail)
        bit = tail & -tail
        tail -= bit
        all_ties(D,tail,s|bit,need-1,i,a,ab) || return false
    end
    true
end

function represents_orbit(D,i,g,a)
    fixed = zero(Mask)
    need = 5
    for w in g.weights
        tied = D & w
        n = count_ones(tied)
        count_ones(a.reps[i] & w)==min(need,n) || return false
        n>need && return all_ties(D,tied,fixed,need,i,a,g.ab)
        fixed |= tied
        need -= n
        need==0 && return first_placement(D,fixed,i,a,g.ab)
    end
    error("A closure over a five-row subset must contain at least five rows")
end

# Each k-row support or closure has binomial(k,5) labelled five-row subsets.
# Count the incidences first, then divide. The orbit count is direct.
function count_block(indices,g,a,above,choose)
    n = size(choose,1)
    f,h,o = zeros(Int128,n),zeros(Int128,n),zeros(Int,n)
    for i in indices
        sets = sort!(collect(above[i]);by=count_ones)
        mult = a.sizes[i]
        f .+= mult .* feasible_counts(sets,choose)
        for D in closed_sets(sets)
            k = count_ones(D)
            h[k] += mult
            all(col->!iszero(col & D),g.cols) || continue
            represents_orbit(D,i,g,a) && (o[k] += 1)
        end
    end
    (;f,h,o)
end

function count_above!(g,a,above,f,h,o,log)
    n = length(f)
    choose = [5<=k<=r ? binomial(Int128(r-5),k-5) : Int128(0) for r in 1:n,k in 1:n]
    # Starting expensive subsets first avoids a long final batch.
    ids = sort!(findall(!isempty,above);by=i->length(above[i]),rev=true)
    blocks = collect(Iterators.partition(ids,16))
    Block = @NamedTuple{f::Vector{Int128},h::Vector{Int128},o::Vector{Int}}
    parts = Vector{Block}(undef,length(blocks))
    done = Threads.Atomic{Int}(0)
    Threads.@threads :greedy for b in eachindex(blocks)
        parts[b] = count_block(blocks[b],g,a,above,choose)
        k = Threads.atomic_add!(done,1)+1
        if k==1 || k%250==0 || k==length(blocks)
            println(log,"Five-row blocks counted: ",k,"/",length(blocks))
            flush(log)
        end
    end
    for part in parts
        f .+= part.f
        h .+= part.h
        o .+= part.o
    end
    for k in 5:n
        den = binomial(Int128(k),5)
        @assert iszero(f[k]%den) && iszero(h[k]%den)
        f[k] = div(f[k],den)
        h[k] = div(h[k],den)
    end
end
