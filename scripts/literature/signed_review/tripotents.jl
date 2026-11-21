# Scalar substitution uses the published canonical zero sets and coefficient
# options transcribed in the original Th. 6 audit. No prior coverage labels enter.
const EQ = (2, 3, 6, 8, 10, 19)
const HALF_OR_SUM = (4, 5, 7, 9, 28)
const D30_ROWS = [(1,1,1), (1,0,-1), (1,-1,0), (0,1,-1)]
const D31_ROWS = [(1,1,1), (1,0,0), (1,0,-1), (0,1,1)]

function printed_frames(d, mode)
    id = (1,2,3)
    ps = if mode != :printed
        permutations(3)
    elseif d in (5,7)
        [id, (2,1,3)]
    elseif d in (1,4,9,11,27,28,31)
        [id]
    else
        permutations(3)
    end
    ss = if mode == :all_signed || (mode == :equality_signed && d in EQ)
        signs(3)
    elseif d in (25,31)
        [(1,1,1)]
    elseif d in EQ
        Iterators.product((1,), (-1,1), d == 3 ? (-1,1) : (1,))
    elseif d in HALF_OR_SUM
        Iterators.product((-1,1), (-1,1), (1,))
    else
        signs(3)
    end
    Iterators.product(ps, ss)
end

function effective(d, t)
    a,b,z = t
    d in EQ && return (a+b,z)
    d == 4 && return (a+z/2,b+z/2)
    d == 5 && return (a+z,b+2z)
    d in (7,9,28) && return (a+z,b+z)
    t
end
canonical3(row) = first(filter(!iszero,row)) > 0 ? row : .-row
function accepts(d, predicate, rhs, rows, c, mode, nullspace=())
    for (p,s) in printed_frames(d,mode)
        t = orient(c,p,s)
        seen = d == 1 ? sum(t) in TARGET : effective(d,t) in rhs
        seen || continue
        # A finite set of right-hand sides contains an affine component
        # precisely when all its direction vectors vanish under this map.
        flat = all(nullspace) do h
            v = orient(h,p,s)
            d == 1 ? iszero(sum(v)) : all(iszero,effective(d,v))
        end
        flat || continue
        transformed = [orient(row,p,s) for row in rows]
        all(row -> canonical3(row) in predicate, transformed) || continue
        d in EQ && all(row -> row[1] == row[3], transformed) && continue
        return true
    end
    false
end
function d20(x,y,z)
    (-8x - 6x^2*y + 12x*y^2 + 10y + 12x^2*z - 48x*y*z +
     48y^2*z + 48x*z^2 - 96y*z^2 + 28z)//27
end

function verify_tripots(out, source, omitted_path)
    @assert length(source) == 31
    rules = [(Set(options(row["matrix_predicate_mask"])),
              d == 1 ? Set() : with_sign(options(row["coefficient_representatives"])))
             for (d,row) in enumerate(source)]
    c30 = (1//3,1//3,1//3)
    ternary_rows = [(x,y,z) for x in TARGET for y in TARGET for z in TARGET
                    if (x,y,z) != (0,0,0) && canonical3((x,y,z)) == (x,y,z)]
    @assert Set(r for r in ternary_rows if dot(r,c30) in TARGET) == Set(D30_ROWS)
    equal_thirds = [d for d in 1:31 if d != 1 && length(first(rules[d][2])) == 3 &&
                    any(t -> all(x -> abs(x)==1//3,t),rules[d][2])]
    @assert equal_thirds == [20]
    @assert Set(t for t in rules[20][2] if all(x -> abs(x)==1//3,t)) == with_sign([c30])
    @assert abs(det(Q.(reduce(vcat,permutedims(collect(r)) for r in D30_ROWS[1:3])))) == 3
    @assert d20(0,1,-1) == -6
    # On this support none of the twelve relation-type items can survive.
    # The remaining nineteen clauses are also tested directly under every frame.
    weak_rows = [(0,1,1),(1,-1,1)]
    weak_c = (5//1,2//1,-3//1)
    false_rows = [(1,0,1),(1,-1,-1)]
    false_c = (-1//1,-5//1,2//1)
    tests = [("new_d30",D30_ROWS,c30),("new_d31",D31_ROWS,(1//1,-3//1,2//1)),
             ("fixed_d4",weak_rows,weak_c),("printed_d5",false_rows,false_c),
             ("signed_d6",[(1,1,-1),(0,0,1)],(-3//1,5//1,1//1))]
    open(joinpath(out,"tripotent_witnesses.tsv"),"w") do io
        println(io,"witness\treading\tlevels\taccepted_source_items")
        for (name,rows,coef) in tests, mode in (:printed,:permuted,:equality_signed,:all_signed)
            levels = [dot(row,coef) for row in rows]
            hits = [d for (d,(pred,rhs)) in enumerate(rules) if accepts(d,pred,rhs,rows,coef,mode)]
            if name == "new_d30"
                @assert levels == [1,0,0,0] && isempty(hits)
            elseif name == "new_d31"
                @assert levels == [0,1,-1,-1] && isempty(hits)
            elseif name == "signed_d6"
                @assert levels == [1,1] && (mode in (:printed,:permuted) ? isempty(hits) : 6 in hits)
            elseif name == "fixed_d4"
                @assert levels == [-1,0] && (mode == :printed ? isempty(hits) : 4 in hits)
            else
                @assert levels == [1,2] && 5 in hits
            end
            println(io,join((name,mode,coordinates(levels),isempty(hits) ? "none" : join(hits,",")),'\t'))
        end
    end
    verify_triplet_readings(out, rules, omitted_path)
    # All four constraints are indispensable. Column coefficients are nonzero.
    omissions = [(1,1,1), (2//3,-1//3,-4//3), (2//3,-4//3,-1//3), (1//3,-2//3,4//3)]
    open(joinpath(out,"d30_minimum.tsv"),"w") do io
        println(io,"omitted_row\tcoefficients\tall_four_levels")
        for (i,v) in enumerate(omissions)
            levels = [dot(r,v) for r in D30_ROWS]
            @assert all(!iszero,v) && findall(x->x ∉ TARGET, levels) == [i]
            println(io,join((coordinates(D30_ROWS[i]),coordinates(v),coordinates(levels)),'\t'))
        end
    end
    levels_to_d5 = Set((u,u-w) for u in TARGET for w in TARGET)
    @assert levels_to_d5 == with_sign([(0,0),(1,0),(0,1),(1,1),(1,2)])
    @assert setdiff(rules[5][2],levels_to_d5) == with_sign([(1,-1),(-1,2)])
    @assert setdiff(levels_to_d5,rules[5][2]) == with_sign([(1,1),(1,2)])
    # The original two-row example is caught by d4 when its labels are permuted.
    p,s = (2,3,1),(-1,1,1)
    @assert effective(4,orient(weak_c,p,s)) == (1//2,-1//2)
    @assert all(r -> begin x,y,z=orient(r,p,s); x+y==2z end, weak_rows)
    open(joinpath(out,"d5_effective_pairs.tsv"),"w") do io
        println(io,"effective_pair\tprinted\tvalid_on_both_directions")
        for v in sort!(collect(union(rules[5][2],levels_to_d5)))
            println(io,join((coordinates(v),v in rules[5][2],v in levels_to_d5),'\t'))
        end
    end
end
