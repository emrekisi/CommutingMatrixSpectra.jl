# Characteristic IDs use the minimum full-grid bit mask under the manuscript's
# coordinate unit groups and permutations of equal input alphabets.
const support_rows=Vector{Vector{String}}()
function canonical_mask(rows,H)
    X=sort(unique(first.(rows)));Y=sort(unique(last.(rows)))
    sxset=X==sort(-X) ? (-1,1) : (1,)
    syset=Y==sort(-Y) ? (-1,1) : (1,)
    values=Int[]
    for swap in (X==Y ? (false,true) : (false,)),sx in sxset,sy in syset
        m=0
        for (i,(u,v)) in pairs(rows)
            iszero(H & bit(i)) && continue
            x,y=swap ? (v,u) : (u,v)
            m|=bit(only(findall(==((sx*x,sy*y)), rows)))
        end
        push!(values,m)
    end
    return minimum(values)
end
function solutionfamilies(rows,R)
    # Independent check through the existing package's exact affine-space solver.
    sol=Set([TLC.Affine{Q}(Vector{Vector{Q}}())])
    for (i,(x,y)) in pairs(rows)
        iszero(bit(i)&R) && continue
        sol=TLC.intersect_sets(sol,TLC.solve_single(Q[x,y],Q[0,1],2),2)
    end
    return sol
end
familystring(sol)=join(sort([isempty(f.rows) ? "all" : join(["("*qtxt(r[1])*")a1+("*qtxt(r[2])*")a2="*qtxt(r[3]) for r in f.rows], " & ") for f in sol])," OR ")
function support_correspondence(num,rows,labels,allsupports,trueat,mask0)
    ids=Dict{Int,String}()
    for R in allsupports
        sol=solutionfamilies(rows,R)
        for (p,H) in trueat
            @assert any(f->all(r->r[1]*p[1]+r[2]*p[2]==r[3],f.rows),sol)==submask(R,H)
        end
        isempty(sol) && continue
        family=[H for H in values(trueat) if submask(R,H)]
        C=reduce(&,family) & ~mask0
        cmd=canonical_mask(rows,C)
        id="R19-2.$num-C"*uppercase(string(cmd;base=16,pad=2))
        ids[R]=id
        push!(support_rows,[string("2.",num),masktext(R,labels),masktext(C,labels),id,masktext(cmd,labels),familystring(sol)])
    end
    return ids
end

