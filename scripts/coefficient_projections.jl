# Exact projections of isolated tripotent solutions. Run from any directory:
# julia --project=. scripts/coefficient_projections.jl [max_inputs=6] [results_directory]
using LinearAlgebra

function foreach_weight(action, path, width)
    open(path) do io
        split(readline(io), '\t') == ["w$i" for i in 1:width] ||
            error("Unexpected weight columns in $path")
        for line in eachline(io)
            vals = parse.(Int, split(line, '\t'))
            length(vals) == width && issorted(vals) && first(vals) > 0 && reduce(gcd, vals) == 1 ||
                error("Invalid primitive sorted weight in $path")
            action(vals)
        end
    end
end

function positive_products(w)
    sums = Set([0])
    for weight in w
        previous = collect(sums)
        for subtotal in previous
            push!(sums, subtotal + weight, subtotal - weight)
        end
    end
    sort!([t for t in sums if t > 0])
end

function exact_rank(matrix)
    a = Rational{BigInt}.(matrix)
    pivots = 0
    for col in axes(a, 2)
        selected = findfirst(i -> !iszero(a[i, col]), pivots+1:size(a,1))
        isnothing(selected) && continue
        row = pivots + selected
        pivots += 1
        a[row,:], a[pivots,:] = a[pivots,:], a[row,:]
        for i in pivots+1:size(a,1)
            multiplier = a[i,col] / a[pivots,col]
            a[i,:] .-= multiplier .* a[pivots,:]
        end
    end
    pivots
end

function extreme_example(weight, m)
    normal = vcat(weight, zeros(Int, m-length(weight)))
    ternary = Iterators.product(ntuple(_ -> -1:1, m)...)
    targetden = first(positive_products(weight))
    firstcol = collect(first(s for s in ternary if dot(normal,s) == targetden))
    cols = reshape(firstcol, m, 1)
    for s in ternary
        iszero(dot(normal,s)) || continue
        next = hcat(cols,collect(s))
        exact_rank(next) == size(next,2) || continue
        cols = next
        size(cols,2) == m && break
    end
    b = sign.(normal)
    c = Rational{BigInt}.(cols) \ Rational{BigInt}.(b)
    @assert first(c) == sum(weight)//targetden
    live = findall(!iszero,c)
    # A zero component can be removed. A nonsingular minor preserves the other
    # components, and unit rows add as many nonzero coefficients as necessary.
    if length(live) < m
        ids = Int[]
        for i in 1:m
            test = vcat(ids,i)
            if exact_rank(cols[test,live]) == length(test)
                push!(ids,i)
            end
            length(ids) == length(live) && break
        end
        padded = Matrix{Int}(I,m,m)
        k = length(live)
        padded[1:k,1:k] .= cols[ids,live]
        cols = padded
        b = vcat(b[ids],ones(Int,m-k))
        c = vcat(c[live],ones(Rational{BigInt},m-k))
    end
    @assert cols*c == b && all(!iszero,c) && exact_rank(cols) == m
    cols,b,c
end

function run_projections(max_inputs, dir)
    max_inputs >= 2 || throw(ArgumentError("At least two inputs are needed"))
    for k in 2:max_inputs-1
        path = joinpath(dir,"tripotent_isolated_m$k.tsv")
        isfile(path) || throw(ArgumentError("Generate $path before computing this projection"))
    end
    data = IOBuffer()
    example = IOBuffer()
    println(data,"inputs\tnumerator\tdenominator")
    println(example,"inputs\tminimum_absolute\tmaximum_absolute\tbasis_rows\tassigned_values\tcoefficients")
    found = Set{Rational{Int}}()
    seen = Set{Tuple{Vararg{Int}}}()
    winning = Int[]
    biggest = 0//1
    function extend(w)
        sums = positive_products(w)
        key = Tuple(sums)
        key in seen && return
        push!(seen,key)
        for p in sums, q in sums
            push!(found,p//q)
        end
        next = last(sums)//first(sums)
        if next > biggest
            winning = copy(w)
            biggest = next
        end
    end
    extend([1])
    for m in 2:max_inputs
        if m == 2
            extend([1,1])
        else
            foreach_weight(extend,joinpath(dir,"tripotent_isolated_m$(m-1).tsv"),m)
        end
        @assert all(v -> inv(v) in found,found)
        @assert minimum(found)==inv(biggest) && maximum(found)==biggest
        if m <= 5 && isfile(joinpath(dir,"tripotent_isolated_m$m.tsv"))
            direct = Set{Rational{Int}}()
            foreach_weight(joinpath(dir,"tripotent_isolated_m$m.tsv"), m+1) do w
                for i in eachindex(w), j in eachindex(w)
                    i != j && push!(direct,w[i]//w[j])
                end
            end
            direct == found || error("The cofactor and full-vector projections disagree for m=$m")
        end
        for v in sort!(collect(found))
            println(data,join((m,numerator(v),denominator(v)),'\t'))
        end
        B,b,c = extreme_example(winning,m)
        fmt(v) = join(v,",")
        matrix = join((fmt(B[i,:]) for i in 1:m),";")
        println(example,join((m,inv(biggest),biggest,matrix,fmt(b),fmt(c)),'\t'))
        println("m=$m distinct positive magnitudes=$(length(found)) minimum=$(inv(biggest)) maximum=$biggest")
    end
    write(joinpath(dir,"tripotent_coordinate_values.tsv"),take!(data))
    write(joinpath(dir,"tripotent_extreme_witnesses.tsv"),take!(example))
end

if abspath(PROGRAM_FILE) == @__FILE__
    length(ARGS) <= 2 || error("Usage: coefficient_projections.jl [max_inputs] [results_directory]")
    max_inputs = isempty(ARGS) ? 6 : parse(Int,ARGS[1])
    dir = length(ARGS) == 2 ? abspath(ARGS[2]) : joinpath(@__DIR__,"..","results")
    run_projections(max_inputs,dir)
end
