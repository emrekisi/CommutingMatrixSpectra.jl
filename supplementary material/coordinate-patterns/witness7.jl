using LinearAlgebra
const Z=NTuple{7,Int}
const digits7=vec(collect(Iterators.product(ntuple(i->-1:1,7)...)))
dot7(y,z)=sum(i->y[i]*z[i],1:7)
function basis7(y)
    A=zeros(Int,7,7)
    rows=Vector{Z}()
    rhs=Dict{Int,Z}()
    for u in digits7
        t=dot7(y,u)
        if t>0
            get!(rhs,t,u)
        elseif t==0 && length(rows)<6
            v=collect(u)
            for i=1:7
                v[i]==0 && continue
                if A[i,i]==0
                    A[i,:]=v;push!(rows,u);break
                end
                z=v[i]; a=A[i,i]
                for j=i:7; v[j]=a*v[j]-z*A[i,j];end
                g=foldl(gcd,v)
                if g>1; v.÷=g;end
            end
        end
    end
    @assert length(rows)==6
    C=hcat(collect.(rows)...)
    j=findfirst(!iszero,y)
    E=inv(hcat(Int.(1:7 .== j),C).//1)[2:end,:]
    C,E,rhs
end
function repair!(B,b,x)
    for j=2:7
        x[j]==0 || continue
        i=findfirst(!iszero,inv(B.//1)[j,:])
        B[i,:].=0;B[:,j].=0;B[i,j]=1
        b[i]=1;x[j]=1
    end
end
function record(io,frac,B,b,x)
    @assert all(!iszero,x) && B*x==b && x[1]==frac
    @assert all(t->abs(t)<=1,B) && all(t->abs(t)<=1,b)
    # Exact nonzero determinant, via integer Bareiss.
    A=copy(B)
    for j=1:7
        k=findfirst(i->A[i,j]!=0,j:7)
        @assert k!==nothing
        k+=j-1
        if j!=k; A[j,:],A[k,:]=A[k,:],A[j,:]; end
        if j<7
            a=j==1 ? 1 : A[j-1,j-1]
            for i=j+1:7,h=j+1:7;A[i,h]=div(A[i,h]*A[j,j]-A[i,j]*A[j,h],a);end
        end
    end
    @assert A[7,7]!=0
    v(t)=denominator(t)==1 ? string(numerator(t)) : string(numerator(t),"/",denominator(t))
    println(io,join((v(frac),join(v.(x),","),join((join(B[i,:],",") for i=1:7),";"),join(b,","),abs(A[7,7])),'\t'))
end
function witnesses()
    tab=Dict{Z,Vector{NTuple{4,Int}}}()
    for l in Iterators.drop(eachline("T7_sources.tsv"),1)
        s=split(l,'\t'); y=Tuple(parse.(Int,split(s[5],',')))
        push!(get!(Vector{NTuple{4,Int}},tab,y),Tuple(parse.(Int,s[1:4])))
    end
    seen=Set{Rational{Int}}(); rep=0; best=0//1;winning=nothing
    open("T7_witnesses.tsv","w") do io
        println(io,"coordinate\tcoefficients\tbasis_rows\tassigned_values\tabs_det")
        for y in sort!(collect(keys(tab)))
            C,E,rhs=basis7(y)
            for (p,q,a,d) in tab[y]
                @assert a//d==p//q
                u=collect(rhs[d]);b=collect(rhs[a])
                x=vcat(p//q,E*(b-u.*(p//q)))
                B=hcat(u,C)
                if any(iszero,x); repair!(B,b,x);rep+=1;end
                record(io,p//q,B,b,x)
                score=1+sum(abs,x)
                if score>best;best=score; winning=copy(x);end
                push!(seen,p//q)
            end
        end
    end
    @assert length(seen)==104729
    println("T7 isolated full 7-tuples for distinct positive first coordinates: ",length(seen)," reduced/re-embedded: ",rep)
    println("largest scale in this selection ",best," at ",winning)
end
if abspath(PROGRAM_FILE)==(@__FILE__)
    @time witnesses()
end
