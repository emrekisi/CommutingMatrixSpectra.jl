# Reproduce the two- and three-summand clause comparisons. No third-party packages.
# julia --project=/path/to/CommutingMatrixSpectra.jl tripotent_sources.jl OUTPUT_DIR
using CommutingMatrixSpectra
const BC = CommutingMatrixSpectra.BasisCounts
const Q = Rational{Int}
const D = (-1,0,1)
const H = 1//2
const Q4 = 1//4
const OUT = isempty(ARGS) ? pwd() : abspath(only(ARGS))
mkpath(OUT)
const details = Vector{Vector{String}}()
const counts = Dict{Tuple{String,String},Int}()
const summaries = Vector{Vector{String}}()
const records = Vector{Vector{String}}()
const digits2 = [(x,y) for x in D for y in D if (x,y)!=(0,0)]
const digits3 = [(1,y,z) for y in (-1,1) for z in D]
lin(r,c)=sum(r[i]*c[i] for i in eachindex(r))
num(x::Rational) = denominator(x)==1 ? string(numerator(x)) : string(numerator(x),"/",denominator(x))
num(x::Integer)=string(x)
fmt(v)=join(num.(v),",")
sid(mask,n)=string(mask,base=16,pad=cld(n,4))
function record(id,ref,page,scope,char,status,evidence)
    push!(records, [id,ref,page,scope,char,status,evidence])
end
function incidence(family,branch,mask,flat,judgement,unit)
    key=(family,branch)
    counts[key]=get(counts,key,0)+1
    push!(details,[family,branch,mask,flat,judgement,unit])
end
function write_table(n,header,rows)
    open(joinpath(OUT,n),"w") do io
        println(io,join(header,'\t'))
        foreach(r->println(io,join(r,'\t')),rows)
    end
end
# A canonical RREF system for a coefficient affine flat, restricted to nonzero coordinates.
function canonical(eqs, n)
    a = zeros(Q,length(eqs),n+1)
    for (i,r) in enumerate(eqs); a[i,:] .= r; end
    pivot=1
    for j in 1:n
        k=findfirst(i->!iszero(a[i,j]),pivot:size(a,1))
        isnothing(k) && continue
        k+=pivot-1
        a[pivot,:],a[k,:]=copy(a[k,:]),copy(a[pivot,:])
        a[pivot,:] ./= a[pivot,j]
        for i in axes(a,1)
            i==pivot && continue
            a[i,:] .-= a[i,j].*a[pivot,:]
        end
        pivot+=1
    end
    any(!iszero,a[pivot:end,end]) && return nothing
    for i in 1:pivot-1
        count(!iszero,a[i,1:n])==1 && iszero(a[i,end]) && return nothing
    end
    Tuple(Tuple(a[i,:]) for i in 1:pivot-1)
end
subsetflat(f,g,n)=canonical([f...;g...],n)==f
fmtflat(f)=join([join(num.(r[1:end-1]),",")*"="*num(r[end]) for r in f],";")
eq(r,b)=tuple(r...,b)
# Assign targets to a row basis; test each remaining row by the package's Cramer forms.
function direct(rows, target)
    n=length(first(rows)); ids=Int[]; info=nothing
    for i in eachindex(rows)
        b=[ids;i]; length(b)>n && break
        mat=[rows[h][j] for h in b,j in 1:n]
        trials=CommutingMatrixSpectra.TripotentLC.combinations_(collect(1:n),length(b))
        attempt=BC.row_forms(mat,collect.(rows),trials)
        if !isnothing(attempt); ids=b; info=attempt; end
    end
    flats=Set{Tuple}()
    for vals in Iterators.product(ntuple(_->target,length(ids))...)
        all(w->BC.bilinear(w,vals) in info.den .*target, info.forms) || continue
        f=canonical([eq(rows[i],b) for (i,b) in zip(ids,vals)],n)
        isnothing(f) || push!(flats,f)
    end
    flats
end
const PAIRS = Dict(
 'a'=>[(1,-1),(-1,1)],'b'=>[(1,-2),(-1,2)],'c'=>[(2,-1),(-2,1)],
 'd'=>[(1,1),(-1,-1)],'e'=>[(1,2),(-1,-2)],'f'=>[(2,1),(-2,-1)],
 'g'=>[(a*H,b*H) for a in (-1,1) for b in (-1,1)])
