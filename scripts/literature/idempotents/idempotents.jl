# Run with julia --project=. path/to/idempotents.jl OUTPUT_DIRECTORY
# Two- or three-variable affine fibers over C are represented exactly over Q.
using CommutingMatrixSpectra
const BC = CommutingMatrixSpectra.BasisCounts
const Q = Rational{Int}
const Vec = Vector{Q}
const Equation = Pair{Vec,Q}
eq(row,rhs) = Q.(collect(row)) => Q(rhs)
unit(d,i) = [Q(j==i) for j in 1:d]
fixed(v...) = [unit(length(v),j) => Q(v[j]) for j in eachindex(v)]
sumrow(d, axes...) = sum(unit(d,i) for i in axes)
digits_row(t) = join((x<0 ? "-" : string(Int(x)) for x in t))
isbool(x) = x==0 || x==1
perms3() = ((1,2,3),(1,3,2),(2,1,3),(2,3,1),(3,1,2),(3,2,1))
struct Branch
    id::String
    rows_ok::Function       # pointwise restrictions on the joint spectrum
    support_ok::Function    # existential restrictions such as inequality of matrices
    eqs::Vector{Equation}
    target_assumed::Bool   # R05 xii: Eq (2.5) is precisely e-e^2 when sum c=1
end
function branch(id, f, eqs; support_ok=S->true, target_assumed=false)
    Branch(id,f,support_ok,eqs,target_assumed)
end

# RREF is used for intersections and implication between two independently
# specified affine equation systems. The coefficient-torus test is exact over
# an infinite field: finitely many proper coordinate hyperplanes cannot cover
# a nonempty affine space.
function reduced(eqs, d)
    isempty(eqs) && return zeros(Q,0,d+1)
    a = reduce(vcat, (permutedims(vcat(row, rhs)) for (row,rhs) in eqs))
    i=1
    for j in 1:d
        i>size(a,1) && break
        p=findfirst(k->a[k,j]!=0, i:size(a,1))
        isnothing(p) && continue
        k=i+p-1
        if k!=i
            a[[i,k],:]=a[[k,i],:]
        end
        a[i,:]./=a[i,j]
        for z in axes(a,1)
            if z!=i && a[z,j]!=0
                a[z,:].-=a[z,j]*a[i,:]
            end
        end
        i+=1
    end
    any(z->a[z,end]!=0,i:size(a,1)) && return nothing
    a[1:i-1,:]
end

function forced(a,row)
    v=copy(row); val=zero(Q)
    for i in axes(a,1)
        j=findfirst(!iszero,a[i,1:end-1])
        w=v[j]
        v .-= w*a[i,1:end-1]
        val += w*a[i,end]
    end
    all(iszero,v) ? val : nothing
end
ontorus(a,d) = !isnothing(a) && all(j->forced(a,unit(d,j)) !== zero(Q),1:d)
function contained(family,eqs)
    all(e->forced(family,e.first) == e.second,eqs)
end
function textfiber(f)
    join((join(string.(f[i,:]),",") for i in axes(f,1)),";")
end

function patterns(id)
    if id in ("R01","R02+","R02-")
        return [Q[x,y] for x in 0:1 for y in 0:1 if x+y>0]
    elseif id=="R02"
        return [Q[x,y] for x in 0:1 for y in -1:1 if !iszero(x)||!iszero(y)]
    end
    return [Q[x,y,z] for x in 0:1 for y in 0:1 for z in 0:1
            if x+y+z>0 && (id!="R05" || y*z==0)]
end
function possible(id,S)
    all(j->any(r->r[j]!=0,S),eachindex(first(S))) || return false
    if id in ("R01","R02+","R02-")
        return any(r->r[1]!=r[2],S)
    elseif id=="R02"
        return all(t->any(r->r[2]==t,S),(-1,1))
    end
    true
end

