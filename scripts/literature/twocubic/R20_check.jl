# Reproduce from the directory containing this file with Julia 1.12:
# julia --startup-file=no R20_check.jl
# Integer arithmetic is exact for the bounded grids below. An independent
# graph characterization counts attainable labelled supports over C.
include(joinpath(@__DIR__, "R20_predicates.jl"))

const MASKS = 1:511
bit(i,j) = 1 << (3*(i-1) + j-1)
occupied(mask,i,j) = !iszero(mask & bit(i,j))
function essential(mask)
    return all(i -> any(j -> occupied(mask,i,j),1:3), 1:3) &&
           all(j -> any(i -> occupied(mask,i,j),1:3), 1:3)
end
const ESS = filter(essential, MASKS)
const PERMS = [(i,j,k) for i in 1:3 for j in 1:3 for k in 1:3 if length(Set((i,j,k))) == 3]
const EACH_SUBMASK = [filter(m -> (m & h) == m,ESS) for h in 0:511]
submasks(h) = EACH_SUBMASK[h+1]
id(mask) = uppercase(string(mask, base=16, pad=3))
# Both target values remain explicit. Taking their union over (h,l) covers
# unspecified quadratic roots. Order of h,l plays no role in the formulas.
function targetmask(A,B,a,b,h,l)
    return sum(bit(i,j) for i in 1:3 for j in 1:3 if a*A[i]+b*B[j] in (h,l); init=0)
end
function clause_masks(A,B,a,b,h,l; corrected=false, corrected_index=false)
    p,q=A[1]-A[3],A[2]-A[3]; s,t=B[1]-B[3],B[2]-B[3]
    z=a*A[3]+b*B[3]; k=2*a*b
    c1=a^2*(p+q)+a*(2*z-h-l)
    # The theorem on p.33 has a here; Eq. (7) on p.4 has b.
    c2=b^2*(s+t)+(corrected ? b : a)*(2*z-h-l)
    c3=-a^2*p*q; c4=-b^2*s*t; c5=(z-h)*(z-l)
    matched=Tuple{Int,Int,Int}[]
    for i in 1:2
        u,v=i==1 ? (p,q) : (q,p); dx=u-v; dy=s-t
        # The last scalar equation in (25) prints r_i. Reading r_1 throughout makes this factor w_i-r_1 = u.
        ui=corrected_index ? u : A[i]-(i==1 ? A[3] : B[3])
        for branch in 1:34
            scalar_clause(branch,c1,c2,c3,c4,c5,p,q,s,t,u,v,dx,dy,k,ui) || continue
            mask=0
            for urow in 1:3, vcol in 1:3
                x,y=A[urow]-A[3],B[vcol]-B[3]
                if row_clause(branch,p,q,s,t,u,v,dx,dy,x,y,urow!=3,vcol!=3)
                    mask |= bit(urow,vcol)
                end
            end
            essential(mask) && push!(matched,(branch,i,mask))
        end
    end
    return matched
end
function forest_of_paths(mask)
    essential(mask) || return false
    neighbours=[Int[] for i in 1:6]
    for i in 1:3,j in 1:3
        if occupied(mask,i,j)
            push!(neighbours[i],j+3);push!(neighbours[j+3],i)
        end
    end
    any(v->length(v)>2,neighbours) && return false
    todo=findall(v->length(v)==1,neighbours); seen=Set(todo)
    while !isempty(todo)
        for j in neighbours[pop!(todo)]
            if !(j in seen)
                push!(seen,j);push!(todo,j)
            end
        end
    end
    return length(seen)==6
end
function permute_instance(A,B,mask,P,Q)
    newmask=sum(bit(i,j) for i in 1:3 for j in 1:3 if occupied(mask,P[i],Q[j]);init=0)
    return Tuple(A[i] for i in P), Tuple(B[j] for j in Q), newmask
end
function count_relabellings(A,B,a,b,h,l,mask; corrected)
    nrel=0; example=nothing
    for P in PERMS,Q in PERMS
        Ar,Br,m=permute_instance(A,B,mask,P,Q)
        hits=[(k,i) for (k,i,v) in clause_masks(Ar,Br,a,b,h,l;corrected) if v & m == m]
        if !isempty(hits)
            nrel+=1;isnothing(example) && (example=(P,Q,hits))
        end
    end
    return nrel,example
end

