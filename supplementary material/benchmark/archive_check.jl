# Untimed archive checks for both problems too large to run with A1.
include("validate.jl")
ids(s) = parse.(Int,split(s,','))
digits_list(s) = [Int(c-'0') for c in s]
function verify_archived_family(z,g,bind,piv,words,digits)
    select = digits_list(bind)
    A = [z.y.rows[g.rows[i]][j] for i in select, j in 1:4]
    rhs = Set([u*digits[h+1] for h in digits_list(w)] for w in split(words) for u in z.y.units)
    original = canonical_family((R=A, rhs=collect(rhs)))
    @assert original == canonical_family(g.full)
    @assert !iszero(length(original[3]))
    # The published columns must be a valid pivot choice.
    @assert length(digits_list(piv))==size(A,1)
    @assert size(SC.elimination(A[:,digits_list(piv)])[1],1)==size(A,1)
end
function check4t(z,groups)
    file=joinpath(REPO,"main results","Tripotency of linear combinations of 4 tripotent matrices.md")
    n=0
    for line in eachline(file)
        occursin(r"^\|\s*\d+[^|]*\|\s*\d+<sub>\(",line) || continue
        c=strip.(split(line,'|'))
        n+=1
        g=groups[n]
        @assert parse(Int,match(r"^\d+",c[2]).match)==n
        @assert c[3]=="$(g.H)<sub>($(join(g.rows,',')))</sub>"
        @assert g.closure==ids(c[7]) && g.total==parse(Int,replace(c[8],","=>""))
        verify_archived_family(z,g,c[4],c[5],c[6],Rational{Int}[0,1,-1])
    end
    @assert n==length(groups)==3005
end
function check4q(z,groups)
    folder=joinpath(REPO,"supplementary material","data","4_quadripotent","groups")
    n=0
    for file in sort(readdir(folder;join=true))
        endswith(file,".tsv") || continue
        for line in Iterators.drop(eachline(file),1)
            c=split(line,'\t')
            n+=1
            g=groups[n]
            @assert parse(Int,c[1])==n && parse(BigInt,c[2])==g.H && ids(c[3])==g.rows
            @assert parse(Int,c[4])==g.kmin && parse(Int,c[5])==g.total
            @assert ids(c[6])==g.closure && parse(Int,c[7])==g.orbit_size && ids(c[8])==g.by_size
            verify_archived_family(z,g,c[9],c[10],c[11],SC.Eis[0,1,SC.ω,SC.ω^2])
        end
    end
    @assert n==length(groups)==33841
end
function check_big(name)
    z=SC.algorithm2(name;log=devnull)
    groups=SC.catalogue_groups(z)
    name=="4_tripotent" ? check4t(z,groups) : check4q(z,groups)
    h=zero(UInt)
    for g in groups
        h=hash(g.by_size,hash(g.rows,hash(g.H,h)))
    end
    refs=[r for r in Iterators.drop(eachline(TRIALS),1) if startswith(r,name*"\tA2\t")]
    @assert length(refs)==11
    systems=sum(g->g.total,groups)
    actions=sum(g->g.orbit_size,groups)
    for row in refs
        @assert split(row,'\t')[4:7]==string.([length(groups),systems,actions,BigInt(h)])
    end
    join((name,length(groups),systems,actions,h,"PASS"),'\t')
end
output=isempty(ARGS) ? joinpath(@__DIR__,"archive_verification.tsv") : abspath(ARGS[1])
ispath(output) && error("Output already exists")
open(output,"w") do io
    println(io,"problem\tgroups\tsystems\tmaps\tgroup_hash\tstatus")
    for name in ("4_tripotent","4_quadripotent")
        GC.gc(true)
        result=check_big(name)
        println(io,result)
        flush(io)
        println(result)
    end
end
