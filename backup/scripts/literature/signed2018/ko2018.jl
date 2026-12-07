# Run with the CommutingMatrixSpectra project active. An optional argument selects the output directory.
using CommutingMatrixSpectra
import CommutingMatrixSpectra.BasisCounts as BC
using CommutingMatrixSpectra.TripotentLC: combinations_

const ROWS = [[1,1,1],[-1,1,1],[1,-1,1],[-1,-1,1],[1,0,1],[-1,0,1],[1,1,0],[-1,1,0],[1,0,0]]
const TARGET = [-1,0,1]
const Q = Rational{Int}
const E = [[1,0,0],[0,1,0],[0,0,1]]
const REPS = Dict(
 "1a"=>[1,2,3,4], "1b"=>[10,11,12,18,19,25], "1c"=>[46,47,53,74],
 "2a"=>[13,15,21,23,26,29,32,33], "2b"=>[14,20,27,31], "2c"=>[16,22,28,34],
 "2d"=>[48,49,50,51,95,96,97,98], "2e"=>[54,61,78,81], "2f"=>[55,62,77,80],
 "2g"=>[56,57,59,60,75,76,82,83], "2h"=>[64,71,85,92,100,107,110,117],
 "3a"=>[17,24,30,35], "3b"=>[37,38,40,41], "3c"=>[52,99], "3d"=>[58,63,79,84],
 "3e"=>[65,90,102,114], "3f"=>[66,68,87,89,101,105,111,115],
 "3g"=>[67,72,91,94,103,109,116,118], "3h"=>[69,86,104,112],
 "3i"=>[70,73,88,93,106,108,113,119], "3j"=>[120,121,123,126], "3k"=>[124,125,127,128])
const TABLE = vcat([combinations_(collect(1:9),k) for k in 1:3]...)
const FL = Tuple{Vararg{NTuple{4,Q}}}
const ANYFLAT = ()
const ELEM = Dict{Tuple{FL,NTuple{4,Q}},Union{FL,Nothing}}()
function pivotrow(row)
    findfirst(!iszero,row[1:3])
end
function reduceby(f,row)
    v=collect(row)
    for w in f
        a=v[pivotrow(w)]
        v .-= a .* collect(w)
    end
    Tuple(v)
end
# Canonical affine equations on the open torus. A nonempty affine flat over C
# has a point off all coordinate hyperplanes iff none contains it.
function addeq(f::FL, v, b)
    row=Tuple(Q.(vcat(collect(v),b)))
    get!(ELEM,(f,row)) do
        rem=reduceby(f,row)
        p=pivotrow(rem)
        isnothing(p) && return iszero(rem[4]) ? f : nothing
        new=Tuple(collect(rem)./rem[p])
        rr=NTuple{4,Q}[Tuple(collect(w).-w[p].*collect(new)) for w in f]
        push!(rr,new)
        nf=Tuple(sort!(rr;by=pivotrow))
        for w in nf
            count(!iszero,w[1:3])==1 && iszero(w[4]) && return nothing
        end
        nf
    end
end
function flat(A,b)
    f=ANYFLAT
    for (v,t) in zip(A,b)
        f=addeq(f,v,t)
        isnothing(f) && return nothing
    end
    f
end
contained(f,g)=length(f)>=length(g) && all(w->all(iszero,reduceby(f,w)),g)
function covered(f,unionlist)
    f in unionlist || any(g->length(g)<length(f) && contained(f,g),unionlist)
end
function val(s)
    a=split(s,"/"); length(a)==1 ? parse(Int,a[1])//1 : parse(Int,a[1])//parse(Int,a[2])
end
function readvals()
    values=Dict{String,Vector{Vector{Q}}}()
    for ln in readlines(joinpath(@__DIR__,"ko_values.tsv"))[2:end]
        name,cell=split(ln,'\t')
        values[name]=[val.(split(v,',')) for v in split(cell,';')]
    end
    values
end
signs()=collect(Iterators.product((-1,1),(-1,1),(-1,1)))
const IO3=[(i,j,k) for i in 1:3 for j in 1:3 for k in 1:3 if length(unique((i,j,k)))==3]
function roles(key)
    key=="1b" && return IO3
    (key in ("2a","2d","2e","2f","2g","2h") || first(key)=='3' && last(key)>='d') && return [(1,2,3),(1,3,2)]
    [(1,2,3)]
