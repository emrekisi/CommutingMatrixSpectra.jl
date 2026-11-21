# Author's 2021 Thm 7, p.318. Run Julia --project=. ks2021_involutions.jl OUTDIR
using CommutingMatrixSpectra
using CommutingMatrixSpectra.TripotentLC: combinations_
const Q=Rational{Int}
const V=[[1,a,b,c] for a in (1,-1) for b in (1,-1) for c in (1,-1)]
const T=(-1,0,1)
const ID=collect(1:4)
const PERMS=[collect(k) for k in Iterators.product(ntuple(_->1:4,4)...) if length(unique(k))==4]
const SIGNS=[collect(s) for s in Iterators.product(ntuple(_->(-1,1),4)...)]
const RANKS=1:4
const PLUS=ones(Int,4)
const A=[reshape([1,1,1,1],1,4),[1 0 0 0;0 1 1 1],[1 1 0 0;0 0 1 1],
         [1 1 0 0;0 0 1 0;0 0 0 1],[1 0 0 1;0 1 0 1;0 0 1 1],
         [1 1 0 0;0 0 1 0;0 0 0 1], [Int(i==j) for i in 1:4,j in 1:4],
         [Int(i==j) for i in 1:4,j in 1:4],[Int(i==j) for i in 1:4,j in 1:4]]