# Greedily select an independent set, then use the manuscript package's
# determinant-based row forms to extend all binary assignments to that basis.
function fibers(S)
    d=length(first(S)); basis=Vec[]
    for row in S
        trial=vcat(basis,[row]);k=length(trial)
        k>d && continue
        B=reduce(vcat,permutedims.(trial))
        piv=CommutingMatrixSpectra.TripotentLC.combinations_(collect(1:d),k)
        if !isnothing(BC.row_forms(B,[row],piv))
            push!(basis,row)
        end
    end
    k=length(basis);B=reduce(vcat,permutedims.(basis))
    piv=CommutingMatrixSpectra.TripotentLC.combinations_(collect(1:d),k)
    forms=BC.row_forms(B,S,piv)
    result=[]
    for b in Iterators.product(ntuple(_->(0,1),k)...)
        values=[sum(w[j]*b[j] for j in 1:k)/forms.den for w in forms.forms]
        all(isbool,values) || continue
        eqs=[eq(basis[j],b[j]) for j in 1:k]
        f=reduced(eqs,d); ontorus(f,d) || continue
        @assert all(forced(f,r)==v for (r,v) in zip(S,values))
        push!(result,(eqs,f,values))
    end
    result
end

function clauses(id)
    T=Branch[];add(id,f,eqs;kw...)=push!(T,branch(id,f,eqs;kw...))
    if id in ("R01","R02+","R02-")
        # R02- uses B2=-B as the second spectral coordinate and the
        # effective coefficient -c2. The evidence table explains the sign.
        for (j,f,vals) in [(1,r->r[1]*r[2]==0,(1,1)),
                (2,r->r[1]*r[2]==r[2],(1,-1)),(3,r->r[1]*r[2]==r[1],(-1,1))]
            add("a$j",f,fixed(vals...))
        end
    elseif id=="R02"
        for (j,f,v) in [(1,r->r[2]==1 ? r[1]==0 : r[2]==-1 ? r[1]==1 : true,(1,1)),
                         (2,r->r[1]==(r[2]==-1),(2,1)),
                         (3,r->r[2]==1 ? r[1]==1 : r[2]==-1 ? r[1]==0 : true,(1,-1)),
                         (4,r->r[1]==(r[2]==1),(2,-1)),
                         (5,r->r[1]==abs(r[2]),(1//2,1//2)),
                         (6,r->r[1]==abs(r[2]),(1//2,-1//2))]
            add("a$j",f,fixed(v...))
        end
    elseif id=="R05"
        f1=r->r[1]*(r[2]+r[3])==0
        f2=r->r[1]*r[2]==r[2] && r[1]*r[3]==0
        f3=r->r[1]*r[2]==0 && r[1]*r[3]==r[3]
        f4=r->r[1]*r[2]==r[2] && r[1]*r[3]==r[3]
        f5=r->r[1]*(r[2]+r[3])==r[1]
        f6=r->r[1]*r[2]==r[1]-r[3]
        f7=r->r[1]*r[3]==r[1]-r[2]
        f8=r->r[2]==r[1]
        f9=r->r[3]==r[1]
        f10=r->r[2]+r[3]==r[1]
        vals=[(1,1,1),(1,-1,1),(1,1,-1),(1,-1,-1),(-1,1,1)]
        for (j,f) in enumerate((f1,f2,f3,f4,f5))
            add("a$j",f,fixed(vals[j]...))
        end
        for (j,f,v) in [(6,f6,(-1,1,2)),(7,f7,(-1,2,1))]
            add("a$j.1",f,fixed(-1,1,1));add("a$j.2",f,fixed(v...))
        end
        for v in (0,1)
            add("a8.$(v+1)",f8,[eq([1,1,0],v),eq([0,0,1],1)])
            add("a9.$(v+1)",f9,[eq([1,0,1],v),eq([0,1,0],1)])
        end
        for (k,(u,v)) in enumerate(((0,0),(0,1),(1,0),(1,1)))
            add("a10.$k",f10,[eq([1,1,0],u),eq([1,0,1],v)])
        end
        for j in 1:5
            t=first(x for x in T if x.id=="a$j")
            add("T3.$j",t.rows_ok,t.eqs)
        end
        add("T3.6",f6,fixed(-1,1,2);support_ok=S->any(r->r[3]!=r[1],S))
        add("T3.7",f7,fixed(-1,2,1);support_ok=S->any(r->r[2]!=r[1],S))
        for (j,label) in [("8.1","a9.2"),("8.2","a8.2"),("8.3","a10.4"),
                          ("9.1","a9.1"),("9.2","a10.3"),("10.1","a8.1"),
                          ("10.2","a10.2"),("11","a10.1")]
            t=first(x for x in T if x.id==label)
            add("T3.$j",t.rows_ok,t.eqs)
        end
        add("T3.12",r->true,[eq([1,1,1],1)];target_assumed=true)
    else
        for (i,j,k) in perms3()
            perm=string(i,j,k);e1=unit(3,i);e2=unit(3,j);e3=unit(3,k)
            slot(u,v,w)=[e1=>Q(u),e2=>Q(v),e3=>Q(w)]
            sub(l,f,eqs)=add(l*"@"*perm,r->f(r[i],r[j],r[k]),eqs)
            sub("a",(x,y,z)->x+y*z==x*y+x*z,slot(-1,1,1))
            sub("b",(x,y,z)->x==x*z+y && y*z==0,slot(-1,2,1))
            for (h,c) in enumerate((-1//2,1//2))
                sub("c.$h",(x,y,z)->x+2*y*z==y+z,slot(c,1//2,1//2))
            end
            sub("d",(x,y,z)->x*y==y && x*z==z && y*z==0,slot(1,-1,-1))
            sub("e",(x,y,z)->x*z==y,slot(1,-2,1))
            sub("f",(x,y,z)->x+y*z==y+z,slot(2,-1,-1))
            sub("g",(x,y,z)->y==z && x*y==y,[e2+e3=>-1//1,e1=>1//1])
            sub("h",(x,y,z)->x==z,[e1+e3=>0//1,e2=>1//1])
            sub("i",(x,y,z)->x==z && x*y==y,[e1+e3=>1//1,e2=>-1//1])
            sub("j",(x,y,z)->y==z && x*y==0,[e2+e3=>1//1,e1=>1//1])
            for (h,(u,v)) in enumerate(((0,0),(0,1),(1,1)))
                sub("k.$h",(x,y,z)->x==y+z && y*z==0,[eq(e1+e2,u),eq(e1+e3,v)])
            end
        end
        add("l",r->sum(r)==1,fixed(1,1,1))
        for v in (0,1)
            add("m.$(v+1)",r->r[1]==r[2]==r[3],[eq([1,1,1],v)])
        end
    end
    T
end

# Independent completeness check. Instead of assigning an independent basis,
# attach an arbitrary Boolean word to all rows and solve the overdetermined
# system by row reduction. No symmetry or heuristic coefficient bound enters.
function direct_words(S)
    d=length(first(S)); words=Set{String}()
    for v in Iterators.product(ntuple(_->(0,1),length(S))...)
        f=reduced([eq(S[i],v[i]) for i in eachindex(S)],d)
        ontorus(f,d) && push!(words,join(v))
    end
    words
end

fmt(x)=denominator(x)==1 ? string(numerator(x)) : string(numerator(x),"/",denominator(x))
rowword(r)=join(map(x->x<0 ? "-" : string(Int(x)),r))
branchkey(id)=first(split(id,'@'))
function audit(id,ledger,counts,detail)
    rows=patterns(id); d=length(first(rows)); T=clauses(id)
    nS=0; feasible=0; nF=0; zero_missed=0
    stats=Dict(k=>(Set{String}(),Set{String}(),Set{String}()) for k in branchkey.(getfield.(T,:id)))
    for mask in 1:2^length(rows)-1
        S=[row for (j,row) in enumerate(rows) if (mask >> (j-1))&1==1]
        possible(id,S) || continue
        nS+=1; sw=join(rowword.(S),"/")
        F=fibers(S); isempty(F) || (feasible+=1)
        @assert Set(join(Int.(entry[3])) for entry in F)==direct_words(S)
        applicable=[b for b in T if all(b.rows_ok,S) && b.support_ok(S)]
        for b in applicable
            cf=reduced(b.eqs,d)
            if !b.target_assumed
                @assert ontorus(cf,d)
                @assert all(r->isbool(forced(cf,r)),S) (id,b.id,S)
            end
        end
        for (eqs,f,values) in F
            nF+=1; fv=sw*"="*join(Int.(values))
            whole=String[]; partial=String[]
            for b in applicable
                if contained(f,b.eqs)
                    push!(whole,b.id)
                    push!(stats[branchkey(b.id)][1],sw)
                    push!(stats[branchkey(b.id)][2],fv)
                elseif ontorus(reduced(vcat(eqs,b.eqs),d),d)
                    push!(partial,b.id)
                    push!(stats[branchkey(b.id)][1],sw)
                    push!(stats[branchkey(b.id)][3],fv)
                end
            end
            # An irreducible affine fiber over C is in a finite union of affine
            # subspaces iff one member contains it, also after deleting the axes.
            any(x->!startswith(x,"T3."),whole) || error("uncovered $id $fv")
            if id=="R05" && !any(x->startswith(x,"T3."),whole)
                zero_missed+=1
            end
            println(ledger,join([id,sw,join(Int.(values)),d-size(f,1),textfiber(f),join(whole,","),join(partial,",")],'\t'))
        end
    end
    for name in sort(collect(keys(stats)))
        st=stats[name]
        representative=first(b for b in T if branchkey(b.id)==name)
        maxmask=join(rowword.(filter(representative.rows_ok,rows)),"/")
        eqstr=join((join(fmt.(row),",")*"="*fmt(b) for (row,b) in representative.eqs),";")
        println(detail,join([id,name,maxmask,eqstr,length.(st)...],'\t'))
    end
    println(counts,join([id,nS,feasible,nF,zero_missed],'\t'))
    @assert zero_missed==0
end

function boundary_cases(io)
    # Genuinely finite field, inspected directly. Natural order: 01,10,11.
    # All torus coefficients in F2 are equal to 1.
    rows=patterns("R01")
    valid=String[]; omitted=String[]
    for m in 1:7
        S=[r for (i,r) in enumerate(rows) if (m>>(i-1))&1==1]
        possible("R01",S) || continue
        @assert all(t->mod(sum(Int.(t)),2) in (0,1),S)
        key=join(rowword.(S),"/"); push!(valid,key)
        if !any(b->all(b.rows_ok,S),clauses("R01"))
            push!(omitted,key)
        end
    end
    @assert length(valid)==4 && omitted==["01/10/11"]
    p1=[1,0,1]; p2=[0,1,1]; prod=p1.*p2; result=mod.(p1+p2,2)
    @assert result==[1,1,0] && mod.(result.*result,2)==result
    @assert !all(iszero,prod) && prod!=p1 && prod!=p2
    println(io,"R01 F2: admissible supports = ",join(valid,", "),"; uncovered = ",only(omitted))
    # Two equal-idempotent endpoints for each introductory sign of B.
    for eps in (1,-1), out in (0,1)
        c1=2;c2=eps*(out-c1)
        @assert c2!=0 && c1+eps*c2==out
        @assert !any(b->all(k->first(k)⋅[c1,eps*c2]==last(k),b.eqs),clauses("R01"))
        println(io,"R02 intro, A=[1], B=[",eps,"], c=(",c1,",",c2,"), C=[",out,"]")
    end
end
# Dot here is bilinear over exact rationals; no conjugation is needed.
(⋅)(x,y)=sum(x.*y)

function main()
    length(ARGS)==1 || error("usage: julia --project=. idempotents.jl OUTPUT_DIRECTORY")
    dest=abspath(only(ARGS));mkpath(dest)
    open(joinpath(dest,"coefficients.tsv"),"w") do ledger
        open(joinpath(dest,"counts.tsv"),"w") do counts
            open(joinpath(dest,"branch_results.tsv"),"w") do detail
                println(ledger,"source\tsupport\ttarget_word\taffine_dimension\trref_augmented\tcontaining_branches\tadditional_intersecting_branches")
                println(counts,"source\thypothesis_supports\tfeasible_supports\tsupport_target_fibers\tuncovered_thm3")
                println(detail,"source\tbranch\tallowed_rows\tequations\tsupports_meeting_branch\twhole_fibers\tpartially_intersected_fibers")
                for id in ("R01","R02","R02+","R02-","R05","R07")
                    audit(id,ledger,counts,detail)
                end
            end
        end
    end
    open(boundary_cases,joinpath(dest,"boundaries.txt"),"w")
end
main()
