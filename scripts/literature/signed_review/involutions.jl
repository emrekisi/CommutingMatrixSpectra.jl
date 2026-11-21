const IV = [(1,a,b,c) for a in (1,-1) for b in (1,-1) for c in (1,-1)]
const INDEX4 = Dict(v => i for (i,v) in enumerate(IV))
const FRAMES4 = collect(Iterators.product(permutations(4),signs(4)))
const SRC_TO_NEW = [1,2,3,4,5,8,6,7,9]

directions(mask) = [r for (j,r) in enumerate(IV) if !iszero(mask & (1<<(j-1)))]
ivmask(rows) = sum((1<<(INDEX4[r]-1) for r in rows); init=0)
function orientmask(mask,p,s)
    ivmask([v[1] .* v for v in (orient(x,p,s) for x in directions(mask))])
end
orbit4(mask) = Set(orientmask(mask,p,s) for (p,s) in FRAMES4)
function source_predicate(k,r)
    a,b,c,d = r
    k == 1 && return a==b==c==d
    k == 2 && return b==c==d
    k == 3 && return a==b && c==d
    k in (4,6) && return a==b
    k == 5 && return a+b+c==d
    k == 7 && return -4a+3b+3c+3d-2a*b*c-2a*b*d-2a*c*d+b*c*d==0
    k == 8 && return -6a-6b+9c+9d+3a*b*c+3a*b*d-6a*c*d-6b*c*d==0
    a+b+c-d+a*b*c-a*b*d-a*c*d-b*c*d==0
end
function effective_row(k,r)
    k == 1 && return (r[1],)
    k == 2 && return (r[1],r[2])
    k == 3 && return (r[1],r[3])
    k in (4,6) && return (r[1],r[3],r[4])
    k == 5 && return (r[1],r[2],r[3])
    r
end
function th7_options()
    h=1//2
    base = Dict{Int,Set}(
        1=>with_sign([(0,),(1,)]),
        2=>with_sign([(1,0),(h,h),(h,-h)]),
        3=>with_sign([(1,0),(0,1),(h,h),(h,-h),(0,0)]),
        4=>with_sign([(-1,1,1),(-h,h,1),(-h,1,h),(0,h,h),(0,h,-h),(-1,h,h)]),
        5=>with_sign([(1,0,0),(0,1,0),(h,h,0),(0,0,1),(-1,1,1),(-h,h,1),(h,0,h),
                     (-h,1,h),(0,h,h),(-h,0,h),(0,h,-h),(-1,h,h),(h,-h,0),(0,0,0)]),
        6=>with_sign([(0,h,h),(0,h,-h)]))
    for r in table(joinpath(FINITE,"e_values.tsv"))
        k=parse(Int,r["case"][2:end])
        base[k]=with_sign(options(r["coefficients_up_to_overall_sign"]))
    end
    base
end
function catalog4()
    dic=Dict{Int,Int}()
    for row in table(joinpath(FINITE,"de_catalog.tsv"))
        id = row["id"]
        startswith(id,"e") || continue
        dic[parse(Int,id[2:end])] = ivmask(IV[parse.(Int,split(row["closure_rows"],','))])
    end
    dic