const PAIRMAP = Dict('a'=>'g','b'=>'a','c'=>'d','d'=>'b','e'=>'e','f'=>'c','g'=>'f')
const IDEM = Dict('a'=>PAIRS['g'],'b'=>[PAIRS['a'];PAIRS['d']],
                  'c'=>[PAIRS['b'];PAIRS['e']],'d'=>[PAIRS['c'];PAIRS['f']])
function tripcondition(k,x,y)
    k=='a' && return x*x*y==x*y*y
    k=='b' && return x*x*y==y==x*y*y
    k=='c' && return x*x*y==x==x*y*y
    k=='d' && return x*x*y== -x*y*y
    k=='e' && return x*x*y==y== -x*y*y
    k=='f' && return x*x*y== -x== -x*y*y
    x*x==y*y
end
function idemcondition(k,c,x,y)
    a,b=c
    k=='a' && return 2a*x+2b*y-4a*b*x*y==x*x==y*y
    k=='b' && return a*x+b*y-2a*b*x*y==x*x+y*y
    k=='c' && return a*x+b*y==x*x
    a*x+b*y==y*y
end
const FAM = Dict("04T"=>"R04 Theorem","04A"=>"R04 Corollary 1(a)","04B"=>"R04 Corollary 1(b)",
    "04C"=>"R04 Corollary 1(c)","04I"=>"R04 Corollary 2","10T"=>"R10 Theorem 2.1",
    "10I"=>"R10 Theorem 2.2","10ET"=>"R10 Corollary 2.1","10EI"=>"R10 Corollary 2.2",
    "12L"=>"R12 Lemma 2.1")
function pair_clauses(kind,rs)
    d=Dict{String,Any}()
    isall(p)=all(r->p(r...),rs)
    if kind in ("04T","10T","10ET","12L")
        for l in 'a':'g'
            k=kind in ("10T","10ET") ? PAIRMAP[l] : l
            isall((x,y)->tripcondition(k,x,y)) && (d[string(l)]=PAIRS[k])
        end
    elseif kind in ("10I","10EI")
        for l in 'a':'d'
            kind=="10EI" && l>'b' && continue
            d[string(l)]=[c for c in IDEM[l] if isall((x,y)->idemcondition(l,c,x,y))]
        end
    elseif kind=="04A"
        d["a"]=[PAIRS['a'];PAIRS['d']]
    elseif kind in ("04B","04C")
        b=kind=="04B"
        f1=b ? 'b' : 'c'; f2=b ? 'e' : 'f'
        isall((x,y)->(b ? y : x) in (0,1)) && (d["positive"]=[PAIRS['a'];PAIRS[f1]])
        isall((x,y)->(b ? y : x) in (0,-1)) && (d["negative"]=[PAIRS['d'];PAIRS[f2]])
        isall((x,y)->(b ? x==y*y : y==x*x)) && (d["square"]=PAIRS['g'])
    else
        d["a"]=PAIRS['a']
        isall((x,y)->x*y==y) && (d["b"]=PAIRS['b'])
        isall((x,y)->x*y==x) && (d["c"]=PAIRS['c'])
        isall((x,y)->x*y==0) && (d["d"]=PAIRS['d'])
    end
    d
end
function pairs_audit()
    for kind in sort(collect(keys(FAM)))
        ns=0; feasible=0; incid=0; universe=Set{Tuple}()
        for mask in 1:255
            rs=[r for (j,r) in enumerate(digits2) if !iszero(mask & (1<<(j-1)))]
            any(r->r[1]!=0,rs) && any(r->r[2]!=0,rs) || continue
            any(r->r[1]!=r[2],rs) && any(r->r[1]!=-r[2],rs) || continue
            kind=="04A" && !all(r->prod(r)==0,rs) && continue
            kind=="04B" && !all(r->prod(r)==r[2],rs) && continue
            kind=="04C" && !all(r->prod(r)==r[1],rs) && continue
            kind=="04I" && !all(r->all(x->x in (0,1),r),rs) && continue
            if kind in ("10ET","10EI")
                all(i->all(z->any(r->r[i]==z,rs),(-1,1)),1:2) || continue
            end
            target=kind in ("10I","10EI") ? (0,1) : D
            direct_pairs=Set(tuple((r[end] for r in f)...) for f in direct(rs,target))
            local_list=Set{Tuple}()
            for (label,cs) in pair_clauses(kind,rs), c in cs
                if kind=="10ET" && first(label) in 'd':'g'
                    @assert all(z->any(r->lin(r,c)==z,rs),(-1,1))
                end
                @assert c in direct_pairs
                push!(local_list,c)
                incidence(kind,label,sid(mask,8),fmt(c),"matched","point")
            end
            @assert direct_pairs==local_list
            union!(universe,direct_pairs)
            ns+=1; feasible+=!isempty(direct_pairs); incid+=length(direct_pairs)
        end
        push!(summaries,[kind,FAM[kind],string(ns),string(feasible),string(incid),
                         string(length(universe)),"0","0","actual oriented support and coefficient pair"])
    end
