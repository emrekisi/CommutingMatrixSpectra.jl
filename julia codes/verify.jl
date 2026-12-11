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
            @assert (system_number(n,ids) in y.ns) == isempty(expected)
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
        spectra,target,units=problem(name; with_units=true)
        y=catalogue(spectra,target,units)
        @assert count(g->!g.zmc,y.groups)==countgroups
        total=check(y)
        println("$name: $total support checks, $countgroups public groups")
        if name=="3_tripotent"
            # An interrupted prefix may report only its completed levels.
            prefix=catalogue(spectra,target,units;maxlevel=4,batchsize=1)
            limit=sum(binomial(length(y.rows),i) for i in 1:4)
            @assert !prefix.complete
            @assert all(id -> (id in prefix.ns) == (id in y.ns),1:limit)
            @assert all(r -> last(r)<=limit,prefix.ns.ranges)
            @assert prefix.counts==y.counts[1:4]
            @assert sum(length,prefix.ns.ranges)==236
            g=filter(g->!g.zmc,y.groups)[44]
            @assert g.members[1].num==551 && length(g.full.rhs)==14
            for ids in ((1,6,8),(1,6,12))
                group=only([g for g in y.groups if any(v->v.ids==ids,g.members)])
                @assert length(group.full.rhs)==18
            end
        end
    end
    function check_rows(alphabets, target, units, expected_rows)
        result = catalogue(alphabets, target, units; maxlevel=1)
        @assert result.units == units
        @assert length(result.rows) == expected_rows
    end
    D = Eis[0, 1, ω, ω^2]
    check_rows([Eis[0,1], Eis[1,-1], D], D, [1], 16)
    G = Complex{Rational{Int}}
    fifth = G[0,1,-1,im,-im]
    check_rows([fifth, fifth], fifth, G[1,-1,im,-im], 6)
    check_rows([G[0,1,-1], fifth], fifth, [1,-1], 7)
    # Older calls without a declaration retain their established results.
    scaled = [-2, 0, 2]
    @assert catalogue([scaled], scaled).units == [1, -1]
    @assert catalogue([scaled], [0, 1]).units == [1]
    @assert catalogue([scaled, [0, 2]], scaled).units == [1]
    # If the one-row level is infeasible, the suffix is already decided.
    stopped=catalogue([[1,2]],[0],[1];maxlevel=1)
    @assert stopped.complete && stopped.ns.ranges==[1:3]
    emptyrows=catalogue([[0]],[0],[1])
    @assert emptyrows.complete && isempty(emptyrows.ns.ranges)
    # Check numeric membership and row deletion beyond machine-size identifiers.
    rows=Tuple(3:24)
    columns=Vector{BigInt}[]
    for _ in rows
        C.extend_ranks!(columns,85)
    end
    upper=sum(binomial(big(85),j) for j in 1:length(rows))
    @assert C.candidate_number(columns,upper,rows)==system_number(85,rows)>typemax(Int)
    right=system_number(85,(rows[1:end-2]...,rows[end]))
    ns=C.NoSolutionIndex(UnitRange{BigInt}[])
    @assert !C.rejected_parent(ns,columns,rows,right)
    for h in 1:length(rows)-2
        id=system_number(85,(rows[1:h-1]...,rows[h+1:end]...))
        @assert C.rejected_parent(C.NoSolutionIndex([id:id]),columns,rows,right)
    end
end
abspath(PROGRAM_FILE)==(@__FILE__) && main()
