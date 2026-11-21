# Reproduce the clause concordance for Petik, Ozdemir and Gokmen (2022).
# julia --project=. path/to/r19_concordance.jl path/to/output
using CommutingMatrixSpectra
const TLC = CommutingMatrixSpectra.TripotentLC
const BC = CommutingMatrixSpectra.BasisCounts
const Q = Rational{Int}
const outdir = isempty(ARGS) ? pwd() : only(ARGS)
mkpath(outdir)
const case_rows = Vector{Vector{String}}()
const checks = Vector{Vector{String}}()
const coverage = Vector{Vector{String}}()
const paramrows = Vector{Vector{String}}()
pushcase(loc,page,scope,char,status,evidence) = push!(case_rows, string.(["R19",loc,page,scope,char,status,evidence]))
write_tsv(name,header,rows) = open(joinpath(outdir,name),"w") do io
    println(io,join(header,'\t'))
    for row in rows
        println(io,join(row,'\t'))
    end
end
bit(i) = 1 << (i-1)
submask(x,y) = (x & y) == x
rowmask(rows,f) = sum((f(r...) ? bit(i) : 0 for (i,r) in pairs(rows));init=0)
function masktext(mask, labels)
    words=[labels[i] for i in eachindex(labels) if !iszero(mask & bit(i))]
    return isempty(words) ? "{}" : "{" * join(words,",") * "}"
end
qtxt(a::Rational) = denominator(a)==1 ? string(numerator(a)) : "$(numerator(a))/$(denominator(a))"
const PLABELS=["A0","A1","B0","B1","G0","G1"] # A=alpha1, B=beta1, G=gamma1; 0=beta2 and 1=alpha2
function pbit(level,j)
    return bit(2level-1+j)
end
pbits(entries...) = sum(pbit(l,j) for (l,j) in entries)
function main_mask(k,i)
    j=3-i
    pattern = (
        [(i,1),(3,0)],
        [(i,0),(i,1),(3,0)],
        [(i,0),(3,0)],
        [(i,0),(i,1),(j,1),(3,0)],
        [(i,0),(j,1),(3,0)],
        [(1,1),(2,1),(3,0)],
        [(i,1),(3,1)],
        [(i,0),(i,1),(3,1)],
        [(i,0),(3,1)],
        [(i,0),(i,1),(j,0),(3,1)],
        [(i,0),(j,1),(3,1)],
        [(1,0),(2,0),(3,1)],
        [(i,1),(3,0),(3,1)],
        [(i,0),(3,0),(3,1)],
        [(i,0),(j,1),(3,0),(3,1)]
    )[k]
    return pbits(pattern...)
end
const MAIN = [(k,i,main_mask(k,i)) for k in 1:15 for i in (k in (6,12) ? (1,) : (1,2))]
# Direct transcription of the scalar and matrix predicates of Theorem 2.7.
# a1=a2=1, cubic levels U,V,G; second levels 0,d. The target is l,h.
function printed_27(k,i,U,V,G,d,l,h)
    x=(i==1 ? U : V)-G; y=(i==1 ? V : U)-G
    c1=U+V-2G+2G-l-h
    c2=d+2G-l-h
    c3=-(U-G)*(V-G)
    c4=(G-l)*(G-h)
    z=(
        c1*x+c2*d+c3+2x*d==0 && c4==0,
        c2==-2x && c3==-c1*x && c4==0,
        c3==-c1*x && c4==0,
        c1==-2d && c2==-2x && c3==2x*d && c4==0,
        c1*x+c3==0 && c2*d+c1*y+2y*d+c3==0 && c4==0,
        c1==-2d && c3==-c2*d && c4==0,
        c1*x+c3+2x*d==0 && c2*d+c4==0,
        c2==-2x && c3==-x*(c1+2d) && c4==2x*d,
        c1*x+c3==c2*d==-c4,
        c1==0 && c2==-2x && c3==-2x*d==-c4,
        c1*x+c3+c4==0 && c2*d+c4==0 && c1*y+2y*d+c3==0,
        c1==0 && c2*d==c3==-c4,
        c1*x+c3+2x*d==0 && c2==0 && c4==0,
        c1*x+c3==0 && c2==0 && c4==0,
        c1*y+2y*d+c3==0 && c2==0 && c4==0 && c3+c1*x==0
    )[k]
    M=0
    for (v,p) in enumerate((U,V,G)), e in 0:1
        b1=p-G;b2=e*d;p1=Int(v!=3)
        m=(
            b1==x*p1 && b2==d*p1,
            b1==x*p1 && b1*b2==x*b2,
            b1==x*p1 && b2==0,
            b1*b2+x*(d*p1-b2)==d*b1,
            d*b1+(x-y)*b2==x*d*p1 && b1*b2==y*b2,
            b2==d*p1,
            b1==x*p1 && b2==d,
            b1==x*p1 && b1*b2+x*(d-b2-d*p1)==0,
            b1==x*p1 && b2+d*(p1-1)==0,
            b1*b2+x*(d-b2-d*p1)==0,
            (x-y)*(b2-d)+d*(b1-y*p1)==0 && (x-y)*b1*b2+y*d*(b1-x*p1)==0,
            b2+d*(p1-1)==0,
            b1==x*p1 && b1*b2==x*d*p1,
            b1==x*p1 && b1*b2==0,
            (x-y)*b1*b2+y*d*(b1-x*p1)==0
        )[k]
        m && (M |= pbit(v,e))
    end
    return z,M