const half=1//2
const rhs=[[[0],[1]],
 [[1,0],[half,half],[half,-half]],
 [[1,0],[0,1],[half,half],[half,-half],[0,0]],
 [[-1,1,1],[-half,half,1],[-half,1,half],[0,half,half],[0,half,-half],[-1,half,half]],
 [[1,0,0],[0,1,0],[half,half,0],[0,0,1],[-1,1,1],[-half,half,1],[half,0,half],[-half,1,half],
  [0,half,half],[-half,0,half],[0,half,-half],[-1,half,half],[half,-half,0],[0,0,0]],
 [[0,half,half],[0,half,-half]],
 [[-2,1,1,1],[-3//2,half,1,1],[-3//2,1,half,1],[-1,half,half,1],[-3//2,1,1,half],
  [-1,half,1,half],[-1,1,half,half],[-half,half,half,half],[half,half,-half,-half],
  [half,-half,half,-half],[-half,half,half,-half],[-3//2,half,half,half]],
 [[-half,-half,1,1],[half,-1,half,1],[-1,half,1,half],[half,-half,half,half],
  [-half,half,half,half],[half,half,-half,-half],[-1,1,half,-half],[-half,half,half,-half]],
 [v.//4 for v in [[2,2,2,-2],[3,1,1,-1],[2,2,-2,2],[1,3,-1,1],[3,1,-1,1],[1,3,1,-1],
  [2,-2,2,2],[1,-1,3,1],[-2,2,2,2],[-1,1,1,3],[1,-1,1,3],[-1,1,3,1],[3,-1,1,1],
  [1,1,3,-1],[1,1,-1,3],[-1,3,1,1],[1,1,1,1],[1,1,1,-3],[1,1,-3,1],[1,1,-1,-1],
  [1,-3,1,1],[-3,1,1,1],[1,-1,1,-1],[1,-1,-1,1]]]]
function eqrow(k,x)
    a,b,c,d=x
    k==1 && return a==b==c==d
    k==2 && return b==c==d
    k==3 && return a==b && c==d
    k in (4,6) && return a==b
    k==5 && return a+b+c==d
    k==7 && return -4a+3b+3c+3d-2a*b*c-2a*b*d-2a*c*d+b*c*d==0
    k==8 && return -6a-6b+9c+9d+3a*b*c+3a*b*d-6a*c*d-6b*c*d==0
    a+b+c-d+a*b*c-a*b*d-a*c*d-b*c*d==0
end
mask(P)=sum((1<<(i-1) for i in eachindex(V) if P(i));init=0)
subset(a,b)=a&b==a
struct Flat
    key::Tuple
    origin::Vector{Q}
    directions::Vector{Vector{Q}}
    good::Int
    mat::Matrix{Q}
end
const flats=Flat[]; const ids=Dict{Tuple,Int}()
function flat(A,b)
    Z=Q.(hcat(A,b));r=0;piv=Int[]
    for j in 1:4
        k=findfirst(i->!iszero(Z[i,j]),r+1:size(Z,1))
        isnothing(k)&&continue
        k+=r;r+=1;Z[r,:],Z[k,:]=copy(Z[k,:]),copy(Z[r,:])
        Z[r,:]./=Z[r,j]
        for i in axes(Z,1)
            i!=r && !iszero(Z[i,j]) && (Z[i,:].-=Z[i,j].*Z[r,:])
        end
        push!(piv,j)
    end
    any(i->!iszero(Z[i,end]),r+1:size(Z,1)) && return 0
    M=Z[1:r,:]
    key=(r,Tuple(M))
    haskey(ids,key) && return ids[key]
    x=zeros(Q,4);x[piv]=M[:,5]
    dirs=Vector{Q}[]
    for j in setdiff(ID,piv)
       d=zeros(Q,4);d[j]=1;d[piv]=-M[:,j];push!(dirs,d)
    end
    any(i->iszero(x[i]) && all(d->iszero(d[i]),dirs),ID) && return 0
    g=mask(i->all(d->sum(d.*V[i])==0,dirs) && sum(x.*V[i]) in T)
    push!(flats,Flat(key,x,dirs,g,M));ids[key]=length(flats)
end
function containsflat(F,G)
    F.key[1]>G.key[1] && return false
    if F.key[1]==G.key[1];return F.key==G.key;end
    for i in axes(F.mat,1)
       sum(F.mat[i,j]*G.origin[j] for j in ID)==F.mat[i,5] || return false
       all(d->sum(F.mat[i,j]*d[j] for j in ID)==0,G.directions) || return false
    end
    true
end
fmt(x::Rational)=denominator(x)==1 ? string(numerator(x)) : string(numerator(x),"/",denominator(x))
fmtv(v)=join(fmt.(v),",")
eqs(F)=join([fmtv(F.mat[i,1:4])*"="*fmt(F.mat[i,5]) for i in axes(F.mat,1)],";")
function truths()
    D=Dict{Int,Vector{Int}}()
    for S in 1:255
        inds=findall(i->!iszero(S&(1<<(i-1))),1:8)
        best=Int[]
        for r in min(4,length(inds)):-1:1
            for I in combinations_(inds,r)
                B=reduce(vcat,permutedims(V[i]) for i in I)
                if any(J->!iszero(CommutingMatrixSpectra.BasisCounts.minor_det(B[:,J])),combinations_(ID,r))
                    best=I;break
                end
            end
            isempty(best)||break
        end
        B=reduce(vcat,permutedims(V[i]) for i in best)
        found=Int[]
        for y in Iterators.product(ntuple(_->T,length(best))...)
            h=flat(B,collect(y));h>0 && subset(S,flats[h].good) && push!(found,h)
        end
        D[S]=found
    end
    D
end
function orientations(k,mode)
    modesigned=mode in (:relabeled,:relabeled_strict,:all_sym)
    if k==1 || (k==5 && mode!=:all_sym) || (k==9 && !modesigned)
        P=[ID]
    else
        P=filter(PERMS) do p
            k==2 && return p[2]<p[3] && p[2]<p[4]
            k==3 && return p[1]<p[2] && p[3]<p[4]
            k in (4,6) && return p[1]<p[2]
            true
        end
    end
    signed=filter(SIGNS) do s
        k==2 && return s[1]==s[2]==1
        k==3 && return s[1]==s[3]==1
        k==5 && return s[4]==1
        k==6 && return s[1]==1
        k==9 && !modesigned && return s[1]==s[2]==s[3]==1
        true
    end
    Iterators.product(P,signed)
end
function domains(k,p,s,mode)
    strict=mode in (:literal_strict,:relabeled_strict)
    vv=[s.*r[p] for r in V]
    polyrows=(k==8 && mode in (:literal,:literal_strict)) ? V : vv
    maxmask=mask(i->eqrow(k,polyrows[i]))
    pairs=k in (2,3) ? [(k==2 ? (1,2) : (2,3))] :
        k in (4,6) ? (strict ? [(2,3),(3,4),(2,4)] : [(2,3),(3,4)]) : Tuple{Int,Int}[]
    diff=[mask(i->vv[i][a]!=vv[i][b]) for (a,b) in pairs]
    if strict
        append!(diff,[mask(i->vv[i][a]!=-vv[i][b]) for (a,b) in pairs])
    end
    BitSet(S for S in 1:255 if subset(S,maxmask) && all(d->S&d!=0,diff))
end
function source_sets(mode)
    groups=[Dict{Int,BitSet}() for i in 1:9]
    for k in 1:9
        for (p,s) in orientations(k,mode)
            domain=domains(k,p,s,mode);isempty(domain)&&continue
            B=zeros(Int,size(A[k]));scopy=copy(s)
            if k==6;scopy[3]=scopy[4]=1;end
            for j in ID;B[:,p[j]]=scopy[j]*A[k][:,j];end
            for y in rhs[k],a in (1,-1)
                id=flat(B,a.*y)
                id==0 && continue
                union!(get!(() -> BitSet(),groups[k],id),domain)
            end
        end
    end
    groups
end

function fmtbits(n)
    join((join([x==1 ? "+" : "-" for x in V[i]]) for i in 1:8 if n&(1<<(i-1))!=0),",")
end
function directlabels(S,c,mode)
    res=Int[]
    for k in 1:9
        for (p,s) in orientations(k,mode)
            S in domains(k,p,s,mode)||continue
            sc=copy(s); k==6 && (sc[3]=sc[4]=1)
            eff=A[k]*(sc.*c[p])
            if any(y->y==eff || -y==eff,rhs[k])
                push!(res,k);break
            end
        end
    end
    res
end
function supplementary(dir,D)
    open(joinpath(dir,"th7_fixed_options.tsv"),"w") do io
        println(io,"clause\tprinted_option_id\tprinted_rhs_up_to_sign\tmatrix_support_hex\tcommon_valid_submask_for_option_hex\twitness_rows_generic_fail\tfull_support_valid\tcanonical_true_components_covered_by_signed_option")
        for k in 1:9
            S=mask(i->eqrow(k,V[i])); masks=Int[];matched=Set{Int}()
            for (j,y) in enumerate(rhs[k])
                f=flat(A[k],y); @assert f>0
                g=flat(A[k],-y)
                h=S&flats[f].good;push!(masks,h)
                ids=[t for t in D[S] if containsflat(flats[f],flats[t])||containsflat(flats[g],flats[t])]
                union!(matched,ids)
                println(io,join(("e$k",j,fmtv(Q.(y)),string(S;base=16),string(h;base=16),
                                    fmtbits(S&~h),S==h,length(ids)),'\t'))
            end
            println("e$k canonical: printed common acceptable submask ",string(reduce(&,masks);base=16),
                    "/",string(S;base=16),"; full-S true family coverage by all listed ± options ",length(matched),"/",length(D[S]))
        end
    end
    # Use a separate path (raw source inequalities, matrix tests and coefficient
    # values) to test all clauses at explicit points, irrespective of flat counts.
    tests=[("e4-suff",0x0f,Q[-1//2,-1//2,1,1],false,4),
           ("e5-suff",0x94,Q[-3,-1,-1,2],false,5),
           ("e5-necessity-fixed",0x94,Q[-3,-3,-3,4],true,0),
           ("e8-suff",0x67,Q[1//2,-1,1//2,1],false,8),
           ("e9-suff",0xfd,Q[3//4,1//4,1//4,-1//4],false,9)]
    open(joinpath(dir,"th7_witnesses.tsv"),"w") do io
        println(io,"witness\treading\tsupport_hex\toccupied_signed_rows\tcoefficients\trow_images\tis_tripotent\tprinted_matches")
        for (name,S,c,expected,k) in tests
            vals=[sum(V[i].*c) for i in eachindex(V) if S&(1<<(i-1))!=0]
            real=all(in(T),vals); @assert real==expected
            for mode in (:literal,:relabeled,:literal_strict,:relabeled_strict,:all_sym)
                labels=directlabels(S,c,mode)
                @assert k>0 ? k in labels : (mode==:all_sym ? 5 in labels : isempty(labels))
                println(io,join((name,mode,string(S;base=16),fmtbits(S),fmtv(c),fmtv(vals),real,join(labels,",")),'\t'))
            end
        end
    end
end


function quarter_grid_check(D)
    # With entries ±1, a nonzero 4-by-4 determinant is ±8 or ±16
    # (subtract the first row from the other three; Hadamard bound 16).
    # Each signed 3-by-3 minor is a multiple of 4 and has magnitude ≤4.
    # For a ternary right-hand side Cramer's numerator is a multiple of 4
    # of magnitude ≤16. Hence the bounded quarter grid contains every point.
    rankfour=Set(S for (S,ids) in D if !isempty(ids) && flats[first(ids)].key[1]==4)
    seen=Dict(S=>Set{NTuple{4,Q}}() for S in rankfour)
    grid=[i//4 for i in -8:8 if !iszero(i)]
    for c in Iterators.product(grid,grid,grid,grid)
        good=mask(i->sum(c[j]*V[i][j] for j in ID) in T)
        count_ones(good)<4&&continue
        S=good
        while S>0
            haskey(seen,S) && push!(seen[S],c)
            S=(S-1)&good
        end
    end
    for (S,pts) in seen
        @assert pts==Set(Tuple(flats[i].origin) for i in D[S])
    end
    @assert sum(length,values(seen))==1808
    @assert count(!isempty,values(D))==254
    println("Independent quarter-grid check: all 1,808 full-rank support/point incidences agree; 254 nonempty supports are feasible.")
end

function main(dir)
    mkpath(dir); D=truths()
    supplementary(dir,D)
    quarter_grid_check(D)
    open(joinpath(dir,"th7_clauses.tsv"),"w") do summary
      open(joinpath(dir,"th7_solutions.tsv"),"w") do details
        println(summary,"reading\tclause\tadmitted_support_flat_pairs\tvalid_everywhere\tcontains_spurious_values\ttrue_flats_fully_covered\ttrue_flats_total\ttrue_flats_uncovered")
        println(details,"reading\tsupport_hex\trank\tbasis_equations\tcontained_in_source_clauses")
        for mode in (:literal,:relabeled,:literal_strict,:relabeled_strict,:all_sym)
           groups=source_sets(mode);sourced=unique(vcat([collect(keys(m)) for m in groups]...))
           gset=unique(vcat(collect(values(D))...))
           containers=Dict(g=>[f for f in sourced if containsflat(flats[f],flats[g])] for g in gset)
           coverage=zeros(Int,10);total=sum(length,values(D));badcount=0
           for S in 1:255, g in D[S]
              ks=[i for i in 1:9 if any(f->haskey(groups[i],f)&&S in groups[i][f],containers[g])]
              for k in ks;coverage[k]+=1;end
              isempty(ks)||(coverage[10]+=1)
              println(details,join((mode,string(S;base=16),flats[g].key[1],eqs(flats[g]),isempty(ks) ? "UNCOVERED" : join(ks,",")),'\t'))
           end
           for k in 1:9
              num=sum(length,values(groups[k]))
              valid=sum(count(S->subset(S,flats[f].good),ds) for (f,ds) in groups[k])
              badcount+=num-valid
              println(summary,join((mode,"e$k",num,valid,num-valid,coverage[k],total,total-coverage[k]),'\t'))
           end
           println(summary,join((mode,"union","NA","NA","NA",coverage[10],total,total-coverage[10]),'\t'))
           println(mode," true components ",coverage[10],"/",total,"; spurious clause incidences ",badcount)
        end
      end
    end
end
main(isempty(ARGS) ? @__DIR__() : abspath(ARGS[1]))
