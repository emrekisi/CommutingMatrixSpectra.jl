# Reading-dependent and reading-independent tests for Theorem 8.
# R20_OUTDIR=out julia --project=. scripts/literature/twocubic/R20_readings.jl

module SourceMasks
include(joinpath(@__DIR__, "R20_check.jl"))
end
module FormalCells
include(joinpath(@__DIR__, "..", "twocubic_symbolic", "R20_symbolic.jl"))
end

const INDEPENDENT_ITEMS = (5, 15, 22)
const ORIENTATIONS = [(k,i) for k in 1:34 for i in (k in INDEPENDENT_ITEMS ? (1,) : (1,2))]

# The nine-character certificate is ordered (u,v,0) by (s,t,0). Except
# in the last scalar equality of (25), exchanging the first two root labels
# interchanges i=1 and i=2. The existing counterexample driver supplies
# witnesses whenever an orientation below fails sufficiency.
function compare_orientations(out)
    predicates = FormalCells.branch_functions(joinpath(@__DIR__, "R20_predicates.jl"))
    signatures = Dict{Tuple{Int,Int,Bool},String}()
    totals = Dict(false => zeros(Int,3), true => zeros(Int,3))
    open(joinpath(out,"R20_readings_orientations.tsv"),"w") do io
        println(io,"item\tindex\tprinted_r_i_cells\tprinted_r_i_status\tunified_r_1_cells\tunified_r_1_status")
        for (k,i) in ORIENTATIONS
            parts = Any[k,i]
            for amended in (false,true)
                reduction = (k, k==25 ? i : 1, k==25 && i==2 && amended)
                cells = get!(signatures,reduction) do
                    item,idx,corrected_index = reduction
                    join(FormalCells.check_cell(predicates,item,idx,row,col;corrected_index)
                         for row in 1:3 for col in 1:3)
                end
                # With distinct roots, the scalar equations in (26) force both
                # V=2T and T=2V for nonzero scaled root differences V,T.
                category = k==26 ? 2 : occursin('?',cells) ? 3 : 1
                independently_rejected = k in (9,11,20,30) || (k==25 && i==2 && !amended)
                @assert (category==3)==independently_rejected
                totals[amended][category] += 1
                append!(parts,[cells,("implies Eq.8","inconsistent","counterexample")[category]])
            end
            println(io,join(parts,'\t'))
        end
    end
    @assert totals[false]==[54,2,9] && totals[true]==[55,2,8]
end

function support(A, B, actual)
    sum(SourceMasks.bit(only(findall(==(x),A)),only(findall(==(y),B))) for (x,y) in unique(actual))
end

function accepted(A,B,a,b,h,l,actual; corrected,corrected_index)
    mask = support(A,B,actual)
    @assert SourceMasks.essential(mask)
    [(k,i) for (k,i,M) in SourceMasks.clause_masks(A,B,a,b,h,l;corrected,corrected_index)
        if (k,i) in ORIENTATIONS && M & mask == mask]
end