end

const THREE = ["12V","12S"]
const AX=[ntuple(j->Int(i==j),3) for i in 1:3]
const TRIPLETS=[(i,j,k) for i in 1:3 for j in 1:3 for k in 1:3 if length(Set((i,j,k)))==3]
pm3(ts)=unique(vcat(ts,[Tuple(-v for v in t) for t in ts]))
function source3(kind,rs)
    out=Dict{String,Set{Tuple}}()
    allr(f)=all(r->f(r...),rs)
    diff(a,b)=any(r->a(r)!=b(r),rs) && any(r->a(r)!=-b(r),rs)
    function emit(k,e)
        f=canonical(e,3)
        isnothing(f) || push!(get!(out,string(k),Set{Tuple}()),f)
    end
    function atpoint(k,indices,vals)
        emit(k,[eq(AX[i],v) for (i,v) in zip(indices,vals)])
    end
    if kind=="12V"
        for (i,j,k) in TRIPLETS
            a,b,c=(r->r[i]),(r->r[j]),(r->r[k])
            same=all(r->a(r)==b(r),rs)
            opp=all(r->a(r)==-b(r),rs)
            sep=diff(a,b)&&diff(a,c)&&diff(b,c)
            if (same || opp) && diff(a,c)
                s=same ? 1 : -1
                # Finite signed values intended in the proof, audited separately from complex modulus.
                for (h,z) in [(-H,-H),(-H,H),(H,-H),(H,H),(0,1),(0,-1)]
                    emit(same ? 'a' : 'd',[eq(AX[i].+s.*AX[j],h),eq(AX[k],z)])
                end
            end
            if sep && all(r->prod(r)+c(r)==a(r)+b(r),rs)
                for t in pm3([(1,H,-H),(H,H,-1)]);atpoint('b',(i,j,k),t);end
            end
            if sep && all(r->sum(r)+prod(r)==0,rs)
                for t in pm3([(H,H,1)]);atpoint('c',(i,j,k),t);end
            end
            if same && all(r->a(r)==c(r),rs)
                for z in D;emit('e',[eq((1,1,1),z)]);end
            end
            if same && all(r->a(r)==-c(r),rs)
                for z in D;emit('f',[eq(AX[i].+AX[j].-AX[k],z)]);end
            end
        end
        return out
    end
    for (i,j) in [(1,2),(2,1)]
        sep=diff(r->r[1],r->r[2])
        h=r->(r[1]+r[2])//2
        v=r->(r[i]-r[j])//2
        z=r->r[3]
        indx=(i,j,3)
        if sep && all(r->v(r)==z(r),rs)
            for a in D,b in D;emit('a',[eq((1,1,0),a),eq(AX[i].-AX[j].+AX[3],b)]);end
        end
        if sep && diff(v,z) && all(r->v(r)*z(r)==z(r)^2,rs)
            for t in pm3([(H,-H,-1),(H,-H,-2)]);atpoint('b',indx,t);end
        end
        if sep && diff(v,z) && all(r->v(r)^2==z(r)^2,rs)
            for (a,b) in [(Q4,-Q4),(Q4,3Q4),(-Q4,-3Q4)], w in (-H,H)
                atpoint('c',indx,(a,b,w))
            end
        end
        for (s,k) in [(1,'d'),(-1,'e')]
            if sep && all(r->h(r)==s*z(r),rs)
                for a in D,b in D;emit(k,[eq((1,-1,0),a),eq((1,1,s),b)]);end
            end
        end
        if sep && all(r->h(r)==h(r)^2*z(r) && r[i]*z(r)==z(r)^2,rs)
            for t in pm3([(3H,H,-1),(H,-H,-1)]);atpoint('f',indx,t);end
        end
        if sep && all(r->-h(r)==h(r)^2*z(r) && -r[i]*z(r)==z(r)^2,rs)
            for t in pm3([(-H,H,-1),(-3H,-H,-1),(-3H,-H,-2),(-2,-1,-2)])
                atpoint('g',indx,t)
            end
        end
        for (s,k) in [(1,'h'),(-1,'i')]
            if sep && diff(h,z) && all(r->h(r)*z(r)==s*z(r)^2,rs)
                for t in pm3([(H,H,-s),(H,H,-2s)]);atpoint(k,(1,2,3),t);end
            end
        end
        if sep && all(r->v(r)==v(r)^2*z(r) && r[i]*z(r)==z(r)^2,rs)
            for t in pm3([(3H,-H,-1),(H,H,-1),(3H,-H,-2),(2,-1,-2)])
                atpoint('j',indx,t)
            end
        end
        if sep && all(r->v(r)==v(r)^2*z(r) && -r[j]*z(r)==z(r)^2,rs)
            for t in pm3([(H,H,1),(-H,3H,1),(-H,3H,2),(-1,2,2)])
                atpoint('k',indx,t)
            end
        end
        if sep && diff(h,z) && all(r->h(r)^2==z(r)^2,rs)
            for (a,b) in [(Q4,Q4),(-Q4,-Q4),(Q4,-3Q4),(3Q4,-Q4)], w in (-H,H)
                atpoint('l',indx,(a,b,w))
            end
        end
        if all(r->r[1]==-r[2],rs)
            for (w,t) in [(1,-1),(-1,1),(1,-2),(-1,2)]
                emit('m',[eq(AX[i].-AX[j],w),eq(AX[3],t)])
            end
        end
        if all(r->r[1]==r[2],rs)
            for (sg,k) in [(1,'n'),(-1,'o')]
                if all(r->r[1]*z(r)==sg*z(r)^2,rs)
                    for (w,t) in [(1,-sg),(-1,sg),(1,-2sg),(-1,2sg)]
                        emit(k,[eq((1,1,0),w),eq(AX[3],t)])
                    end
                end
            end
        end
    end
    out
