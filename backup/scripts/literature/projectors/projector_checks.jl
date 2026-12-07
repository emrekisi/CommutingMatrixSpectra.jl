# Finite reverse checks for all coefficients specified by R03, R06, R08 and R09
# on the nonproportional input locus. Enumerate the source candidate list,
# independently of the row-basis pass which starts from target assignments.
function reverse_two(rows,target,candidates,predicate; distinct=false)
    checks=0
    for (_,R) in supports(rows)
        all(j->any(r->!iszero(r[j]),R),1:2) || continue
        distinct && !any(r->r[1]!=r[2],R) && continue
        full_rank_pairs(R,target)===nothing && continue
        for c in candidates
            ok=all(r->(r[1]*c[1]+r[2]*c[2]) in target,R)
            has=!isempty(predicate(R,c))
            @assert has==ok
            checks+=1
        end
    end
    checks
end
function finite_reverse()
    idrows=[Q[0,1],Q[1,0],Q[1,1]]
    halfints=Q[-2,-1,-1//2,1//2,1,2]
    pairs=collect(Iterators.product(halfints,halfints))
    q=0
    for src in (:R03,:R06)
        q+=reverse_two(idrows,TRI,pairs,(r,c)->two_idem_trip(r,c,src))
    end
    for (n,rows,target) in ((21,grid(SGN,SGN),TRI),(22,grid(SGN,SGN),BIN),
                            (23,grid(TRI,TRI),SGN),(24,grid(SGN,SGN),SGN),
                            (25,grid(BIN,BIN),SGN))
        q+=reverse_two(rows,target,pairs,(r,c)->sarduvan(r,c,n))
    end
    D=unique([s*u*(1-ω) for s in (1,-1) for u in U3])
    hset=Set{Tuple{Eis,Eis}}()
    for (A,B) in ((U3,U3),(U3,-U3),(-U3,U3),(U3,D),(D,U3))
        union!(hset,Iterators.product(A,B))
    end
    for v in U3,w in U3,h in U3,j in QP4
        v==w && continue
        b=(h-j)/(v-w);a=h-v*b
        !iszero(a)&&!iszero(b)&&push!(hset,(a,b))
    end
    nh=reverse_two(directions,QP4,hset,(R,c)->hgp(R,c))
    println("Reverse comparison of two-matrix printed predicates: $q rational, $nh Eisenstein labelled support/point tests; no mismatch on distinct/nonproportional sector.")
end
function independent_three()
    # Each 3x3 binary determinant is at most 2 in absolute value. The same
    # holds after replacing one column by a 0/1 target vector (Cramer).
    vals=Q[-2,-1,-1//2,1//2,1,2]
    allrows=[Q[x,y,z] for x in 0:1 for y in 0:1 for z in 0:1 if x+y+z>0]
    n=0;missed=0
    for (_,R) in supports(allrows)
        all(j->any(row->!iszero(row[j]),R),1:3)||continue
        all(ij->any(row->row[ij[1]]!=row[ij[2]],R),[(1,2),(1,3),(2,3)])||continue
        _,piv,_=assigned_basis(R);length(piv)==3||continue
        for coef in Iterators.product(vals,vals,vals)
            all(row->sum(row[j]*coef[j] for j in 1:3) in BIN,R)||continue
            n+=1
            count=0
            for k in 1:15
                E,N=deng_triple(k,coef...,R)
                all(iszero,E) && !any(iszero,N) && (count+=1)
            end
            iszero(count)&&(missed+=1)
        end
    end
    @assert (n,missed)==(62,19)
    println("Independent bounded Cramer-grid cross-check of R11 T2.4: 62 true full-rank incidences, 19 not covered.")
    R=[Q[0,1,0],Q[1,0,0],Q[1,1,1]];coef=(1//1,1//1,-2//1)
    @assert all(row->sum(row[j]*coef[j] for j in 1:3) in BIN,R)
    for k in 1:15
        e,n=deng_triple(k,coef...,R)
        @assert !all(iszero,e) || any(iszero,n)
    end
    # Diagnostic search for false sufficiency. This is a bounded test, separate
    # from the exhaustive forward pass; a reported example is exact.
    tested=sort!(unique!([i//j for i in -3:3 for j in 1:3 if i!=0]))
    witnesses=Dict{Int,Tuple}()
    for coef in Iterators.product(tested,tested,tested), k in 1:15
        haskey(witnesses,k) && continue
        E,N=deng_triple(k,coef...,Vector{Q}[])
        (any(!iszero,E) || any(iszero,N)) && continue
        admissible=filter(allrows) do r
            eqs,nzs=deng_triple(k,coef...,[r])
            all(iszero,eqs)&&all(!iszero,nzs)
        end
        all(j->any(r->!iszero(r[j]),admissible),1:3)||continue
        all(ij->any(r->r[ij[1]]!=r[ij[2]],admissible),[(1,2),(1,3),(2,3)])||continue
        i=findfirst(r->!(sum(r[j]*coef[j] for j in 1:3) in BIN),admissible)
        isnothing(i) || (witnesses[k]=(coef,admissible,admissible[i]))
    end
    println("R11 T2.4 reverse diagnostic, rational coefficients i/j, 0<|i|≤3, 1≤j≤3: ",
            isempty(witnesses) ? "no spurious sufficiency witness" : sort!(collect(witnesses);by=first))
end
