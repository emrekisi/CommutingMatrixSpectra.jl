include(joinpath(@__DIR__, "quad.jl"))
ep(r,y)=foldl(plus,(mul(r[i],y[i]) for i=1:5);init=O)
function maximize(ys)
    rows=dirs(Val(5))
    all_s=vec(collect(Iterators.product(ntuple(_->D,5)...)))
    @assert length(rows)==341 && length(all_s)==1024
    nn=cases=reg=valid=smax=0
    hits=Set{NTuple{5,V}}()
    factors=Set{V}()
    best=0//1
    for y in ys
        # Normalize each nonzero column and the right hand side by its
        # first nonzero entry. Independent phases are absorbed by s.
        w=[sq(ep(r,y)) for r in rows]
        minw=minimum(filter(!=(0),w))
        maxw=maximum(w)
        maxw<275minw && continue
        nn+=1
        h=findall(==(0),w)
        for j=1:length(rows)
            (0<w[j] && 275*w[j]<=maxw) || continue
            p=findall(>=(275*w[j]),w)
            # Choose four distinct perpendicular directions.
            for f in eachindex(h), g=1:f-1,k=1:g-1,l=1:k-1
                idx=(j,h[f],h[g],h[k],h[l])
                B=[rows[idx[c]][r] for r=1:5,c=1:5]
                cases+=length(p)
                z=detE(B)
                z==O && continue
                reg+=length(p)
                M=adj(B)
                for q in p
                    b=rows[q]
                    a=matmul(M,b,Val(5))
                    any(==(O),a) && continue
                    @assert matmul(B,a,Val(5))==map(bj->mul(z,bj),b)
                    @assert sq(a[1])*w[j]==sq(z)*w[q]
                    valid+=1
                    for s in all_s
                        t=plus(z,minus(ep(s,a)))
                        if sq(t)*denominator(best)>numerator(best)*sq(z)
                            best=sq(t)//sq(z)
                        end
                        if sq(t)==7059*sq(z)
                            push!(hits,Tuple(sort([ratio(mul(s[i],a[i]),z) for i=1:5])))
                            push!(factors,ratio(t,z))
                            smax+=1
                        end
                    end
                end
            end
        end
    end
    @show nn cases reg valid smax best hits factors
    @assert (nn,cases,reg,valid,smax,best)==(1546,40775,40357,40357,6,7059)
    @assert length(hits)==2 && factors==Set([(47,-50,1),(97,50,1)])
end
function verify()
    # 1 + 5sqrt(275) < sqrt(7059), so any candidate for equality
    # or improvement has a distinguished |u_j|^2 > 275.
    @assert (7059-1-25*275)^2>100*275 && 7059-1>25*275
    # Removing zero coordinates from a deficient normal reduces its
    # possible quotient to a coordinate with <=4 inputs, norm <=84.
    ys,coords=direct(Val(4))
    @assert maximum(sqrat,coords)==84
    maximize(ys)
end
if abspath(PROGRAM_FILE)==(@__FILE__)
    @time verify()
end