end
function coeffrows(key,x,y,z)
    key=="1a" && return [x+y+z]
    key in ("1b","2a","2e") && return [x+y,z]
    key=="2b" && return [x+z,y+2z]
    key=="2c" && return [x+(z .// 2),y+(z .// 2)]
    key in ("3a","3c") && return [x,y+z]
    key=="3b" && return [x+z,y+z]
    [x,y,z]
end
function signallowed(key,s)
    x,y,z=s
    key in ("1b","2e","3c") && return key=="3c" ? x==y==1 : x==z==1
    key=="2a" && return x==1
    key in ("2b","2c","3a","3b") && return z==1
    true
end
# The following are the zero sets of the source's matrix identities on signed
# joint rows. The undefined last |T| in 2(g') is read as |T_j| as in the proof.
function rowtest(key,x,y,z)
    key=="1a" && return x==y==z
    key in ("1b","2e") && return x==y
    key=="1c" && return x+y-z-x*y*z==0
    key=="2a" && return x==y && x*z==z^2
    key=="2b" && return x+2y==z
    key=="2c" && return x+y==2z
    key=="2d" && return -2x-5y+2z+(3z-x)*y^2+3x*y*z==0
    key=="2f" && return -x+y-z+(x+z)*y^2+x*y*z==0
    key=="2g" && return -x+y+3z+(y-2x)*z^2-2x*y*z==0
    key=="2h" && return -3y+2(x+z)*y^2-x*y*z==0
    key=="3a" && return y==z && x*y==y^2
    key=="3b" && return x+y==z
    key=="3c" && return y==z
    key=="3d" && return 3y-17z+(2x-3z)*y^2+(18x+9y)*z^2-12x*y*z==0
    key=="3e" && return -2x+5(y+z)+(2z-3x)*y^2+(2y-3x)*z^2-6x*y*z==0
    key=="3f" && return 2x+4y-20z+(2x-3z)*y^2+(18x-9y)*z^2-12x*y*z==0
    key=="3g" && return y-4z+(x-2z)*y^2+(4x+4y)*z^2-4x*y*z==0
    # Both displayed square factors in the 2018 item 3(h'') carry i.
    key=="3h" && return -8x+4y-5z+(12x+12z)*y^2+(3x-6z)*y^2-12x*y*z==0
    key=="3i" && return 11y-z-(9x-9z)*y^2+(3x-y)*z^2-6x*y*z==0
    key=="3j" && return x+(z-x)*y^2+(y-x)*z^2-2x*y*z==0
    key=="3k" && return y+z+(z-x)*y^2+(y-x)*z^2-2x*y*z==0
    error(key)
end
struct SourceModel
    key::String
    mask::UInt64
    equalplus::UInt64
    equalminus::UInt64
    involcol::Int
    flats::Vector{FL}
end
function models(vals)
    list=SourceModel[]
    for key in sort(collect(keys(vals))), order in roles(key), sig in signs()
        signallowed(key,sig) || continue
        x,y,z = [E[h]*a for (h,a) in zip(order,sig)]
        flats=FL[]
        for coeff in vals[key]
            f=flat(coeffrows(key,x,y,z),coeff)
            isnothing(f) || push!(flats,f)
        end
        rlist=[[sig[h]*r[order[h]] for h in 1:3] for r in ROWS]
        mask=BC.rowmask(j for (j,t) in enumerate(rlist) if rowtest(key,t...))
        eqplus=BC.rowmask(j for (j,(a,_,c)) in enumerate(rlist) if a==c)
        eqminus=BC.rowmask(j for (j,(a,_,c)) in enumerate(rlist) if a==-c)
        involcol=key in ("2a","2d","2e","2f","2g","2h") ? order[2] : 0
        push!(list,SourceModel(key,mask,eqplus,eqminus,involcol,unique(flats)))
    end
    list
end
function admitted(model,s,tag,inv)
    k=model.key
    parse(Int,k[1:1])==tag || return false
    iszero(model.involcol) || inv[model.involcol] || return false
    model.mask & s==s || return false
    k=="1b" && (model.equalplus & s==s || model.equalminus & s==s) && return false
    true
end
function algflats(s)
    result=Set{FL}([()])
    for r in eachindex(ROWS)
        iszero(s & BC.rowbit(r)) && continue
        nx=Set{FL}()
        for t in TARGET, f in result
            g=addeq(f,ROWS[r],t)
            isnothing(g) || push!(nx,g)
        end
        result=nx
    end
    result
end
masktext(s)=lpad(string(s,base=16),3,'0')
function flattext(f)
    isempty(f) && return "all"
    join([join([denominator(x)==1 ? string(numerator(x)) : string(numerator(x),"/",denominator(x)) for x in v],",") for v in f],"/eq/")
end
subset(s,l)=s&l==s
function main(outdir)
    mkpath(outdir)
    vals=readvals(); old=models(vals)
    problem=BC.PatternProblem(ROWS,TARGET,[1,2,3],3,Matrix{UInt64}[],UInt64[])
    masks=BC.coefficient_masks(problem)
    systems=Dict(BC.rowmask(v)=>i for (i,v) in enumerate(TABLE))
    sourceof=Dict(i=>k for (k,ids) in REPS for i in ids)
    classsets=[Set{UInt64}() for _ in 1:3]
    oldsets=[Set{UInt64}() for _ in 1:3]
    counts=zeros(Int,3,6)
    byclause=Dict(k=>zeros(Int,2) for k in keys(REPS))
    firstwitness=Dict{String,Tuple}()
    open(joinpath(outdir,"ko2018_supports.tsv"),"w") do io
        println(io,"support_hex\tclosure_hex\tstratum\tTable3\tproof_clause\tadmissible\talgorithm_components\tsource_minus_algorithm\talgorithm_minus_source")
        for s in UInt64(1):UInt64(511)
            used=[j for j in eachindex(ROWS) if !iszero(s&BC.rowbit(j))]
            inv=[all(j->!iszero(ROWS[j][i]),used) for i in 1:3]
            ok=all(i->any(j->!iszero(ROWS[j][i]),used),1:3)
            stratum=1+count(!,inv); f=algflats(s)
            ext=[h for h in masks if subset(s,h)]
            @assert isempty(f)==isempty(ext)
            cid=isempty(ext) ? "-" : masktext(reduce(&,ext))
            number=get(systems,s,0); clause=get(sourceof,number,"-")
            bad=FL[]; missing=FL[]
            if ok
                counts[stratum,1]+=1
                if !isempty(f)
                    counts[stratum,2]+=1
                    push!(classsets[stratum],reduce(&,ext))
                    if number!=0
                        counts[stratum,3]+=1
                        push!(oldsets[stratum],reduce(&,ext))
                    end
                end
                published=Set{FL}()
                for model in old
                    if admitted(model,s,stratum,inv)
                        union!(published,model.flats)
                        wrong=[v for v in model.flats if !covered(v,f)]
                        if !isempty(wrong) && !haskey(firstwitness,model.key)
                            firstwitness[model.key]=(masktext(s),flattext(first(wrong)),masktext(model.mask))
                        end
                    end
                end
                bad=filter(g->!covered(g,f),collect(published))
                missing=filter(g->!covered(g,published),collect(f))
                if clause!="-"
                    group=Set{FL}()
                    for model in old
                        model.key==clause && admitted(model,s,stratum,inv) && union!(group,model.flats)
                    end
                    byclause[clause][1]+=any(z->!covered(z,group),f)
                    byclause[clause][2]+=any(z->!covered(z,f),group)
                end
                counts[stratum,4]+=!isempty(bad)
                counts[stratum,5]+=!isempty(missing)
                counts[stratum,6]+=isempty(bad)&&isempty(missing)
            end
            serial(v)=join(sort(flattext.(collect(v))),"|")
            println(io,join((masktext(s),cid,stratum,number==0 ? "-" : number,clause,Int(ok),serial(f),serial(bad),serial(missing)),'\t'))
        end
    end
    open(joinpath(outdir,"ko2018_by_clause.tsv"),"w") do io
        println(io,"clause\tproof_systems\tproof_systems_with_missing_flats\tproof_systems_with_extra_flats\tfirst_bad_support\tbad_flat\tzero_set_of_oriented_identity")
        for k in sort(collect(keys(REPS)))
            println(io,join((k,join(REPS[k],","),byclause[k]...,get(firstwitness,k,("-","-","-"))...),'\t'))
        end
    end
    open(joinpath(outdir,"ko2018_counts.tsv"),"w") do io
        println(io,"theorem\tadmissible_supports\tfeasible_supports\tfeasible_short_supports\tclosed_families\tclosed_from_short\tfalse_positive_supports\tfalse_negative_supports\tequal_predicates")
        for i in 1:3
            println(io,join((i,counts[i,1],counts[i,2],counts[i,3],length(classsets[i]),length(oldsets[i]),counts[i,4],counts[i,5],counts[i,6]),'\t'))
        end
    end
end
main(isempty(ARGS) ? (@__DIR__) : abspath(ARGS[1]))