function necessity_examples(out)
    examples = [
        ("c2_misprint",(-3,-2,0),(-3,-2,0),[(-3,0),(-2,-2),(0,-3)],1,2,-6,-3),
        ("fixed_labels",(1,-1,0),(1,-1,0),[(1,-1),(1,0),(-1,1),(0,1)],1,1,0,1),
    ]
    open(joinpath(out,"R20_readings_labels.tsv"),"w") do io
        println(io,"example\tc2_reading\titem25_reading\tinputs_exchanged\tfirst_ordered_roots\tsecond_ordered_roots\tactual_mask\taccepted_orientations")
        for (name,A,B,actual,a,b,h,l) in examples
            @assert Set(a*x+b*y for (x,y) in actual)==Set((h,l))
            for corrected in (false,true), corrected_index in (false,true)
                base = accepted(A,B,a,b,h,l,actual; corrected,corrected_index)
                if name=="c2_misprint" && corrected
                    @assert base==[(28,2)]
                else
                    @assert isempty(base)
                end
                good = zeros(Int,2)
                for swap in (false,true)
                    axes1,axes2 = swap ? (B,A) : (A,B)
                    c,d = swap ? (b,a) : (a,b)
                    rows = swap ? [(y,x) for (x,y) in actual] : actual
                    for P in SourceMasks.PERMS, Q in SourceMasks.PERMS
                        first = ntuple(i->axes1[P[i]],3)
                        second = ntuple(i->axes2[Q[i]],3)
                        hits = accepted(first,second,c,d,h,l,rows;corrected,corrected_index)
                        isempty(hits) || (good[1+Int(swap)]+=1)
                        ids = join(("$(k).$(i)" for (k,i) in hits),",")
                        fields = (name,corrected ? "Eq7" : "Theorem8",corrected_index ? "r1" : "r_i",swap,
                                  join(first,","),join(second,","),SourceMasks.id(support(first,second,rows)),ids)
                        println(io,join(fields,'\t'))
                    end
                end
                if name=="c2_misprint"
                    @assert good==(corrected ? [28,28] : [0,0])
                else
                    @assert good==(corrected_index ? [16,16] : [15,15])
                    witness=accepted((-1,0,1),B,a,b,h,l,actual;corrected,corrected_index)
                    @assert (5,1) in witness
                end
                println(name," ",(corrected,corrected_index)," accepted orders (original, exchanged) ",Tuple(good))
            end
        end
    end
end

function worked_example_and_subscript(out)
    open(joinpath(out,"R20_readings_examples.tsv"),"w") do io
        println(io,"example\ta1\ta2\tc2_reading\titem25_reading\tprinted_item\taccepted\tactual_output_levels")
        A=(1,-1,0); B=(0,1,-1); rows=[(1,0),(-1,0),(0,1),(0,-1)]
        for a in (-1,1), b in (-1,1), corrected in (false,true)
            hit=(5,1) in accepted(A,B,a,b,-1,1,rows;corrected,corrected_index=false)
            @assert hit==(corrected || a==b)
            println(io,join(("source_example_1",a,b,corrected ? "Eq7" : "Theorem8","r_i","5",hit,"-1,1"),'\t'))
        end
        # Equal coefficients make all four examples independent of the c2
        # discrepancy. Interchanging p1 and q1 tests the other orientation
        # against the same actual matrices and product.
        three_level = [
            (9, (1,4,0), (-2,1,0), [(1,-2),(1,1),(4,-2),(0,0)], (0,1)),
            (11,(-3,-2,0),(-3,2,0),[(-3,2),(-2,-3),(0,0)],(-6,0)),
            (20,(1,2,0),(3,2,0),[(1,3),(1,2),(2,2),(0,0)],(0,7)),
            (30,(-3,-2,0),(-1,1,0),[(-3,0),(-2,-1),(-2,1),(0,1)],(-3,-1)),
        ]
        for (item,first,second,cells,(h,l)) in three_level
            values=sort!(unique([x+y for (x,y) in cells]))
            @assert length(values)==3
            for (i,order) in enumerate((first,(first[2],first[1],first[3])))
                for corrected in (false,true), corrected_index in (false,true)
                    @assert (item,i) in accepted(order,second,1,1,h,l,cells;corrected,corrected_index)
                end
                println(io,join(("item$item",1,1,"both","both","$item.$i",true,join(values,",")),'\t'))
            end
        end
        A=(11//4,7//4,3//4); B=(5,4,0)
        rows=[(A[1],B[1]),(A[1],B[3]),(A[2],B[2]),(A[3],B[1])]
        vals=sort!(unique([x+y for (x,y) in rows]))
        @assert vals==[11//4,23//4,31//4]
        for corrected_index in (false,true)
            hit=(25,2) in accepted(A,B,1,1,19//4,23//4,rows;corrected=true,corrected_index)
            @assert hit==!corrected_index
            println(io,join(("item25",1,1,"Eq7",corrected_index ? "r1" : "r_i","25.2",hit,join(vals,",")),'\t'))
        end
    end
end

if abspath(PROGRAM_FILE)==@__FILE__
    out=get(ENV,"R20_OUTDIR",pwd());mkpath(out)
    compare_orientations(out)
    necessity_examples(out)
    worked_example_and_subscript(out)
end