end
# The same matrices can have different prescribed annihilating triples.
# Normalize the second matrix by subtracting its beta root and shift all
# first-input levels by that root, keeping the two actual output values fixed.
function check_unused_roots()
    rows = Vector{Vector{String}}()
    permutations = [(i,j,k) for i in 1:3 for j in 1:3 for k in 1:3 if length(Set((i,j,k)))==3]
    for triple in ((1,2,4),(4,3,5)), P in permutations
        ordered = ntuple(i->triple[P[i]],3)
        active = only(findall(==(4),ordered))
        actual = pbit(active,0) | pbit(active,1)
        for (alpha,beta) in ((1,0),(0,1)), (l,h) in ((4,5),(5,4))
            U,V,G = ordered .+ beta
            hits = String[]
            for (k,i,M) in MAIN
                scalar,allowed = printed_27(k,i,U,V,G,alpha-beta,l,h)
                @assert allowed==M
                scalar && submask(actual,allowed) && push!(hits,"a$k.$i")
            end
            if triple==(1,2,4)
                @assert isempty(hits)
            elseif ordered==(4,3,5) && alpha==1
                @assert "a2.1" in hits
            end
            push!(rows,[join(ordered,","),"$alpha,$beta","$l,$h",join(hits,",")])
        end
    end
    write_tsv("unused_root_examples.tsv",["ordered_cubic_roots","ordered_quadratic_roots","target_roots","accepted_orientations"],rows)
end

