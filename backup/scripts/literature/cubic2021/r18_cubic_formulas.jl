# Verify printed fractions in the 2021 data against generic Cramer formulae.
# julia r18_cubic_formulas.jl [directory with the three input TSV files]
const dir = isempty(ARGS) ? (@__DIR__) : only(ARGS)
const N=9
const names=[:A1,:B1,:G1,:A2,:B2,:G2,:A,:B,:G]
const Exp=NTuple{N,Int}
struct Polynomial
    terms::Dict{Exp,Int}
end
variable(i) = Polynomial(Dict(ntuple(j->Int(i==j),N)=>1))
const variables=Dict(names[i]=>variable(i) for i in eachindex(names))
Base.:(==)(a::Polynomial,b::Polynomial)=a.terms==b.terms
Base.iszero(a::Polynomial)=isempty(a.terms)
Base.:-(a::Polynomial)=Polynomial(Dict(k=>-c for (k,c) in a.terms))
Base.:-(a::Polynomial,b::Polynomial)=a+(-b)
function add!(a,k,c)
    v=get(a,k,0)+c
    iszero(v) ? delete!(a,k) : (a[k]=v)
end
function Base.:+(a::Polynomial,b::Polynomial)
    z=copy(a.terms)
    for (k,c) in b.terms; add!(z,k,c);end
    return Polynomial(z)
end
function Base.:*(a::Polynomial,b::Polynomial)
    z=Dict{Exp,Int}()
    for (u,c) in a.terms,(v,d) in b.terms
        add!(z,ntuple(i->u[i]+v[i],N),c*d)
    end
    return Polynomial(z)
end
function poly(e)
    e isa Symbol && return variables[e]
    e isa Expr && e.head==:call && e.args[1] in (:+,:-,:*) || error("invalid mathematical expression $e")
    op=e.args[1]==:+ ? (+) : e.args[1]==:- ? (-) : (*)
    return op(poly.(e.args[2:end])...)
end
function polynomial(s)
    occursin(r"^[ABG12()\+\-\*]+$",s) || error("unexpected input symbol")
    return poly(Meta.parse(s))
end
const cache=Dict{String,Polynomial}()
readpoly(s)=get!(() -> polynomial(s),cache,s)
value(p,v)=sum((c*prod(big(v[i])^k[i] for i in eachindex(v)) for (k,c) in p.terms);init=big(0))
read_tsv(f)=[split(s,'\t';keepempty=true) for s in readlines(joinpath(@__DIR__,f))[2:end]]
const blocks=read_tsv("printed_blocks.tsv")
const singles=read_tsv("printed_singletons.tsv")
const pairs=read_tsv("printed_pairs.tsv")
const alph=[:A,:B,:G]
const grid=[(Symbol(string(u)*"1"),Symbol(string(v)*"2")) for u in alph for v in alph]
const expected=vcat([[x] for x in grid],[[grid[i],grid[j]] for i in 1:9 for j in i+1:9])
const summary=Vector{Vector{String}}()
const detail=Vector{Vector{String}}()
const missing=Vector{Vector{String}}()
const corrected=Vector{Vector{String}}()
function get_solutions(rows)
    x,y=variables[rows[1][1]],variables[rows[1][2]]
    z,w=variables[rows[2][1]],variables[rows[2][2]]
    D=x*w-z*y
    @assert !iszero(D)
    sol=Dict{String,NTuple{3,Polynomial}}()
    for s in alph,t in alph
        u,v=variables[s],variables[t]
        n1=u*w-v*y; n2=x*v-z*u
        if !iszero(n1)&&!iszero(n2);sol[string(s,t)]=(n1,n2,D);end
    end
    return sol
end
function fmtrows(rows)
    join(["("*string(x)*","*string(y)*")" for (x,y) in rows],";")
