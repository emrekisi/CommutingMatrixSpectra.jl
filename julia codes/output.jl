# GitHub Markdown output. Public groups are ordered by their first system.
mt(x::Integer)=string(x)
mt(x::Rational)=denominator(x)==1 ? string(numerator(x)) : string(numerator(x),"/",denominator(x))
function mt(x::Eis)
    a,b=x.a+x.b,2x.b  # x=a+b*omega
    iszero(b) && return mt(a)
    term = abs(b)==1 ? "\\omega" : mt(abs(b))*"\\omega"
    iszero(a) ? (b<0 ? "-" : "")*term : mt(a)*(b<0 ? "-" : "+")*term
end
tupletex(v) = "("*join(mt.(v),",")*")"
idtex(n,s) = string(n,"_{(",join(s,","),")}")
mathwrap(s) = "\$"*s*"\$"
function expr(offset, terms)
    out=iszero(offset) ? "" : mt(offset)
    for (z,symbol) in terms
        iszero(z) && continue
        if z==one(z)
            out *= (isempty(out) ? "" : "+")*symbol
        elseif z== -one(z)
            out *= "-"*symbol
        else
            out *= (isempty(out) ? "" : "+")*"("*mt(z)*")"*symbol
        end
    end
    isempty(out) ? "0" : out
end
function print_families(io, f)
    m = size(f.R,2)
    free=setdiff(1:m,f.pivots)
    if isempty(free)
        println(io,join([mathwrap(tupletex(v)) for v in sort(f.rhs,by=Tuple)],", "),".")
        return
    end
    println(io,"The representative consists of the following affine families.\n")
    for b in sort(f.rhs,by=Tuple)
        v=Vector{String}(undef,m)
        for (s,j) in enumerate(free)
            v[j]="t_{$s}"
        end
        for (i,j) in enumerate(f.pivots)
            v[j]=expr(b[i],[(-f.R[i,h],v[h]) for h in free])
        end
        restricted=[v[j]*"\\ne0" for j in f.pivots if any(!iszero,f.R[findfirst(==(j),f.pivots),free])]
        cond="t_1,\\ldots,t_{$(length(free))}\\in\\mathbb C^\\times"
        length(free)==1 && (cond="t_1\\in\\mathbb C^\\times")
        isempty(restricted) || (cond *= ",\\quad "*join(restricted,",\\ "))
        println(io,"- ",mathwrap("("*join(v,", ")*"),\\qquad "*cond),".")
    end
end
function intervals(ids)
    isempty(ids) && return "empty"
    out=String[]; a=b=first(ids)
    for v in Iterators.drop(ids,1)
        if v==b+1
            b=v
        else
            push!(out,a==b ? string(a) : string(a,"–",b)); a=b=v
        end
    end
    push!(out,a==b ? string(a) : string(a,"–",b))
    join(out,", ")
end
function symbolic_cubic(io)
    print(io,raw"""
## All choices of cubic roots

Write the three allowed input roots as $x_1,x_2,x_3$ and $y_1,y_2,y_3$, with distinct roots within each input. The target $\Gamma$ contains three prescribed roots. Number the nine raw cells $(x_i,y_j)$ in row-major order. Take precisely the occupied cells. Within each cell its multiplicity is arbitrary. Cross-input equalities and zero roots are allowed. The table below addresses every nonempty raw support, also when a numerical specialization merges equivalent equations. Exclude a support with a zero input column. A realized zero row requires $0\in\Gamma$.

For any rank-two support choose two independent cells $p=(a,b),q=(d,e)$ from its index list, write $\Delta=ae-bd$, and for every $(g,h)\in\Gamma^2$ form
$$
v_{pq}(g,h)=((eg-bh)/\Delta,(ah-dg)/\Delta).
$$
Keep a pair exactly when both entries are nonzero and each other occupied cell takes a value in $\Gamma$ on it. For rank one choose a nonzero cell $p$ and write every cell as $t_i p$. The free lines are $pc=g$ with $g\in\Gamma$ and $t_i g\in\Gamma$ for every cell. Delete the coordinate axes. A support of rank zero cannot realize two nonzero inputs. This is the complete coefficient set for each row of the index, including singular specializations. To require exact input or target spectra, inspect the realized cell projections or target values. Numerical group memberships and the empty-system list depend on the roots. The fixed spectra below give one fully evaluated catalogue.

<details>
<summary>Conditional solutions for all 511 labelled cubic supports</summary>

| System and occupied cells | Coefficient set |
|---|---|
""")
    for k in 1:9
        each_subset(9,k) do s
            print(io,"| ",mathwrap(idtex(system_number(9,s),s))," | ")
            if k==1
                println(io,"The line test for cell ",s[1]," (with the zero-row rule). |")
            else
                println(io,"Use the first independent pair in ",join(s,",")," and test the other listed cells. If none exists, use the rank-one or zero-row test above. |")
            end
            true
        end
    end
    println(io,"\n</details>\n")
