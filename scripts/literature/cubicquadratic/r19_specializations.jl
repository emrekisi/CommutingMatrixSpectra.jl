# Fixed spectra in Corollaries 2.8–2.12.
struct Branch
    name::String
    locus::String
    points::Vector{NTuple{2,Q}}
    lines::Vector{NTuple{3,Q}} # a*x+b*y=t in coefficient space
    rows::Function
    page::String
end
pointcase(name,pg,a,b,f)=Branch(name,"((" * qtxt(Q(a))*","*qtxt(Q(b))*"))",[(Q(a),Q(b))],[],f,pg)
linecase(name,pg,locus,lines,f)=Branch(name,locus,[],lines,f,pg)
function cor28()
    branches=Branch[]
    for (s,tag) in [(1,"a"),(-1,"b")]
        conditions=[(x,y)->x^2==s*x && s*x+y==1,(x,y)->x^2==s*x && x*y==0,
                    (x,y)->x^2==1 && 2y==1-s*x,(x,y)->2y==x^2-s*x,
                    (x,y)->x^2==-s*x && x==x*y,(x,y)->-2s*x*y==x^2-s*x]
        for (k,f) in pairs(conditions)
            push!(branches,pointcase("$tag$k","3385",s,1,f))
        end
    end
    for (s,tag) in [(-1,"c"),(1,"d")]
        push!(branches,pointcase(tag*"1","3385",s,-1,(x,y)->x==s))
        push!(branches,pointcase(tag*"2","3385",s,-1,(x,y)->x^2==s*x && x*y==s*y))
    end
    for (s,tag,pg) in [(-1,"e","3385"),(1,"f","3386")]
        push!(branches,pointcase(tag*"1",pg,s,2,(x,y)->x^2==1 && 2y==1-s*x))
        push!(branches,pointcase(tag*"2",pg,s,2,(x,y)->2y==x^2-s*x))
    end
    for s in (-1,1)
        push!(branches,pointcase("g; a1="*qtxt(s//2),"3386",s//2,1//2,(x,y)->x^2==y))
    end
    for (rhs,k) in [(0,1),(1,2)]
        push!(branches,linecase("h option $k","3386","a1+a2=$rhs",[(1,1,rhs)],(x,y)->x==y))
    end
    for (rhs,k) in [(0,1),(-1,2)]
        push!(branches,linecase("i option $k","3386","a1-a2=$rhs",[(1,-1,rhs)],(x,y)->x==-y))
    end
    return branches
end
function cor29()
    b=Branch[]
    for (i,s,c,f) in [("i",1,1,(x,y)->2x*y==x-x^2),("ii",1,2,(x,y)->2y==x^2-x),
                       ("iii",-1,1,(x,y)->2x*y==x^2+x),("iv",-1,2,(x,y)->2y==x^2+x)]
        push!(b,pointcase(i,"3386",s,c,f))
    end
    for s in (-1,1)
        push!(b,pointcase("v; a1="*qtxt(s//2),"3386",s//2,1//2,(x,y)->y==x^2))
    end
    return b
end
cor210()=[pointcase("i","3386",1,1,(x,y)->x*y==0),pointcase("ii","3386",1,-1,(x,y)->x*y==y),pointcase("iii","3386",-1,1,(x,y)->x*y==x)]
function cor211()
    bs=Branch[]
    for (s,t,c) in [(1,1,"a"),(-1,1,"b"),(1,-1,"c"),(-1,-1,"d")]
        fs=[(X,Y)->X^2==X && 2X==1-Y,(X,Y)->X^2==-X && Y==1,
            (X,Y)->X+Y==1+X*Y && X*Y==-X^2,(X,Y)->X^2+X==1-Y,
            (X,Y)->X^2==X && 2X+Y==1,(X,Y)->X+Y==1+X*Y]
        for (k,f) in pairs(fs)
            pg=c=="d" && k>=5 ? "3388" : "3387"
            push!(bs,pointcase("$c$k",pg,s,t,(x,y)->f(s*x,t*y)))
        end
    end
    for (s,t,c) in [(1,1,"e"),(-1,1,"f"),(1,-1,"g"),(-1,-1,"h")]
        fs=[(X,Y)->X^2==X && 2X==1-Y,(X,Y)->X*Y==-X^2,(X,Y)->X^2==X && 2X+Y==1]
        for (k,f) in pairs(fs)
            push!(bs,pointcase("$c$k","3388",2s,t,(x,y)->f(s*x,t*y)))
        end
    end
    for (s,t,c) in [(1,1,"i"),(-1,1,"j"),(1,-1,"k"),(-1,-1,"l")]
        fs=[(X,Y)->X^2==1 && 1+X*Y==X+Y,(X,Y)->X^2==1 && Y==1]
        for (k,f) in pairs(fs)
            pg=c=="l" || (c=="k" && k==2) ? "3389" : "3388"
            push!(bs,pointcase("$c$k",pg,s//2,t//2,(x,y)->f(s*x,t*y)))
        end
    end
    push!(bs,linecase("m","3389","a1+a2=0",[(1,1,0)],(x,y)->x==y))
    push!(bs,linecase("n","3389","a1-a2=0",[(1,-1,0)],(x,y)->x==-y))
    return bs
end
function cor212()
    vals=[("i",-1,-1),("ii",1,1),("iii",-1,1),("iv",1,-1)]
    return [pointcase(k,"3389",s//2,t//2,(x,y)->s*x+t*y==1+s*t*x*y) for (k,s,t) in vals]
end
# A rational line arrangement stratifies C^2. Every printed locus and every
# target test is constant on each node, punctured line, or open complement.
function canon(l)
    a,b,c=Q.(l)
    g=iszero(a) ? b : a
    return (a/g,b/g,c/g)
end
linecontains(l,p)=l[1]*p[1]+l[2]*p[2]==l[3]
adm(p)=!iszero(p[1])&&!iszero(p[2])
function arrangement(rows,bs)
    lines=Set([canon((1,0,0)),canon((0,1,0))])
    for (x,y) in rows,t in 0:1
        iszero(x)&&iszero(y) && continue
        push!(lines,canon((x,y,t)))
    end
    for br in bs
        union!(lines,canon.(br.lines))
        for (a,b) in br.points
            push!(lines,canon((1,0,a)),canon((0,1,b)))
        end
    end
    ls=sort!(collect(lines)); cells=Dict{NTuple{2,Q},String}()
    for (i,(a,b,r)) in pairs(ls), (c,d,s) in ls[i+1:end]
        det=a*d-b*c
        iszero(det) && continue
        p=((r*d-b*s)/det,(a*s-r*c)/det)
        adm(p) && (cells[p]="node")
    end
    for (i,(a,b,r)) in pairs(ls)
        (r==0 && (a==0||b==0)) && continue # excluded axis
        n=10
        while true
            p = b==0 ? (r/a,Q(n)) : (Q(n),(r-a*n)/b)
            if adm(p) && count(l->linecontains(l,p),ls)==1
                cells[p]="line $i";break
            end
            n+=1
        end
    end
    n=10
    while any(l->linecontains(l,(Q(n),Q(n*n))),ls); n+=1;end
    cells[(Q(n),Q(n*n))]="complement"
    return cells
end
inlocus(br,p)=(p in br.points)||any(l->linecontains(l,p),br.lines)
function fixedcor(num,rows,bs,scope,eligible)
    labels=["("*string(x)*","*string(y)*")" for (x,y) in rows]
    cells=arrangement(rows,bs)
    source_masks=[rowmask(rows,br.rows) for br in bs]
    allsupports=[R for R in 1:(1<<length(rows))-1 if eligible(R,rows)]
    trueat=Dict(c=>rowmask(rows,(x,y)->x*c[1]+y*c[2] in (0,1)) for c in keys(cells))
    fullbits=(1<<length(rows))-1
    pkgrows=[Q[x,y] for (x,y) in rows if (x,y)!=(0,0)]
    B=BC.PatternProblem(pkgrows,Q[0,1],[1,2],2,Matrix{UInt64}[],UInt64[])
    masks=BC.coefficient_masks(B)
    zeroidx=findfirst(==((0,0)),rows)
    project(H)=sum((!iszero(H&bit(i)) ? bit(n) : 0 for (n,i) in enumerate([j for j in eachindex(rows) if j!=zeroidx]));init=0)
    @assert Set(UInt64(project(H)) for H in values(trueat))==masks
    ids=support_correspondence(num,rows,labels,allsupports,trueat,isnothing(zeroidx) ? 0 : bit(zeroidx))
    for (idx,br) in pairs(bs)
        E=source_masks[idx]
        profiles=Set{Int}(); fp=Set{Int}(); accepted=Set{Int}(); relevant=Set{Int}()
        for (p,H) in trueat
            inlocus(br,p) || continue
            push!(profiles,H)
            for R in allsupports
                if submask(R,E)
                    push!(accepted,R)
                    if submask(R,H);push!(relevant,R);else;push!(fp,R);end
                end
            end
        end
        commonH=reduce(&,profiles;init=fullbits)
        displayH=length(profiles)==1 ? "H="*masktext(commonH,labels) : "rows valid throughout locus="*masktext(commonH,labels)
        status=isempty(fp) ? "valid branch" : "false positives"
        detail="Source accepts "*string(length(accepted))*" distinct admissible actual supports on this locus; "*string(length(fp))*" have at least one invalid coefficient instance."
        classids=sort(unique([ids[R] for R in relevant]))
        pushcase("Corollary 2.$num ($(br.name))",br.page,scope,br.locus*"; source R subset "*masktext(E,labels)*"; "*displayH*". Compatible closed-system orbits: "*join(classids,", ")*".",status,detail)
    end
    ntrue=0;fp=0;fn=0;rank2fn=0;missingtypes=Set{Tuple{Int,String}}()
    feasible_masks=Set{Int}(); true_systems=Set{Int}()
    for (p,cell) in sort!(collect(cells);by=x->x[1]), R in allsupports
        H=trueat[p]; A=submask(R,H)
        matching=[bs[j].name for j in eachindex(bs) if inlocus(bs[j],p)&&submask(R,source_masks[j])]
        P=!isempty(matching)
        if A
            ntrue+=1;push!(feasible_masks,H);push!(true_systems,R)
        end
        if A!=P
            if A
                fn+=1
                rr=[xy for (i,xy) in pairs(rows) if !iszero(bit(i)&R)]
                if any(x*z!=w*y for (x,y) in rr for (w,z) in rr); rank2fn+=1; end
                push!(missingtypes,(R,cell))
            else
                fp+=1
            end
            push!(coverage,string.([num,cell,qtxt(p[1]),qtxt(p[2]),masktext(R,labels),P ? "false-positive" : "false-negative",join(matching,",")]))
        end
    end
    @assert rank2fn==0
    if num!=11; @assert fp==0 && fn==0; end
    push!(checks,string.(["2.$num","source scope","",length(masks),ntrue,fn,rank2fn,"","",fp]))
    push!(checks,string.(["2.$num statistics","admissible supports",length(allsupports),"feasible supports",length(true_systems),"arrangement cells",length(cells),"feasible nonzero-support coefficient masks",length(feasible_masks),""]))
    push!(checks,string.(["2.$num canonical","realized closed-system orbits",length(unique(values(ids))),"applicable actual supports",length(ids),"","","","",""]))
    if num==11
        pushcase("Corollary 2.11, unlisted lines","3386–3389","as printed; nonzero a1,a2","For singleton support R={(x,y)} with x=-1,0,1 and y=±1, the complete coefficient set is ax+by in {0,1}, with a,b nonzero. For x=0 this reduces to by=1. The four signed scalar nonzero rows each have a line ax+by=1.","verified omission","At a=(3,-2), x=y=1, T=1. Groups (a)–(l) fix other pairs, (m) requires a+b=0, (n) requires both a=b and x=-y. All omitted pairs lie on these singleton lines; all rank-two supports are covered.")
    end
end
function corollaries()
    tripid=[(x,y) for x in -1:1 for y in 0:1]
    tripinv=[(x,y) for x in -1:1 for y in (-1,1)]
    idid=[(x,y) for x in 0:1 for y in 0:1]
    invinv=[(x,y) for x in (-1,1) for y in (-1,1)]
    anyrow(R,rows,f)=any(f(x...) for (k,x) in pairs(rows) if !iszero(R&bit(k)))
    bothnonzero(R,rows)=anyrow(R,rows,(x,y)->x!=0)&&anyrow(R,rows,(x,y)->y!=0)
    fixedcor(8,tripid,cor28(),"tripotent X and idempotent Y both nonzero",bothnonzero)
    fixedcor(9,tripid,cor29(),"X has both signs (X^2 != ±X), Y idempotent nonzero",
             (R,rows)->bothnonzero(R,rows)&&anyrow(R,rows,(x,y)->x==-1)&&anyrow(R,rows,(x,y)->x==1))
    fixedcor(10,idid,cor210(),"distinct nonzero idempotents",
             (R,rows)->bothnonzero(R,rows)&&anyrow(R,rows,(x,y)->x!=y))
    fixedcor(11,tripinv,cor211(),"X tripotent, Y involutive",(R,rows)->true)
    fixedcor(12,invinv,cor212(),"involutions X!=Y and X!=-Y",
             (R,rows)->anyrow(R,rows,(x,y)->x!=y)&&anyrow(R,rows,(x,y)->x!=-y))
end

