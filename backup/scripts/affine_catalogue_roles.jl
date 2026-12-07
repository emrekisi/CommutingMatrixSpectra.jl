# Recount the augmented catalogue with a distinguished target and nonzero inputs.
include(joinpath(@__DIR__, "affine_catalogue.jl"))
using .AffineCatalogue
const AC=AffineCatalogue

function role_counts(kind,m,path)
    role_counts(AC.Geometry(kind,Val(m+1)),path)
end
function role_counts(g::AC.Geometry{D},path) where D
    kind=g.kind; m=D-1
    lookup=Dict(c=>r for (c,r) in zip(g.raw_codes,g.rows))
    counts=Dict{Int,Vector{Int}}()
    eye=ntuple(i->ntuple(j->Int(i==j),Val(D)),Val(D))
    pairs=AC.projector_pairs(D)
    for row in Iterators.drop(eachline(path),1)
        f=split(row,'\t')
        f[1]==kind && parse(Int,f[2])==m || error("catalogue and problem differ")
        r=parse(Int,f[3]); weight=parse(Int,f[5])
        codes=f[6]=="-" ? Int[] : parse.(Int,split(f[6],','))
        @assert length(codes)==r
        counts_r=get!(counts,r,zeros(Int,5))
        if kind=="tripotent" && D^r<AC.P
            h=eye
            for c in codes
                a=AC.project_row(h,lookup[c])
                isnothing(a) && error("dependent witness")
                h=AC.real_update(h,a)
            end
            labels=AC.projector_role_sizes(g,h,pairs)
            groups=[findall(==(t),labels) for t in unique(labels)]
            zero_cols=[i for i in 1:D if h[i][i]==1]
        else
            basis=typeof(g.rows)()
            for c in codes
                v=AC.residual(basis,lookup[c])
                isnothing(v) && error("dependent witness")
                basis=AC.extend(basis,v)
            end
            groups=AC.target_roles(g,basis)
            zero_cols=[j for j in 1:D if all(v->v[j]==0,basis)]
        end
        counts_r[1]+=1;counts_r[2]+=weight;counts_r[3]+=length(groups)
        for group in groups
            n=weight*length(group)
            @assert rem(n,D)==0
            if isempty(zero_cols) || (length(zero_cols)==1 && only(zero_cols) in group)
                counts_r[4]+=1;counts_r[5]+=n÷D
            end
        end
    end
    counts
end

function main_roles(args)
    length(args)==4 || error("tripotent|quadripotent m path/to/catalogue.tsv output.tsv")
    kind,mstr,path,out=args;m=parse(Int,mstr)
    counts=role_counts(kind,m,path)
    temporary,io=mktemp(dirname(abspath(out)))
    try
        println(io,"spectrum\tinputs\trank\taffine_dimension\taugmented_orbits\tlabelled_affine_flats\tinput_symmetry_orbits\tinput_symmetry_orbits_nonzero_inputs\tlabelled_affine_flats_nonzero_inputs")
        for r in sort!(collect(keys(counts)))
            println(io,join((kind,m,r,m-r,counts[r]...),'\t'))
        end
        close(io)
        mv(temporary,out;force=true)
    finally
        isopen(io) && close(io);isfile(temporary) && rm(temporary)
    end
end
if abspath(PROGRAM_FILE)==@__FILE__
    main_roles(ARGS)
end

