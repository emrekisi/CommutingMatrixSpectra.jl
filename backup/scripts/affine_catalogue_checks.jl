# Orthogonal checks using the original characteristic-zero equation/intersection solver.
include(joinpath(@__DIR__, "affine_catalogue.jl"))
using .AffineCatalogue
const AC=AffineCatalogue
const CMS=AC.CMS
const RefLC=CMS.TripotentLC
signature(A)=Tuple(Tuple(v) for v in A)

function explicit_census(kind,m)
    D=AC.exact_alphabet(kind); T=eltype(D)
    rows,_=CMS.lhs_vectors(CMS.problem(fill(D,m),D))
    single=[RefLC.solve_single(row,D,m) for row in rows]
    counts=[Set{Tuple}() for j in 0:m];push!(first(counts),())
    for r in 1:m
        for ids in RefLC.combinations_(collect(eachindex(rows)),r)
            A=single[ids[1]]
            for i in ids[2:end]
                A=RefLC.intersect_sets(A,single[i],m)
            end
            for flat in A
                push!(counts[1+length(flat.rows)],signature(flat.rows))
            end
        end
    end
    counts,rows
end
function expanded(kind,m,codes)
    D=AC.exact_alphabet(kind); u=length(D)-1
    ChartKeys=Set{Tuple}()
    for perm in RefLC.permutations_(m+1)
        # The common scaling has no effect on a row space.
        for rest in Iterators.product(ntuple(_->0:u-1,m)...)
            A=AC.recover_chart(kind,m,codes;permutation=perm,phases=[0,rest...])
            push!(ChartKeys,signature(A))
        end
    end
    ChartKeys
end

function check_input_orbits(kind,m,direct,lines)
    g=AC.Geometry(kind,Val(m+1)); D=AC.exact_alphabet(kind);u=length(D)-1
    physical=[zeros(Int,3) for r in 0:m]
    for (rank,source) in enumerate(direct)
        seen=Set{Tuple}()
        for flat in source
            flat in seen && continue
            T=eltype(D)
            eqs=[T[x for x in v] for v in flat]
            uses_all=all(j->any(row->!iszero(row[j]),eqs),1:m)
            members=Set{Tuple}()
            for perm in RefLC.permutations_(m), ph in Iterators.product(ntuple(_->0:u-1,m)...)
                changed=Vector{T}[vcat([v[perm[j]]*D[2+ph[j]] for j in 1:m],v[end]) for v in eqs]
                push!(members,signature(RefLC.rref_aug(changed,m)))
            end
            @assert issubset(members,source) && isdisjoint(members,seen)
            union!(seen,members)
            physical[rank][1]+=1
            uses_all && (physical[rank][2]+=1;physical[rank][3]+=length(members))
        end
    end
    reconstructed=[zeros(Int,3) for r in 0:m]
    lookup=Dict(c=>r for (c,r) in zip(g.raw_codes,g.rows))
    for line in lines
        f=split(line,'\t');rank=parse(Int,f[3]);weight=parse(Int,f[5])
        codes=f[6]=="-" ? Int[] : parse.(Int,split(f[6],','))
        basis=typeof(g.rows)()
        for c in codes
            basis=AC.extend(basis,AC.residual(basis,lookup[c]))
        end
        zeros_at=[j for j in 1:m+1 if all(v->v[j]==0,basis)]
        for role in AC.target_roles(g,basis)
            reconstructed[rank+1][1]+=1
            all(in(role),zeros_at) && length(zeros_at)<=1 || continue
            reconstructed[rank+1][2]+=1
            reconstructed[rank+1][3]+=weight*length(role)÷(m+1)
        end
    end
    @assert physical==reconstructed
end

function checksmall(kind,m)
    direct,rows=explicit_census(kind,m)
    io=IOBuffer();su=IOBuffer()
    AC.enumerate!(AC.Geometry(kind,Val(m+1)),m,io,su)
    small=split(chomp(String(take!(su))),'\n')
    @assert [parse(Int,split(x,'\t')[end]) for x in small]==length.(direct)
    if m==2
        byrank=[Set{Tuple}() for j in 0:m]
        lines=split(chomp(String(take!(io))),'\n')
        for line in lines
            f=split(line,'\t');r=parse(Int,f[3]);count=parse(Int,f[5])
            codes=f[6]=="-" ? Int[] : parse.(Int,split(f[6],','))
            keys=expanded(kind,m,codes)
            @assert length(keys)==count && isdisjoint(byrank[r+1],keys)
            union!(byrank[r+1],keys)
        end
        @assert byrank==direct
        check_input_orbits(kind,m,direct,lines)
        # For every support (including the empty one) compare complete unions.
        D=AC.exact_alphabet(kind); T=eltype(D)
        for mask in 0:(1<<length(rows))-1
            selected=[x for (j,x) in pairs(rows) if !iszero(mask & (1<<(j-1)))]
            result=Set([RefLC.Affine(Vector{T}[])])
            for row in selected
                result=RefLC.intersect_sets(result,RefLC.solve_single(row,D,m),m)
            end
            @assert Set(signature(t.rows) for t in result)==Set(signature(t) for t in AC.fixed_support(kind,m,selected))
        end
    end
    println(kind,'\t',m,'\t',join(length.(direct),','))
end
if abspath(PROGRAM_FILE)==@__FILE__
    println("spectrum\tinputs\texact_labelled_affine_flats_rank_0_to_m")
    for kind in ("tripotent","quadripotent"), m in 2:3
        checksmall(kind,m)
    end
end