function parametric()
    pushcase("Theorem 2.1","3374–3375","commuting cubic/quadratic; distinct input roots","P1 projects onto A and B. On its image B1 has levels u=alpha1-gamma1 or v=beta1-gamma1; B2 has d=alpha2-beta2 or 0 on both summands.","equivalent","Joint diagonal sectors, grouped by G versus A/B.")
    pushcase("Theorem 2.2","3376","same","On the A/B block, Z1 selects A and M1 selects column 1. On the G block M2 selects column 1.","equivalent","The three binary row indicators give (2.10)–(2.11).")
    pushcase("Corollary 2.3","3377","same; a1*a2 != 0","R subset H, where H contains precisely levels ij with q(a1*lambda_i+a2*mu_j)=0.","equivalent","Eq. (2.18) tests A/B rows; (2.19) tests G rows. Empty blocks contribute no equation.")
    for (tag,m) in [("i",16),("ii",32),("iii",48)]
        pushcase("Theorem 2.4 ($tag)","3377","nonempty gamma eigenspace","Actual G support = "*masktext(m,PLABELS)*"; all occupied rows belong to H.","equivalent on stated block","Together the three rows exhaust nonempty G supports; empty G has tautological (2.19).")
    end
    pushcase("Theorem 2.4, empty G block","3377","ker(P1)=0","R has no G levels. Eq. (2.19) acts on a zero-dimensional vector space and imposes no scalar equation.","verified empty-block boundary","For the example with cubic roots (1,2,4) and target {1,3}, both q(4) and q(5) are nonzero.")
    upper=Dict("a"=>8,"b"=>12,"c"=>4,"d"=>1,"e"=>5,"f"=>9,"g"=>13,
               "h"=>2,"k"=>3,"l"=>6,"m"=>10,"n"=>11,"p"=>7,"r"=>14)
    @assert sort(collect(values(upper)))==collect(1:14)
    for th in (5,6), tag in ["a","b","c","d","e","f","g","h","k","l","m","n","p","r"]
        pg = th==5 ? (tag=="a" ? "3377" : "3378") : (tag in ("n","p","r") ? "3381" : "3380")
        pushcase("Theorem 2.$th ($tag)",pg,"nonempty A/B block; displayed blocks in a common basis",
                 "Actual upper support = "*masktext(upper[tag],PLABELS)*"; all occupied rows belong to H.",
                 "equivalent on stated block","The 14 proper nonempty subsets are listed twice, in Thms 2.5 and 2.6; all four are impossible by the nonzero mixed difference.")
    end
    for th in (5,6)
        pushcase("Theorem 2.$th, empty A/B block",th==5 ? "3377–3378" : "3380–3381","im(P1)=0","R has no A/B levels. Eq. (2.18) imposes no scalar equation.","verified empty-block boundary","For A1=4I, A2=diag(0,1), roots (1,2,4),(1,0), target {4,5}, no A/B row belongs to H.")
        pushcase("Theorem 2.$th, simultaneous block convention",th==5 ? "3377–3379" : "3380–3382","two nonconstant reduced idempotents","Interpret the displayed blocks of Z1,M1 in one common basis; six items depend on their alignment: f,g,l,n,p,r.","notation qualification","For (f), X=diag(1,3,4), Y=diag(1,0,0), target {1,4}, a=(1,1). Z1=M1=diag(1,0) have the prescribed separate similarities but do not satisfy the claimed upper-row equation.")
    end
    for (k,i,M) in MAIN
        suffix=k in (6,12) ? "" : "; i=$i"
        pg=k<=3 ? "3382" : k<=13 ? "3383" : "3384"
        pushcase("Theorem 2.7 (a$k$suffix)",pg,"fixed labelled roots; nonzero coefficients","R subset M subset H, M="*masktext(M,PLABELS)*".","sufficient; exact within paired occupied blocks","The condition on B1,B2 means R subset M; scalar equations mean M subset H. Two choices of i use different masks.")
    end
    for target in ((0,1),(0,0))
        masks=Set{Int}()
        ns=0
        # For two distinct targets normalize to 0,1. For a repeated target normalize to 0.
        # d != 0; critical origins are t or t-d, t in target, and their coincidence pattern changes only at +1,-1.
        for d in (target==(0,1) ? (-1,1,2) : (1,))
            candidates=unique(vcat(collect(target),[t-d for t in target],[10,11,12]))
            for U in candidates,V in candidates,G in candidates
                length(unique((U,V,G)))==3 || continue
                H=sum((p+e*d in target ? pbit(v,e) : 0 for (v,p) in enumerate((U,V,G)) for e in 0:1);init=0)
                push!(masks,H);ns+=1
                allrows=[Q[p,e*d] for p in (U,V,G) for e in 0:1]
                keep=findall(r->any(!iszero,r),allrows)
                reduced=sum((iszero(H & bit(k)) ? 0 : bit(m) for (m,k) in pairs(keep));init=0)
                pattern=BC.PatternProblem(allrows[keep],unique(Q[target...]),[1,2],2,Matrix{UInt64}[],UInt64[])
                @assert UInt64(reduced) in BC.coefficient_masks(pattern)
                @assert all(k->!all(iszero,allrows[k]) || !iszero(H&bit(k)),eachindex(allrows))
                for (k,i,M) in MAIN
                    z,actual=printed_27(k,i,U,V,G,d,target...)
                    @assert actual==M
                    @assert z==submask(M,H)
                end
            end
        end
        tested=0;missed=0;interiormissed=0;upperempty=0;lowerempty=0;falseaccept=0
        for H in sort(collect(masks))
            for R in 1:63
                literature=any(submask(R,M)&&submask(M,H) for (_,_,M) in MAIN)
                algorithm=submask(R,H)
                if literature && !algorithm
                    falseaccept+=1
                elseif algorithm
                    tested+=1
                    if !literature
                        missed+=1
                        if iszero(R & 15)
                            upperempty+=1
                        elseif iszero(R & 48)
                            lowerempty+=1
                        else
                            interiormissed+=1
                        end
                    end
                end
                if algorithm
                    locs=join(["a$k$(k in (6,12) ? "" : ".$i")" for (k,i,M) in MAIN if submask(R,M)&&submask(M,H)],",")
                    push!(paramrows,string.([target==(0,1) ? "distinct" : "repeated",masktext(H,PLABELS),masktext(R,PLABELS),isempty(locs) ? "NONE" : locs]))
                end
            end
        end
        @assert falseaccept==0 && interiormissed==0
        push!(checks,string.(["2.7",target,ns,length(masks),tested,missed,interiormissed,upperempty,lowerempty,falseaccept]))
    end
    # Recheck two witnesses against the scalar polynomials and all 28 orientations.
    for (H,U,V,G,d,l,h) in ((pbits((1,0),(2,1)),1,2,4,1,1,3),(pbits((3,0),(3,1)),1,2,4,1,4,5))
        actual=sum((p+e*d in (l,h) ? pbit(v,e) : 0 for (v,p) in enumerate((U,V,G)) for e in 0:1);init=0)
        @assert actual==H
        @assert all(M->!(submask(H,M[3]) && printed_27(M[1],M[2],U,V,G,d,l,h)[1]),MAIN)
    end
    pushcase("Theorem 2.7, unlisted boundary","3382–3384","ker(P1)=0 or im(P1)=0","For any actual R the full condition is R subset H. Without G rows, retain only the A/B tests; without A/B rows retain only the G tests.","verified omission for fixed root labels","A1=diag(1,2), A2=diag(0,1), roots (1,2,4),(1,0), target {1,3}, a=(1,1). q(4)=3 and q(5)=8. With A1=4I, A2=diag(0,1), target {4,5}, only the two G rows belong to H; all orders of these roots fail. Change the unused roots to 3 and 5: the ordering (4,3,5),(1,0) satisfies (a2), i=1; see unused_root_examples.tsv.")