end

function writecatalogue(io, y; name="example", pilot=false)
    y.complete || pilot || throw(ArgumentError("a partial run cannot be published as a catalogue"))
    titles=Dict("2_cubic"=>"Cubicity for two commuting cubic matrices",
                "2_quadripotent"=>"Quadripotency for two commuting quadripotents",
                "3_tripotent"=>"Tripotency for three commuting tripotents",
                "4_involutive"=>"Tripotency for four commuting involutions")
    println(io,"# ",get(titles,name,name),"\n")
    n,m=length(y.rows),length(y.alph)
    good=filter(g -> !g.zmc,y.groups)
    feasible=sort!([v.num for g in y.groups for v in g.members])
    depth=pilot && !y.complete ? last(y.counts).k : n
    total=sum(binomial(big(n),k) for k in 1:depth;init=big(0))
    depth<n && println(io,"Partial timing run through level ",depth,". Counts and index sets below apply only to this prefix.\n")
    examined=sum(s.evaluated for s in y.counts;init=0)
    direct=sum(s.evaluated for s in y.counts if s.k<=m;init=0)
    println(io,"## Statistics\n")
    if name=="2_cubic"
        println(io,"The evaluated catalogue uses input roots {1,2,4}, {7,11,16} and target {8,13,20}. The final index gives the solution rule for all 511 labelled supports for arbitrary prescribed cubic roots.\n")
    end
    println(io,"| Quantity | Count |\n|---|---:|")
    for (label,val) in (("One-row equations",n),("Systems",total),("Direct RREF",direct),
        ("Intersections",examined-direct),("Systems with admissible solutions",length(feasible)),
        ("Systems listed in the groups",sum(length(g.members) for g in good;init=0)),("Groups",length(good)))
        println(io,"| ",label," | ",val," |")
    end
    println(io,"\n## One-row equations\n")
    println(io,"The target is ",mathwrap("\\Gamma=\\{"*join(mt.(y.target),",")*"\\}"),". Each row acts on the coefficient vector in the displayed coordinate order. Every coefficient must be nonzero.\n\n| ID | Row | \n|---:|---|")
    for (i,r) in enumerate(y.rows)
        println(io,"| ",i," | ",mathwrap(tupletex(r))," |")
    end
    # ZMC is the union of the power sets of individual column-zero row lists.
    zmc=Set{BigInt}()
    for j in 1:m
        zeroids=findall(r -> iszero(r[j]),y.rows)
        for k in 1:min(length(zeroids),depth)
            each_subset(length(zeroids),k) do pos
                push!(zmc,system_number(n,zeroids[pos])); true
            end
        end
    end
    println(io,"\n## ZMC\n\n",length(zmc)," zero-column systems. Ranges include both endpoints.\n\n",intervals(sort!(collect(zmc))),".")
    println(io,"\n## NS\n\n",total-length(feasible)," systems have no admissible solution. Ranges include both endpoints.\n")
    lo=big(1); wrote=false
    for x in feasible
        if lo<x
            wrote && print(io,", ")
            print(io,x==lo+1 ? string(lo) : string(lo,"–",x-1))
            wrote=true
        end
        lo=x+1
    end
    if lo<=total
        wrote && print(io,", ")
        print(io,lo==total ? string(lo) : string(lo,"–",total))
        wrote=true
    end
    println(io,wrote ? "." : "Empty.")
    println(io,"\n## Groups\n\nFor each member, ",mathwrap("\\tau(c)_j=u_j c_{\\pi(j)}"),". An entry gives the permutation and the component multipliers in that order.\n")
    for (num,g) in enumerate(good)
        r=first(g.members)
        println(io,"### ",num,". Group\n\n",mathwrap(idtex(r.num,r.ids)),". ")
        print_families(io,g.full)
        println(io)
        for v in Iterators.drop(g.members,1)
            a=y.acts[v.action]
            println(io,"- ",mathwrap(idtex(v.num,v.ids)*"\\quad \\pi="*tupletex(a.perm)*",\\ u="*tupletex(a.units)),".")
        end
        println(io)
    end
    name=="2_cubic" && symbolic_cubic(io)
end

