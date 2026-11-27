# Independent verification over Q(omega), including every target assignment.
# julia --startup-file=no scripts/quadripotent_verify.jl
module QuadripotentCheck
include("quadripotent_catalogue.jl")
include(joinpath(@__DIR__,"..","src","CommutingMatrixSpectra.jl"))
const Q = QuadripotentCatalogue
const CMS = CommutingMatrixSpectra
const BC = CMS.BasisCounts
const E = CMS.Eis
const alphabet = [E(0),E(1),CMS.ω,CMS.ω^2]
exactrow(code)=[alphabet[Int(c-'0')+1] for c in code]

function exact_rhs_masks(m,augcodes)
    patterns=Q.row_codes(m)
    input=exactrow.(patterns)
    axes=BC.unit_rows(E,1:m,m)
    masks=[Set{UInt128}([0]);[Set{UInt128}() for _ in 1:m]]
    loc=Dict(code=>UInt128(1)<<(i-1) for (i,code) in pairs(augcodes))
    for k in 1:m
        pivs=CMS.TripotentLC.combinations_(collect(1:m),k)
        for basis in CMS.TripotentLC.combinations_(collect(eachindex(input)),k)
            data=BC.row_forms(BC.basis_matrix(input,basis),vcat(axes,input),pivs)
            isnothing(data) && continue
            ax=[w for w in data.forms[1:m] if !isnothing(w)]
            test=[(patterns[j],w) for (j,w) in pairs(data.forms[m+1:end]) if !isnothing(w)]
            targets=[data.den*t for t in alphabet]
            for b in Iterators.product(ntuple(_->alphabet,k)...)
                any(w->iszero(BC.bilinear(w,b)),ax) && continue
                mask=UInt128(0)
                for (row,w) in test
                    t=findfirst(==(BC.bilinear(w,b)),targets)
                    isnothing(t) || (mask |= loc[row*string(t-1)])
                end
                push!(masks[k+1],mask)
            end
        end
    end
    masks
end

function normalize_digits(row)
    j=findfirst(!iszero,row)
    isnothing(j) && return join(row)
    shift=row[j]-1
    join((a==0 ? 0 : 1+mod(a-1-shift,3)) for a in row)
end

function generators(codes)
    d=length(first(codes))
    idx=Dict(code=>j for (j,code) in pairs(codes))
    rows=[[Int(c-'0') for c in code] for code in codes]
    permutations=Vector{Vector{Int}}()
    for i in 1:d-1
        moved=map(rows) do row
            v=copy(row)
            v[i],v[i+1]=v[i+1],v[i]
            idx[normalize_digits(v)]
        end
        push!(permutations,moved)
        twisted=map(rows) do row
            v=copy(row)
            iszero(v[i]) || (v[i]=1+mod(v[i],3))
            idx[normalize_digits(v)]
        end
        push!(permutations,twisted)
    end
    permutations
end

function masked_row_span(record,rows,d)
    A,piv=Q.rref(Q.basis_matrix(record.basis,rows,d))
    mask=UInt128(0)
    for (i,row) in pairs(rows)
        member=all(h->mod(row[h]-sum((row[piv[k]]*A[k,h] for k in eachindex(piv));init=0),Q.P)==0,1:d)
        member && (mask |= UInt128(1)<<(i-1))
    end
    mask
end

function action(mask,p)
    res=UInt128(0)
    while mask!=0
        j=trailing_zeros(mask)+1
        res |= UInt128(1)<<(p[j]-1)
        mask &= mask-1
    end
    res
end

function expanded_layer(records,rows,actions,d)
    seen=Set{UInt128}()
    for record in records
        rep=masked_row_span(record,rows,d)
        rep in seen && error("duplicate orbit")
        push!(seen,rep)
        queue=[rep]
        h=1
        while h<=length(queue)
            cur=queue[h]
            h+=1
            for p in actions
                other=action(cur,p)
                if !(other in seen)
                    push!(seen,other)
                    push!(queue,other)
                end
            end
        end
        length(queue)==record.orbit || error("stabilizer check failed")
    end
    seen
end

function support_census(m,augcodes,layers)
    patterns=Q.row_codes(m)
    loc=Dict(code=>UInt128(1)<<(j-1) for (j,code) in pairs(patterns))
    inputbits=[get(loc,code[1:end-1],UInt128(0)) for code in augcodes]
    masks=Set{UInt128}()
    for layer in layers, augmask in layer
        mask=UInt128(0)
        while augmask!=0
            mask |= inputbits[trailing_zeros(augmask)+1]
            augmask &= augmask-1
        end
        push!(masks,mask)
    end
    cl=Dict{UInt128,UInt128}()
    for mask in masks
        sub=mask
        while sub!=0
            cl[sub]=get(cl,sub,mask)&mask
            sub=(sub-1)&mask
        end
    end
    f=length(cl)
    h=length(Set(values(cl)))
    f,h,length(masks)
end

function verify(m)
    codes,layers=Q.catalogue(m;progress=false)
    rows=Q.decode.(codes)
    expected=exact_rhs_masks(m,codes)
    actions=generators(codes)
    for (k,records) in pairs(layers)
        expanded=expanded_layer(records,rows,actions,m+1)
        expanded==expected[k] || error("exact labelled masks disagree for m=$m, rank=$(k-1)")
    end
    f,h,nmask=support_census(m,codes,expected)
    (f,h)==(m==2 ? (15,15) : (14779,3367)) || error("support census mismatch")
    println("m=$m, exact distinct labelled affine flats by rank=",length.(expected),
            ", coefficient masks=$nmask, nonempty feasible supports=$f, nonempty closures=$h")
end
if abspath(PROGRAM_FILE)==@__FILE__
    verify(2)
    verify(3)
end
end