end
function triples_audit()
    for family in THREE
        ns=0; ok=0; total=0; missing=0; excess=0; gr=Set{Tuple}()
        for mask in 1:63
            rs=[r for (n,r) in enumerate(digits3) if !iszero(mask & (1<<(n-1)))]
            hz=any(r->r[3]==0,rs); hn=any(r->r[3]!=0,rs)
            hn && ((family=="12V" && !hz) || (family=="12S" && hz)) || continue
            truth=direct(rs,D); matched=source3(family,rs)
            pub=Set{Tuple}(f for fs in values(matched) for f in fs)
            for f in sort(collect(truth))
                hits=[k for (k,fs) in matched if any(g->subsetflat(f,g,3),fs)]
                if isempty(hits)
                    missing+=1;incidence(family,"UNLISTED",sid(mask,6),fmtflat(f),"not in printed union","affine component")
                end
            end
            for (k,fs) in matched,f in sort(collect(fs))
                good=any(t->subsetflat(f,t,3),truth)
                incidence(family,k,sid(mask,6),fmtflat(f),good ? "matched" : "excess","affine component")
            end
            excess+=count(f->!any(t->subsetflat(f,t,3),truth),pub)
            ns+=1;ok+=!isempty(truth);total+=length(truth);union!(gr,truth)
        end
        push!(summaries,[family,family=="12V" ? "R12 Theorem 2.2" : "R12 Theorem 2.3",string(ns),string(ok),
                         string(total),string(length(gr)),string(missing),string(excess),
                         "antipodal support and affine component; signed interpretation of modulus"])
    end
end

function put(src,fam,l,loc,pg,scope,char,stat)
    n=get(counts,(fam,l),0)
    additional=fam in ("12S","12V") ? "affine component" : "coefficient-pair"
    record(src,loc,pg,scope,char,stat,"tripotent_details.tsv "*fam*"/"*l*": "*string(n)*" support–"*additional*" incidences")
