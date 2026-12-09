include("catalogue.jl")
using .SpectralCatalogue
const C=SpectralCatalogue

# Independent check of every support using one row basis. Since the chosen
# rows span all rows, each additional test is constant on each affine branch.
function check(y)
    n,m=length(y.rows),length(y.alph)
    lookup=Dict(v.ids=>(g,v) for g in y.groups for v in g.members)
    total=0
    for k in 1:n
        C.each_subset(n,k) do ids
            T=eltype(y.target)
            A=T[y.rows[i][j] for i in ids,j in 1:m]
            _,_,base=C.elimination(Matrix(transpose(A)))
            f=C.multiple_rhs(A[base,:],y.target)
            cells=A[:,f.pivots]
            expected=Set(v for v in f.rhs if all(in(y.target),C.apply_rows(cells,v)))
            rec=get(lookup,Tuple(ids),nothing)
            @assert isempty(expected)==isnothing(rec)
            if !isnothing(rec)
                g,v=rec
                R,_,rhs=C.transported(g.full,y.acts[v.action])
                @assert R==f.R && Set(rhs)==expected
                @assert g.zmc==any(j->all(iszero,A[:,j]),1:m)
                @assert v.num==system_number(n,ids)
            end
            total+=1
            true
        end
    end
    total
end
function main()
    for (name,countgroups) in (("2_cubic",47),("2_quadripotent",4),("3_tripotent",47),("4_involutive",14))
        spectra,target=problem(name)
        y=catalogue(spectra,target)
        @assert count(g->!g.zmc,y.groups)==countgroups
        total=check(y)
        println("$name: $total support checks, $countgroups public groups")
        if name=="3_tripotent"
            g=filter(g->!g.zmc,y.groups)[44]
            @assert g.members[1].num==551 && length(g.full.rhs)==14
            for ids in ((1,6,8),(1,6,12))
                group=only([g for g in y.groups if any(v->v.ids==ids,g.members)])
                @assert length(group.full.rhs)==18
            end
        end
    end
end
abspath(PROGRAM_FILE)==(@__FILE__) && main()