function grid(a,b,corrected; print_examples=true)
    # Two nonzero differences per input, zero basepoints. Exhaust all cells,
    # labelled full-projection supports, and unordered distinct targets
    # formed by two grid values. Insist both values occur on the tested
    # support so the pair is unique even when the target roots are free.
    pairs=[(p,q,0) for p in (-3,-2,-1,1,2,3) for q in (-3,-2,-1,1,2,3) if p!=q]
    gaps_by_mask=Dict{Int,Int}(); realized=Set{Int}(); hits=zeros(Int,34); fp=zeros(Int,34)
    catalog=Dict((k,i)=>Set{Int}() for k in 1:34 for i in 1:2)
    false_catalog=Dict((k,i)=>Set{Int}() for k in 1:34 for i in 1:2)
    count_target=count_matched=0; neq=0; witnesses = Dict{Int,Any}(); extras=Dict{Int,Any}()
    for A in pairs, B in pairs
        vals=[a*A[i]+b*B[j] for i in 1:3 for j in 1:3]
        roots=sort!(unique(vals))
        for (i,h) in enumerate(roots),l in roots[i+1:end]
            H=targetmask(A,B,a,b,h,l); clauses=clause_masks(A,B,a,b,h,l;corrected)
            count_target+=1
            for (k,idx,m) in clauses
                for sub in submasks(m)
                    if sub & H != sub
                        push!(false_catalog[(k,idx)],sub)
                        fp[k]+=1;haskey(extras,k) || (extras[k]=(A,B,h,l,id(sub)))
                    end
                end
            end
            for sub in submasks(H)
                out=Set(vals[k] for k in 1:9 if !(sub & (1 << (k-1)) == 0))
                length(out)==2 || continue
                push!(realized,sub);neq+=1
                branches=Set(k for (k,idx,m) in clauses if sub & m == sub)
                for (k,idx,m) in clauses
                    sub & m == sub && push!(catalog[(k,idx)],sub)
                end
                if isempty(branches)
                    gaps_by_mask[sub]=get(gaps_by_mask,sub,0)+1
                    if !haskey(witnesses,sub)
                        witnesses[sub]=(A,B,h,l)
                    end
                else
                    count_matched+=1
                    for k in branches;hits[k]+=1;end
                end
            end
        end
    end
    println("grid a,b=",(a,b)," corrected_c2=",corrected," target-pair instances=",count_target,
            " distinct-root support instances=",neq," matched=",count_matched," unmatched=",neq-count_matched,
            " masks realized=",length(realized)," unmatched mask types=",length(gaps_by_mask))
    println("per-clause in-target hits (overlap allowed): ",join(hits,","))
    println("per-clause out-of-target hits (counts oriented index choices): ",join(fp,","))
    if print_examples
        println("sufficiency counterexamples per branch: ",sort(collect(extras)))
        for k in 3:5
            cand=sort([x for x in keys(witnesses) if count_ones(x)==k]);isempty(cand) && continue
            no_relabelling=0
            for sub in cand
                A,B,h,l=witnesses[sub]; nrel,example=count_relabellings(A,B,a,b,h,l,sub;corrected)
                nrel==0 && (no_relabelling+=1)
                if sub==first(cand) || nrel==0 && no_relabelling==1
                    println("unmatched witness ",id(sub)," rows=",k," A=",A," B=",B," h,l=",(h,l)," relabelled=",nrel," alternate=",example)
                end
            end
            println("witness sample with no matched relabelling, by rows=",k,": ",no_relabelling,"/",length(cand))
        end
    end
    if get(ENV,"R20_OUTDIR","") != ""
        path=joinpath(ENV["R20_OUTDIR"],"R20_grid_$(a)_$(b)_$(corrected).tsv")
        open(path,"w") do io
            println(io,"item\tindex\taccepted_valid_masks\taccepted_invalid_masks")
            for k in 1:34, idx in 1:2
                vals=join(sort!(id.(collect(catalog[(k,idx)]))),",")
                excluded=join(sort!(id.(collect(false_catalog[(k,idx)]))),",")
                println(io,k,"\t",idx,"\t",vals,"\t",excluded)
            end
        end
    end
    return hits, fp
end

if abspath(PROGRAM_FILE)==@__FILE__
    forests=filter(forest_of_paths,ESS)
    println("essential supports=",length(ESS)," admissible path forests (varying inputs and target)=",length(forests))
    println("by number of occupied cells: ",[(n,count(m->count_ones(m)==n,forests)) for n in 3:5])
    orbits=Set(minimum(permute_instance((0,1,2),(0,1,2),m,P,Q)[3] for P in PERMS,Q in PERMS) for m in forests)
    println("S3 x S3 orbit representatives: ",join(sort(id.(collect(orbits))),","))
    grid(1,1,false)
    grid(1,2,false)
    grid(1,2,true)
end