end

include("r19_characteristics.jl")
include("r19_specializations.jl")
parametric()
check_unused_roots()
corollaries()
write_tsv("support_characteristics.tsv",["result","actual_R","labelled_closure_without_common_zero","canonical_characteristic_ID","orbit_representative","coefficient_set_on_R_nonzero_coefficients"],support_rows)
write_tsv("cases.tsv",["source","locator","page","scope","characteristic","status","evidence"],case_rows)
write_tsv("parameter_profiles.tsv",["target","allowed_H","actual_R","printed_2.7_items"],paramrows)
write_tsv("exception_cells.tsv",["corollary","cell","a1_representative","a2_representative","actual_R","result","accepted_by"],coverage)
metrics=Vector{Vector{String}}()
for r in checks
    if endswith(r[1],"statistics")
        for i in 2:2:8
            isempty(r[i]) || push!(metrics,[first(split(r[1])),r[i],r[i+1]])
        end
    elseif endswith(r[1],"canonical")
        for i in (2,4);push!(metrics,[first(split(r[1])),r[i],r[i+1]]);end
    else
        names=["normalized configurations","coefficient-mask types","valid support / coefficient-cell incidences","false negatives","false negatives on mixed blocks or rank-two support","false negatives with empty A/B block","false negatives with empty G block","false positives"]
        for (k,label) in pairs(names)
            isempty(r[k+2]) || push!(metrics,[r[1]*" "*r[2],label,r[k+2]])
        end
    end
end
write_tsv("checks.tsv",["source_result","unit","value"],metrics)
println("Wrote ",length(case_rows)," clause rows, ",length(paramrows)," parametric incidence pairs and ",length(coverage)," signed exception cells.")

