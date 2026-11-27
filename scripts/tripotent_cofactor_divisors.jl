# Cofactor divisibility for nonsingular ternary matrices of orders four and five.
# Run with Julia 1.12: julia --startup-file=no scripts/tripotent_cofactor_divisors.jl
module TripotentCofactorDivisors

function extend_minors!(next, previous, row, masks)
    for mask in masks
        bits = mask
        sign = 1
        value = 0
        while bits != 0
            column = 8 * sizeof(Int) - leading_zeros(bits)
            bit = 1 << (column - 1)
            value += sign * row[column] * previous[(mask ⊻ bit) + 1]
            bits ⊻= bit
            sign = -sign
        end
        next[mask + 1] = value
    end
end

function cofactor_rows(::Val{M}, directions) where M
    full = (1 << M) - 1
    masks = [[s for s in 1:full if count_ones(s) == k] for k in 1:(M-1)]
    minors = [zeros(Int, full + 1) for _ in 0:(M-1)]
    minors[1][1] = 1
    representatives = Set{NTuple{M,Int}}()
    magnitudes = zeros(Int, M)

    function extend(degree, start)
        if degree == M - 1
            for i in 1:M
                magnitudes[i] = abs(minors[degree+1][(full ⊻ (1 << (i-1))) + 1])
            end
            all(iszero, magnitudes) && return
            sort!(magnitudes)
            push!(representatives, ntuple(i -> magnitudes[i], Val(M)))
            return
        end
        for i in start:(length(directions) - (M - 2 - degree))
            extend_minors!(minors[degree+2], minors[degree+1], directions[i], masks[degree+1])
            extend(degree + 1, i + 1)
        end
    end

    # Signed column permutations reduce the first row to k ones and M-k zeros.
    # Row signs and row order do not affect absolute maximal minors.
    for k in 1:M
        firstrow = ntuple(i -> Int(i <= k), Val(M))
        extend_minors!(minors[2], minors[1], firstrow, masks[1])
        extend(1, 1)
    end
    representatives
end

function bounds(order::Val{M}) where M
    rows = NTuple{M,Int}[]
    for r in Iterators.product(ntuple(_ -> -1:1, Val(M))...)
        i = findfirst(!iszero, r)
        !isnothing(i) && r[i] == 1 && push!(rows, r)
    end
    divisors = Dict{Int,Int}()
    maxden = Dict{Int,Int}()
    for y in cofactor_rows(order, rows)
        values = Set(abs(sum(y[i] * r[i] for i in 1:M)) for r in rows)
        delete!(values, 0)
        common = foldl(gcd, y)
        for d in values
            # A last row with dot product ±d gives a determinant of magnitude d.
            # The missing column in Cramer's rule may be any one of the M columns.
            divisors[d] = gcd(get(divisors, d, 0), common)
            largest = maximum(d ÷ gcd(d, b) for b in values)
            maxden[d] = max(get(maxden, d, 0), largest)
        end
    end
    [(M, d, divisors[d], maxden[d]) for d in sort!(collect(keys(divisors)))]
end

function write_table(io)
    println(io, "m\tabs_det\tcommon_cofactor_divisor\tmax_reduced_coordinate_denominator")
    for order in (Val(4), Val(5))
        for row in bounds(order)
            println(io, join(row, '\t'))
        end
    end
end

end

if abspath(PROGRAM_FILE) == @__FILE__
    if isempty(ARGS)
        TripotentCofactorDivisors.write_table(stdout)
    elseif length(ARGS) == 1
        open(TripotentCofactorDivisors.write_table, only(ARGS), "w")
    else
        error("Usage: julia scripts/tripotent_cofactor_divisors.jl [OUTPUT.tsv]")
    end
end
