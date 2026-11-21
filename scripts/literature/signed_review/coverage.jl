# A support-first count independent of the generator-closure enumeration.
function triplet_population()
    rows = [(x,y,z) for x in TARGET for y in TARGET for z in TARGET
            if (x,y,z)!=(0,0,0) && canonical3((x,y,z))==(x,y,z)]
    cell(j) = 1<<(j-1)
    function familymasks(basis)
        B = Q.([rows[i][j] for i in basis, j in 1:3])
        n = length(basis)
        columns = [findall(j->!iszero(mask&cell(j)),1:3) for mask in 1:7 if count_ones(mask)==n]
        piv = first(cols for cols in columns if !iszero(det(B[:,cols])))
        inverse = inv(B[:,piv])
        free = setdiff(1:3,piv)
        dirs = Vector{Q}[]
        for j in free
            v = zeros(Q,3)
            v[j] = 1
            v[piv] = -(inverse*B[:,j])
            push!(dirs,v)
        end
        horizontal = [all(v->iszero(dot(v,r)),dirs) for r in rows]
        masks = Int[]
        for y in Iterators.product(ntuple(_->TARGET,n)...)
            c = zeros(Q,3)
            c[piv] = inverse*collect(y)
            all(j -> !iszero(c[j]) || any(v->!iszero(v[j]),dirs), 1:3) || continue
            push!(masks,sum((cell(i) for (i,r) in enumerate(rows) if horizontal[i] && dot(c,r) in TARGET);init=0))
        end
        masks
    end
    feasible = assignments = 0
    cache = Dict{Tuple,Vector{Int}}()
    for s in 1:(1<<length(rows))-1
        occ = findall(i->!iszero(s&cell(i)),eachindex(rows))
        all(j->any(i->!iszero(rows[i][j]),occ),1:3) || continue
        basis = Int[first(occ)]
        for i in Iterators.drop(occ,1)
            if length(basis)==1
                push!(basis,i) # row signs were normalized, so two distinct rows are independent
            elseif !iszero(dot(cross(collect(rows[basis[1]]),collect(rows[basis[2]])),rows[i]))
                push!(basis,i)
                break
            end
        end
        fam = get!(cache,Tuple(basis)) do
            familymasks(basis)
        end
        n = count(m->(s&m)==s,fam)
        feasible += n>0
        assignments += n
    end
    feasible,assignments
end

function verify_triplet_readings(out,rules,omitted_path)
    # Each later reading contains the literal one. To compare their unions it
    # suffices to retest the components missed by the original exhaustive audit.
    num_supports,total = triplet_population()
    @assert (num_supports,total)==(1866,8260)
    missing = table(omitted_path)
    @assert length(missing)==158
    modes = (:printed,:permuted,:equality_signed)
    misses = zeros(Int,3)
    lower = zeros(Int,3)
    supps = [Set{String}() for mode in modes]
    orbit3(rows) = Set(Tuple(sort!([canonical3(orient(r,p,s)) for r in rows]))
                       for p in permutations(3) for s in signs(3))
    shapes = Dict("d30"=>orbit3(D30_ROWS),"d31"=>orbit3(D31_ROWS))
    missed_points = Dict(k=>0 for k in keys(shapes))
    missed_supports = Dict(k=>Set{String}() for k in keys(shapes))
    open(joinpath(out,"th6_alternative_readings.tsv"),"w") do io
        println(io,"actual_support\tparticular\taffine_directions\treading\tcontaining_source_items")
        for row in missing
            rows = options(row["support_rows"])
            point = only(options(row["particular"]))
            nulls = isempty(row["directions"]) ? () : options(row["directions"])
            for (k,mode) in enumerate(modes)
                hits = [d for (d,(pred,rhs)) in enumerate(rules) if accepts(d,pred,rhs,rows,point,mode,nulls)]
                if isempty(hits)
                    misses[k]+=1
                    lower[k]+=!isempty(nulls)
                    push!(supps[k],row["support_rows"])
                    if mode == :equality_signed
                        key = Tuple(sort!(canonical3.(rows)))
                        orbit = only(name for (name,sets) in shapes if key in sets)
                        missed_points[orbit]+=1
                        push!(missed_supports[orbit],row["support_rows"])
                    end
                end
                println(io,join((row["support_rows"],row["particular"],row["directions"],mode,
                                 isempty(hits) ? "none" : join(hits,",")),'\t'))
            end
        end
    end
    @assert misses==[158,110,104] && lower==[54,6,0]
    @assert length(supps[1])==47 && length(supps[3])==28
    open(joinpath(out,"th6_union_counts.tsv"),"w") do io
        println(io,"reading\tfeasible_labelled_supports\ttrue_support_components\tcovered\tmissed\tmissed_lines\tmissed_points\tsupports_with_a_missed_component")
        for (i,mode) in enumerate(modes)
            println(io,join((mode,num_supports,total,total-misses[i],misses[i],lower[i],misses[i]-lower[i],length(supps[i])),'\t'))
        end
    end
    @assert missed_points==Dict("d30"=>56,"d31"=>48)
    open(joinpath(out,"th6_remaining_orbits.tsv"),"w") do io
        println(io,"new_orbit\tlabelled_supports_with_an_omission\tmissed_support_coefficient_points")
        for name in ("d30","d31")
            println(io,join((name,length(missed_supports[name]),missed_points[name]),'\t'))
        end
    end
    println("Theorem 6 coverage on 8,260 labelled support-components: ",join(total .- misses,", "),".")
end