end
function verify_involutions(out)
    printed = th7_options()
    cat = catalog4()
    truth5 = Set(((a+b)//2,(a-d)//2,(b-d)//2) for a in TARGET for b in TARGET for d in TARGET)
    wrong = with_sign([(-1,1,1),(-1,1//2,1//2),(-1//2,1,1//2),(-1//2,1//2,1)])
    corrected = Set((-u,v,w) for (u,v,w) in wrong)
    @assert length(printed[5]) == length(truth5) == 27
    @assert setdiff(printed[5],truth5) == wrong && setdiff(truth5,printed[5]) == corrected
    println("Theorem 7(e5): ",length(wrong)," spurious signed triples and ",length(corrected)," missing.")
    open(joinpath(out,"e5_effective_triples.tsv"),"w") do io
        println(io,"effective_triple\tprinted\tvalid_on_all_three_directions")
        for v in sort!(collect(union(printed[5],truth5)))
            println(io,join((coordinates(v),v in printed[5],v in truth5),'\t'))
        end
    end
    pred = [ivmask(filter(r->source_predicate(k,r),IV)) for k in 1:9]
    open(joinpath(out,"th7_crosswalk.tsv"),"w") do io
        println(io,"source_clause\tnew_generator_orbit\tdirections_in_predicate\tdirections_valid_for_all_options\tprinted_signed_options\tvalid_on_entire_predicate\tcommon_for_corrected_list")
        for k in 1:9
            rows = directions(pred[k])
            ok(r,v) = dot(effective_row(k,r),v) in TARGET
            common = ivmask(filter(r -> all(v->ok(r,v),printed[k]),rows))
            good = count(v -> all(r->ok(r,v),rows),printed[k])
            new_options = k==5 ? truth5 : printed[k]
            match_mask = ivmask(filter(r -> all(v->ok(r,v),new_options),rows))
            @assert match_mask in orbit4(cat[SRC_TO_NEW[k]])
            @assert good == [3,6,9,4,19,4,24,8,2][k]
            println(io,join(("e$k","e$(SRC_TO_NEW[k])",count_ones(pred[k]),count_ones(common),
                             length(printed[k]),good,count_ones(match_mask)),'\t'))
        end
    end
    cases = [(4,(-1//2,-1//2,1,1)), (5,(-3,-1,-1,2)),
             (8,(1//2,-1,1//2,1)), (9,(3//4,1//4,1//4,-1//4))]
    open(joinpath(out,"th7_false_positives.tsv"),"w") do io
        println(io,"source_item\tactual_support_hex\tcoefficient\teffective_option\tlevels")
        for (k,c) in cases
            o = k==4 ? (c[1]+c[2],c[3],c[4]) : k==5 ? Tuple(c[i]+c[4] for i in 1:3) : c
            @assert o in printed[k] && all(!iszero,c)
            vals = [dot(r,c) for r in directions(pred[k])]
            @assert any(x -> x ∉ TARGET, vals)
            println(io,join(("e$k",string(pred[k],base=16),coordinates(c),coordinates(o),coordinates(vals)),'\t'))
        end
    end
    c = (-3,-3,-3,4)
    @assert all(r -> dot(r,c) in TARGET, directions(pred[5]))
    @assert Tuple(c[i]+c[4] for i in 1:3) ∉ printed[5]
    check_large_orbits(out,cat,pred,printed)
end

# Five or more of the eight projective directions span Q^4. Enumerate the
# 3^4 target assignments on a row basis directly and check the remaining rows.
function points_on(mask)
    mat(rs) = reduce(vcat, (permutedims(collect(r)) for r in rs))
    basis = first(m for m in 1:255 if (m&mask)==m && count_ones(m)==4 &&
                  !iszero(det(Q.(mat(directions(m))))))
    inverse_basis = inv(Q.(mat(directions(basis))))
    rows = directions(mask)
    points = NTuple{4,Q}[]
    for y in Iterators.product(ntuple(_->TARGET,4)...)
        c=Tuple(inverse_basis*collect(y))
        all(!iszero,c) && all(r -> dot(r,c) in TARGET,rows) && push!(points,c)
    end
    points
end
function check_large_orbits(out,cat,pred,printed)
    # Apply the same signed permutation to an option and to its polynomial.
    sources = Dict{NTuple{4,Q}, Set{Tuple{Int,Int}}}()
    for k in (8,9), (p,s) in FRAMES4
        mask = orientmask(pred[k],p,s)
        for option in printed[k]
            admissible=get!(sources,orient(option,p,s),Set{Tuple{Int,Int}}())
            push!(admissible,(k,mask))
        end
    end
    bymask = Dict(m=>k for k in 10:14 for m in orbit4(cat[k]))
    counts=zeros(Int,5,5)
    open(joinpath(out,"th7_large_support_points.tsv"),"w") do io
        println(io,"new_orbit\tactual_support_hex\tcoefficient\tmatched_source_items")
        for m in 1:255
            5 <= count_ones(m) <= 7 || continue
            k=bymask[m]
            counts[k-9,1]+=1
            for c in points_on(m)
                matched = sort!(unique([j for (j,mask) in get(sources,c,Set{Tuple{Int,Int}}()) if (m&mask)==m]))
                @assert !isempty(matched)
                counts[k-9,2]+=1
                counts[k-9,matched==[8] ? 3 : matched==[9] ? 4 : 5]+=1
                println(io,join(("e$k",string(m,base=16),coordinates(c),join(matched,",")),'\t'))
            end
        end
    end
    @assert vec(sum(counts,dims=1))==[92,560,96,176,288]
    open(joinpath(out,"th7_large_orbits.tsv"),"w") do io
        println(io,"new_orbit\tlabelled_supports\tlabelled_support_coefficient_pairs\tonly_e8\tonly_e9\tboth")
        for k in 10:14
            println(io,join(["e$k";string.(counts[k-9,:])],'\t'))
        end
    end
    println("Theorem 7(e8)/(e9) under consistent signed relabelling: all 560 labelled support-point pairs on 92 supports of sizes five to seven.")
end
