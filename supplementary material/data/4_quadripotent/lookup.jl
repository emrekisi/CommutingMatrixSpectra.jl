# Read the global catalogue of four commuting quadripotents.
# Run from the repository root, e.g.
# julia "supplementary material/data/4_quadripotent/lookup.jl" system 2135528
# julia "supplementary material/data/4_quadripotent/lookup.jl" rows 1 2 5 32 60
# julia "supplementary material/data/4_quadripotent/lookup.jl" group 4029 --orbit

module QuadripotentLookup
include(joinpath(@__DIR__, "..", "..", "..", "julia codes", "query.jl"))
const SC = SpectralCatalogue
const problem_name = "4_quadripotent"
const N = 85
parseids(s) = parse.(Int,split(s,','))
bit(i) = UInt128(1) << (i-1)
mask(rows) = sum(bit(i) for i in rows)
indices(s) = [i for i in 1:N if !iszero(bit(i) & s)]

function system_rows(n)
    1 <= n < big(2)^N || error("System number outside 1 to 2^85-1")
    k = 1
    while n > binomial(big(N), k)
        n -= binomial(big(N), k)
        k += 1
    end
    ids = Int[]
    for j in 1:N
        count = binomial(big(N-j), k-1)
        if n <= count
            push!(ids,j)
            k -= 1
            k == 0 && break
        else
            n -= count
        end
    end
    ids
end

function entries(accept)
    directory = joinpath(@__DIR__, "groups")
    for file in sort(readdir(directory))
        occursin(r"^groups_\d{5}_\d{5}\.tsv$", file) || continue
        match = open(joinpath(directory,file)) do io
            readline(io)
            for line in eachline(io)
                v = split(line,'\t')
                accept(v) || continue
                return (group=parse(Int,v[1]), number=parse(BigInt,v[2]), rows=parseids(v[3]),
                    kmin=parse(Int,v[4]), total=parse(Int64,v[5]), closure=mask(parseids(v[6])),
                    orbit=parse(Int,v[7]), counts=parseids(v[8]))
            end
            nothing
        end
        isnothing(match) || return match
    end
    error("Group not found. Check the group number and the nine TSV files.")
end

# A row must be constant on each affine component and take a value in D.
function closure(data,f)
    P = f.pivots
    J = setdiff(1:4,P)
    C = zero(UInt128)
    for (i,r) in pairs(data.rows)
        value(v) = sum(r[P[j]] * v[j] for j in eachindex(P))
        all(q -> value(view(f.R,:,q)) == r[q], J) || continue
        all(b -> value(b) in data.target, f.rhs) && (C |= bit(i))
    end
    C
end

# tau(c)[j] = u[j] c[pi[j]]. Divide the permuted row by u, then normalize.
function actions(data)
    acts = filter(a -> isone(a.units[1]), SC.actions(data.alph,data.units))
    names = Dict(Tuple(u .* r)=>i for (i,r) in enumerate(data.rows) for u in data.units)
    forward = Matrix{Int}(undef,N,length(acts))
    inverse = similar(forward)
    for (a,t) in enumerate(acts), (i,r) in enumerate(data.rows)
        j = names[ntuple(l -> r[t.perm[l]] / t.units[l], 4)]
        forward[i,a] = j
        inverse[j,a] = i
    end
    acts, forward, inverse
end

function images(C, table)
    result = Dict{UInt128,Int}()
    ids = indices(C)
    for j in axes(table,2)
        get!(result, mask(table[ids,j]), j)
    end
    result
end

function transform(t)
    exps = [isone(u) ? 0 : u==SC.ω ? 1 : 2 for u in t.units]
    "pi=(" * join(t.perm,",") * ")  exponents=(" * join(exps,",") * ")"
end

function lookup(args)
    orbit = "--orbit" in args
    args = filter(!=("--orbit"),args)
    length(args)>=2 || error("Use group G, system N or rows I J ... with optional --orbit")
    mode = args[1]
    data = row_problem(problem_name)
    if mode=="group"
        num = parse(Int,only(args[2:end]))
        1 <= num <= 33841 || error("Use group 1 to 33841")
        g = entries(v -> parse(Int,v[1])==num)
        ids = g.rows
    elseif mode=="system"
        ids = system_rows(parse(BigInt,only(args[2:end])))
    elseif mode=="rows"
        ids = RowQueries.indices(parse.(Int,args[2:end]),N)
    else
        error("Use group, system or rows")
    end
    f = row_solution(problem_name,ids)
    println("System ",SC.system_number(N,ids),"   rows ",join(ids,","))
    zmc = any(j -> all(i -> iszero(data.rows[i][j]),ids), 1:4)
    zmc && println("ZMC. A zero column excludes this system from the nonzero-input catalogue.")
    isempty(f.rhs) && return println("NS. There is no admissible solution.")
    zmc && return write_solution(stdout,problem_name,ids)
    C = closure(data,f)
    acts,forward,inverse = actions(data)
    candidates = images(C,inverse)
    if mode!="group"
        g = entries(v -> haskey(candidates,mask(parseids(v[6]))))
    end
    t = acts[candidates[g.closure]]
    h = row_solution(problem_name,g.rows)
    R,P,solutions = SC.transported(h,t)
    @assert R==f.R && P==f.pivots && Set(Tuple.(collect(solutions)))==Set(Tuple.(f.rhs))
    println("Group ",g.group,"   representative ",g.number,"   rows ",join(g.rows,","))
    println("Minimum size ",g.kmin,"   members ",g.total,"   orbit size ",g.orbit)
    println("Counts from k=1   ",join(g.counts,","))
    println("Closure of this system   ",join(indices(C),","))
    println("From the representative   ",transform(t))
    write_solution(stdout,problem_name,ids)
    if orbit
        out = images(g.closure,forward)
        @assert length(out)==g.orbit
        println("\nClosure\tTransformation from the representative")
        for a in sort!(collect(keys(out)))
            println(join(indices(a),","),"\t",transform(acts[out[a]]))
        end
    end
    nothing
end
end

if abspath(PROGRAM_FILE) == (@__FILE__)
    QuadripotentLookup.lookup(ARGS)
end