end
function audits()
    flaglist=String[]
    for (i,b) in pairs_(blocks)
        actual=[(Symbol(b[3]),Symbol(b[4]))]
        if i>9;push!(actual,(Symbol(b[5]),Symbol(b[6])));end
        lex=expected[i];pg=b[2]
        if i<=9
            x,y=variables[actual[1][1]],variables[actual[1][2]]
            for target in alph
                push!(corrected,[string(i),fmtrows(lex),string(target),"$(lex[1][1])*c1+$(lex[1][2])*c2=$target", "", ""])
            end
            p=filter(r->parse(Int,r[1])==i,singles)
            @assert length(p)==4
            f=[(readpoly(r[3]),readpoly(r[4])) for r in p]
            @assert all(z->!iszero(z[2]),f)
            matches=[f[1][1]*x==f[1][2]*y]
            for t in alph
                idx=length(matches)+1
                push!(matches,f[idx][1]*x==f[idx][2]*variables[t])
            end
            push!(summary,string.([i,pg,fmtrows(actual),fmtrows(lex),actual==lex,4,count(matches),count(matches),join([string(j) for j in eachindex(matches) if !matches[j]],","),"",""]))
            for k in eachindex(matches)
                push!(detail,string.([i,k,k==1 ? "slope" : string(alph[k-1]),matches[k],matches[k],"","","",""]))
            end
        else
            printed_solutions=get_solutions(actual);lex_solutions=get_solutions(lex)
            x,y=lex[1];z,w=lex[2]
            for key in sort(collect(keys(lex_solutions)))
                q,t=collect(key)
                push!(corrected,[string(i),fmtrows(lex),key,"$q*$w-$t*$y","$x*$t-$z*$q","$x*$w-$z*$y"])
            end
            used=Set{String}();usedlex=Set{String}();n=0;nmatch=0;nmatchlex=0;bad=String[]
            for r in filter(r->parse(Int,r[1])==i,pairs)
                a,b,c,d=readpoly.(r[3:6]);@assert !iszero(b)&&!iszero(d)
                function locs(solutions)
                    sort([rhs for (rhs,(n1,n2,D)) in solutions if a*D==b*n1 && c*D==d*n2])
                end
                p=locs(printed_solutions);l=locs(lex_solutions)
                union!(used,p);union!(usedlex,l)
                n+=1;nmatch+=!isempty(p);nmatchlex+=!isempty(l)
                isempty(p) && push!(bad,r[2])
                function witness()
                    for v in ([2,3,5,7,11,13,17,19,23],[2,7,13,5,11,17,19,23,31],[3,7,11,13,17,19,23,29,37])
                        n1,d1,n2,d2=value(a,v),value(b,v),value(c,v),value(d,v)
                        iszero(d1*d2) && continue
                        c1,c2=n1//d1,n2//d2
                        vals=[v[findfirst(==(x),names)]*c1+v[findfirst(==(y),names)]*c2 for (x,y) in actual]
                        if !all(t->t in v[7:9],vals);return join(v,","),string(c1,",",c2," => ",join(vals,",")),string(!iszero(c1)&&!iszero(c2));end
                    end
                    return "","",""
                end
                v,ev,admissible=isempty(p) ? witness() : ("","","")
                push!(detail,string.([i,r[2],join(p,","),!isempty(p),!isempty(l),v,ev,admissible,join(l,",")]))
            end
            mp=sort(collect(setdiff(keys(printed_solutions),used)))
            ml=sort(collect(setdiff(keys(lex_solutions),usedlex)))
            push!(summary,string.([i,pg,fmtrows(actual),fmtrows(lex),actual==lex,n,nmatch,nmatchlex,join(bad,","),join(mp,","),join(ml,",")]))
            for s in mp;push!(missing,[string(i),"printed blocks",s]);end
            for s in ml;push!(missing,[string(i),"lexicographic blocks",s]);end
        end
    end
end
pairs_(x)=enumerate(x)
audits()
function write_table(name,header,rows)
    open(joinpath(dir,name),"w") do io
        println(io,join(header,'\t'))
        for row in rows;println(io,join(row,'\t'));end
    end
end
write_table("formula_audit.tsv",["item","page","printed_blocks","lex_blocks","blocks_match","printed_entries","matches_printed","matches_lex","bad_slots_printed","missing_rhs_printed","missing_rhs_lex"],summary)
write_table("formula_slots.tsv",["item","slot","correct_rhs_for_blocks_or_singleton_component","matches_printed","matches_lex","numeric_root_order_A1_B1_G1_A2_B2_G2_A_B_G","printed_coefficients_to_block_values","nonzero_coefficients_on_example","assigned_rhs_for_lex_blocks"],detail)
write_table("corrected_families.tsv",["lex_item","support","assigned_rhs","singleton_equation_or_c1_numerator","c2_numerator","common_denominator"],corrected)
write_table("missing_rhs.tsv",["item","block_basis","missing_rhs"],missing)
for r in summary
    if r[5]=="false" || r[6]!=r[7] || !isempty(r[10]);println(join(r,'\t'));end
end

