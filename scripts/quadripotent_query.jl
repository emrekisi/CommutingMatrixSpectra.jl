# Query the coefficient set for any specified quadripotent support.
# julia scripts/quadripotent_query.jl 4 1000 1100 0012
# julia scripts/quadripotent_query.jl 4 --mask HEX_FROM_CLOSURE_CATALOGUE
module QuadripotentQuery
include("quadripotent_verify.jl")
const V=QuadripotentCheck
const Q=V.Q

function solve(m,codes)
    m in 2:5 || throw(ArgumentError("supported input count is 2 through 5"))
    all(s->length(s)==m && all(c->c in '0':'3',s),codes) || throw(ArgumentError("each row must consist of m digits 0,1,2,3"))
    rows=sort!(unique([V.normalize_digits([Int(c-'0') for c in s]) for s in codes if any(!=('0'),s)]))
    isempty(rows) && return String[],[""]
    basis=String[]
    for row in rows
        trial=vcat(basis,row)
        M=reduce(vcat,(permutedims(Q.decode(s)) for s in trial))
        length(last(Q.rref(M)))>length(basis) && push!(basis,row)
    end
    k=length(basis)
    B=reduce(vcat,(permutedims(V.exactrow(s)) for s in basis))
    axes=V.BC.unit_rows(V.E,1:m,m)
    tests=vcat(axes,V.exactrow.(rows))
    data=V.BC.row_forms(B,tests,V.CMS.TripotentLC.combinations_(collect(1:m),k))
    all(w->!isnothing(w),data.forms[m+1:end]) || error("incomplete row basis")
    scaled=data.den .* V.alphabet
    result=String[]
    for digits in Iterators.product(ntuple(_->0:3,k)...)
        b=map(d->V.alphabet[d+1],digits)
        any(w->!isnothing(w) && iszero(V.BC.bilinear(w,b)),data.forms[1:m]) && continue
        all(w->V.BC.bilinear(w,b) in scaled,data.forms[m+1:end]) || continue
        push!(result,join(digits))
    end
    basis,result
end

if abspath(PROGRAM_FILE)==@__FILE__
    isempty(ARGS) && error("usage: quadripotent_query.jl M [ROW ... | --mask HEX]")
    m=parse(Int,ARGS[1])
    codes=if length(ARGS)>=2 && ARGS[2]=="--mask"
        length(ARGS)==3 || error("--mask needs the hexadecimal input mask")
        mask=parse(UInt128,ARGS[3];base=16)
        patterns=Q.row_codes(m)
        length(patterns)<=128 || error("use row digits for a support of more than 128 directions")
        (mask>>length(patterns))==0 || error("input mask exceeds the direction table")
        [s for (j,s) in pairs(patterns) if ((mask>>(j-1))&1)==1]
    else
        ARGS[2:end]
    end
    basis,values=solve(m,codes)
    println("basis_rows\ttarget_values\taffine_dimension")
    for rhs in values
        println(join(basis,','),'\t',rhs,'\t',m-length(basis))
    end
end
end
