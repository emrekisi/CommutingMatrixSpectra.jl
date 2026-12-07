# Project seven-input isolated coefficients using the six-input normal catalogue.
# Restore results/tripotent_isolated_m6.dvar first. Only Julia's standard library is used.
include("coefficient_projections.jl")
include("tripotent_isolated.jl")

function each_seven_normal(action, source)
    open(source) do io
        heading = split(chomp(readline(io)), '\t')
        length(heading) == 3 && heading[1] == "tripotent-isolated-v1" &&
            parse(Int,heading[2]) == 7 || error("Expected seven-column normal catalogue")
        count = parse(Int,heading[3])
        key = zero(UInt64)
        for index in 1:count
            nextkey = key + TripotentIsolated.read_varint(io)
            nextkey > key && nextkey >> 56 == 0 || error("Invalid normal at record $index")
            key = nextkey
            action(index,TripotentIsolated.unpack(key,7))
        end
        eof(io) || error("Unexpected trailing records")
        count
    end
end

# The bit at S+t in the product records a signed sum t, with S = sum(w).
function possible_products(w)
    pol = big(1)
    for a in w
        pol = pol | (pol << a) | (pol << (2a))
    end
    pol >> sum(w)
end

function old_values(dir)
    values = Set{Rational{Int}}()
    open(joinpath(dir,"tripotent_coordinate_values.tsv")) do io
        readline(io)
        for line in eachline(io)
            m,p,q = parse.(Int, split(line,'\t'))
            m == 6 && push!(values,p//q)
        end
    end
    isempty(values) && error("Missing six-input coordinate magnitudes")
    values
end

function next_projection(dir)
    src = joinpath(dir,"tripotent_isolated_m6.dvar")
    vals = old_values(dir)  # normals padded by one or more zero coordinates
    # A sampled actual normal that realizes 1,...,prefix certifies *all* pairs in
    # that square. Sampling only changes the amount of work in the full pass.
    prefix = 0
    top = 0
    winner = (1,1,1,1,1,1,1)
    count = each_seven_normal(src) do i,w
        if sum(w) > top
            top = sum(w)
            winner = w
        end
        if i % 997 == 1
            prefix = max(prefix,trailing_zeros(~(possible_products(w) >> 1)))
        end
    end
    for p in 1:prefix, q in 1:p
        push!(vals,p//q,q//p)
    end
    # For fixed larger member p, partners[p] records every smaller member q
    # occurring with p in the same D_y. Rows whose pairs are all certified can be skipped.
    partners = [big(0) for _ in 1:top]
    complete = falses(top)
    masks = [(big(1) << (p+1))-1 for p in 1:top]
    each_seven_normal(src) do _,w
        sum(w) > prefix || return
        products = possible_products(w)
        rest = products >> (prefix+1)
        p = prefix
        while !iszero(rest)
            skip = trailing_zeros(rest)
            p += 1 + skip
            if !complete[p]
                partners[p] |= products
                complete[p] = (partners[p] & masks[p]) == masks[p]
            end
            rest >>= skip+1
        end
    end
    for p in prefix+1:top
        for q in 1:p
            isodd(partners[p] >> q) && push!(vals,p//q,q//p)
        end
    end
    all(x -> inv(x) in vals,vals) || error("Reciprocity failed")
    # A common normal of the other six basis columns gives a direct certificate of sharpness.
    smallest_product = first(positive_products(collect(winner)))
    top//smallest_product == maximum(vals) || error("The maximal-sum normal failed the sharpness check")
    B,b,c = extreme_example(collect(winner),7)
    open(joinpath(dir,"tripotent_coordinate_values_m7.tsv"),"w") do io
        println(io,"numerator\tdenominator")
        for x in sort!(collect(vals))
            println(io,numerator(x),'\t',denominator(x))
        end
    end
    open(joinpath(dir,"tripotent_extreme_m7.tsv"),"w") do io
        println(io,"inputs\tnormals_checked\tcoordinate_magnitudes\tminimum_absolute\tmaximum_absolute\tnormal\tbasis_rows\tassigned_values\tcoefficients")
        rows = join((join(B[i,:],",") for i in axes(B,1)),";")
        println(io,join((7,count,length(vals),minimum(vals),maximum(vals),join(winner,","),
                         rows,join(b,","),join(c,",")),'\t'))
    end
    println("Seven inputs, $count full-support normals, $(length(vals)) distinct magnitudes, ",
            "extrema $(minimum(vals)), $(maximum(vals)), normal $winner, certified initial square $prefix")
end

if abspath(PROGRAM_FILE) == @__FILE__
    length(ARGS) <= 1 || error("Usage: next_coordinate_projection.jl [results_directory]")
    dir = isempty(ARGS) ? joinpath(@__DIR__,"..","results") : abspath(ARGS[1])
    next_projection(dir)
end