end
function descriptors()
    d=Dict('a'=>"±(1,−1); x²y=xy²",'b'=>"±(1,−2); x²y=y=xy²",'c'=>"±(2,−1); x²y=x=xy²",
           'd'=>"±(1,1); x²y=−xy²",'e'=>"±(1,2); x²y=y=−xy²",'f'=>"±(2,1); x²y=−x=−xy²",
           'g'=>"(±1/2,±1/2) with independent signs; x²=y²")
    for (src,fam,labels,loc,pg) in [
            ("R04","04T",collect("abcdefg"),"Theorem","47"),
            ("R10","10T",collect("abcdefg"),"Th. 2.1","198"),
            ("R10","10ET",collect("abcdefg"),"Cor. 2.1","199"),
            ("R12","12L",collect("abcdefg"),"Lemma 2.1","2093")]
        for (j,l) in enumerate(labels)
            name=fam=="12L" ? ("i","ii","iii","iv","v","vi","vii")[j] : string(l)
            k=fam in ("10T","10ET") ? PAIRMAP[l] : l
            sc=fam=="10ET" ? "Both coordinates contain both signs; T1≠±T2" : "Nonzero, commuting, T1≠±T2"
            ch=d[k]*(fam=="10ET" && l in 'd':'g' ? "; both signs also occur in the image c·r" : "")
            put(src,fam,string(l),loc*"("*name*")",pg,sc,ch,"matched")
        end
    end
    for (a,pages) in [(1,"46"),(-1,"46–47")]
        for (j,v) in enumerate((0,1,-1))
            record("R04",a==1 ? "Eq. (2.1), branch $j" : "Eq. (2.2), branch $j",pages,
                   a==1 ? "T2=T1≠0" : "T2=−T1≠0","c1 + ("*string(a)*")c2 = "*string(v),"matched",
                   "One direction of nonzero support rows; direct scalar reduction, output "*string(v)*"T1")
        end
    end
    put("R04","04A","a","Cor. 1(a)","50","xy=0 on every row","(±1,±1), independent signs","matched")
    for (key,char,index,scope) in [("04B",'b',2,"xy=y"),("04C",'c',1,"xy=x")]
        f=(index==2 ? 'b' : 'c'); g=(index==2 ? 'e' : 'f'); other=index==2 ? 1 : 2
        for (l,ch) in [("positive","coordinate $index in {0,1}; "*d['a']*" or "*d[f]),
                       ("negative","coordinate $index in {0,−1}; "*d['d']*" or "*d[g]),
                       ("square","coordinate $other is the square of coordinate $index; "*d['g'])]
            put("R04",key,l,"Cor. 1("*string(char)*"), "*l,"50",scope*" on every row",ch,"matched")
        end
    end
    for (k,formula) in [('a',"±(1,−1); all idempotent-input rows"),('b',"±(1,−2); xy=y"),
                         ('c',"±(2,−1); xy=x"),('d',"±(1,1); xy=0")]
        put("R04","04I",string(k),"Cor. 2("*string(k)*")",k in ('a','b') ? "50" : "51",
            "Nonzero distinct commuting idempotents",formula,"matched")
    end
    ih=Dict('a'=>"|a|=|b|=1/2 with independent real signs; 2ax+2by−4abxy=x²=y²",
            'b'=>"a,b∈{−1,1}; ax+by−2abxy=x²+y²",
            'c'=>"a∈{−1,1}, b∈{−2,2}; ax+by=x²",
            'd'=>"a∈{−2,2}, b∈{−1,1}; ax+by=y²")
    for k in 'a':'d'
        put("R10","10I",string(k),"Th. 2.2("*string(k)*")","199","Nonzero, commuting, T1≠±T2",ih[k],"matched")
        put("R10","10EI",string(k),"Cor. 2.2 / Th. 2.2("*string(k)*")","200","Both coordinates contain both signs; T1≠±T2",
            ih[k],k in ('a','b') ? "matched" : "excluded by corollary, verified")
    end
    num2=[
        "ri=rj≠±rk globally; (ci+cj,ck)∈{(±1/2,±1/2),(0,±1)}, independent real signs",
        "pairwise nonproportional; ri rj rk+rk=ri+rj, coefficients ±(1,1/2,−1/2) or ±(1/2,1/2,−1)",
        "pairwise nonproportional; x+y+z+xyz=0, coefficients ±(1/2,1/2,1)",
        "ri=−rj≠±rk globally; (ci−cj,ck)∈{(±1/2,±1/2),(0,±1)}, independent real signs",
        "x=y=z; c1+c2+c3∈D",
        "ri=rj=−rk; ci+cj−ck∈D"]
    for (i,k) in enumerate('a':'f')
        status=k in ('a','d') ? "matches for signed real values; literal complex modulus too broad" :
               k in ('b','c') ? "listed alternatives matched; union has missing coefficient triples" : "matched"
        put("R12","12V",string(k),"Th. 2.2("*string(k)*")",k=='a' ? "2093" : "2094","Three involutions; all input permutations",
            num2[i],status)
    end
    formulas=[
        "v=z; c1+c2∈D, ci−cj+c3∈D",
        "v≠±z, vz=z²; (ci,cj,c3)∈±{(1/2,−1/2,−1),(1/2,−1/2,−2)}",
        "v≠±z, v²=z²; c3=±1/2, (ci,cj)∈{(1/4,−1/4),(1/4,3/4),(−1/4,−3/4)}",
        "h=z; c1−c2∈D, c1+c2+c3∈D",
        "h=−z; c1−c2∈D, c1+c2−c3∈D",
        "h=h²z, ri z=z²; ±{(3/2,1/2,−1),(1/2,−1/2,−1)}",
        "−h=h²z, −ri z=z²; ±{(−1/2,1/2,−1),(−3/2,−1/2,−1),(−3/2,−1/2,−2),(−2,−1,−2)}",
        "h≠±z, hz=z²; (c1,c2,c3)∈±{(1/2,1/2,−1),(1/2,1/2,−2)}",
        "h≠±z, hz=−z²; (c1,c2,c3)∈±{(1/2,1/2,1),(1/2,1/2,2)}",
        "v=v²z, ri z=z²; ±{(3/2,−1/2,−1),(1/2,1/2,−1),(3/2,−1/2,−2),(2,−1,−2)}",
        "v=v²z, −rj z=z²; ±{(1/2,1/2,1),(−1/2,3/2,1),(−1/2,3/2,2),(−1,2,2)}",
        "h≠±z, h²=z²; c3=±1/2, (ci,cj)∈{(1/4,1/4),(−1/4,−1/4),(1/4,−3/4),(3/4,−1/4)}",
        "x=−y; (ci−cj,c3)∈±{(1,−1),(1,−2)}; literal statement imposes no relation with z",
        "x=y, xz=z²; (c1+c2,c3)∈±{(1,−1),(1,−2)}",
        "x=y, xz=−z²; (c1+c2,c3)∈±{(1,1),(1,2)}"]
    for (i,k) in enumerate('a':'o')
        status=k in ('c','l') ? "matches for signed real values; literal complex modulus too broad" :
               k=='m' ? "original admits excess components; cancellation also missing" :
               k=='f' ? "listed points match; coefficient points missing in original" :
               k in ('n','o') ? "listed points match; cancellation missing in original" : "listed alternatives matched"
        pg=k in 'a':'d' ? "2098" : k=='e' ? "2098–2099" : "2099"
        sc="T3 nonzero singular; "* (k in 'a':'l' ? "T1≠±T2; " : "") *"i,j∈{1,2} distinct; h=(x+y)/2, v=(ri−rj)/2"
        put("R12","12S",string(k),"Th. 2.3("*string(k)*"′)",pg,sc,formulas[i],status)
    end
end

pairs_audit()
triples_audit()
descriptors()
write_table("cases.tsv",["source","locator","page","scope","characteristic","status","evidence"],records)
write_table("tripotent_details.tsv",["family","branch","mask_hex","point_or_RREF","relation","unit"],sort(details))
write_table("tripotent_counts.tsv",["family","source","eligible_masks","feasible_masks","algorithm_incidences","distinct_points_or_flats","missing_incidences","excess_incidences","unit"],summaries)
for r in summaries;println(join(r,'\t'));end
