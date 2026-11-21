# Source-label predicates on an ACTUAL labelled joint support.
# An element (x,y,z) denotes the eigenvalues of P1,P2,P3 on one common block.
const Q = Rational{Int}
const TRI = Q[-1,0,1]
const BIN = Q[0,1]
const SGN = Q[-1,1]
const U3 = Eis[Eis(1),ω,ω^2]
const QP4 = vcat(Eis(0), U3)
const RN = Tuple{String,Bool}

function two_idem_trip(R, coeff, paper)
    a,b = coeff
    nz = any(r->!iszero(r[1]*r[2]), R)
    below1 = all(r->r[1]*r[2] == r[1], R)
    below2 = all(r->r[1]*r[2] == r[2], R)
    equal = all(r->r[1]==r[2], R)
    if paper == :R03
        checks = RN[]
        for (k,v) in enumerate([(1,1),(1,-1),(-1,1),(-1,-1)])
            push!(checks,("a.I.$k", !nz && coeff==v))
        end
        for (k,(v,ok)) in enumerate([((1,-1),true),((-1,1),true),((-1,2),below2),
                                      ((2,-1),below1),((1,-2),below2),((-2,1),below1)])
            push!(checks,("a.II.$k", nz && coeff==v && ok))
        end
    else
        items = [(coeff==(2,-1) && below1),(coeff==(1,1) && !nz),coeff==(1,-1),
                 (coeff==(1,-2) && below2),(coeff==(-1,2) && below2),coeff==(-1,1),
                 (coeff==(-1,-1) && !nz),(coeff==(-2,1) && below1),equal && a+b in TRI]
        checks = RN[("a$k",v) for (k,v) in enumerate(items)]
    end
    [label for (label,yes) in checks if yes]
end

function sarduvan(R, coeff, theorem)
    a,b=coeff
    if theorem==21
        return string.([k for (k,v) in enumerate([(-1//2,-1//2),(-1//2,1//2),
                   (1//2,-1//2),(1//2,1//2)]) if v==coeff])
    elseif theorem==22
        pairs=[(-1//2,-1//2),(1//2,1//2),(-1//2,1//2),(1//2,-1//2)]
        return ["a$k" for (k,v) in enumerate(pairs) if v==coeff &&
              all(r->(2a*r[1]+2b*r[2])==1+4a*b*r[1]*r[2],R)]
    elseif theorem==23
        vals=[(1,1),(1,-1),(2,1),(2,-1),(1,2),(1,-2)]
        both = any(r->iszero(r[1]),R) && any(r->iszero(r[2]),R)
        left = any(r->iszero(r[1]),R); right=any(r->iszero(r[2]),R)
        return [string("abcdef"[k]) for (k,v) in enumerate(vals)
                if (coeff==v || (-a,-b)==v) && (both,both,left,left,right,right)[k] &&
                all(r->(a*r[1]+b*r[2])^2==1,R)]
    elseif theorem==24
        return String[]  # the commuting clause explicitly states impossibility
    else
        return [k for (k,v) in RN[("a1",a in SGN && b in SGN && all(r->sum(r)==1,R)),
               ("a2",(coeff in ((1,-2),(-1,2))) && all(r->r[1]==1,R)),
               ("a3",(coeff in ((2,-1),(-2,1))) && all(r->r[2]==1,R))] if v]
    end
end

function hgp(R,coeff; normal=true)
    a,b=coeff
    row_ok(F)=all(r->F(r...),R)
    l(x,y)=a*x+b*y
    labels=RN[("i",a^3==1 && b^3==1 && row_ok((x,y)->x*y==0)),
        ("ii",a^3==1 && b^3== -1 && row_ok((x,y)->l(x,y)*y==0)),
        ("iii",a^3== -1 && b^3==1 && row_ok((x,y)->l(x,y)*x==0)),
        ("iv",a^3==1 && b^6== -27 && any(v->(a+v*b) in U3 &&
               row_ok((x,y)->y^2==v*x*y),U3)),
        ("v",a^6== -27 && b^3==1 && any(v->(v*a+b) in U3 &&
               row_ok((x,y)->x^2==v*x*y),U3)),
        ("vi",normal && any(((v,w),)->v!=w && (a+v*b) in U3 && (a+w*b) in QP4 &&
               row_ok((x,y)->(y-v*x)*(y-w*x)==0),Iterators.product(U3,U3)))]
    [s for (s,ok) in labels if ok]
end

function deng_pair(R,coef,num)
    a,b=coef
    row_ok(F)=all(r->F(r...),R)
    if num==22
        labels=RN[("i",a== -1 && b==1 && row_ok((x,y)->x*y==x)),
            ("ii",a==1 && b==1 && row_ok((x,y)->x*y==0)),
            ("iii",b==1 && !(a in SGN) && row_ok((x,y)->x==0)),
            ("iv",a+b==1 && row_ok((x,y)->x==x*y && (1-x)*y==0)),
            ("v",a+b!=1 && b!=1 && row_ok((x,y)->y==x*y &&
                 b*(2a+b-1)*y==a*(1-a)*x))]
    else
        labels=RN[("i",a==1 && b== -1 && row_ok((x,y)->x*y==y)),
            ("ii",a==1 && !(b in SGN) && row_ok((x,y)->y==0)),
            ("iii",a+b==1 && row_ok((x,y)->y==x*y && (1-y)*x==0)),
            ("iv",a+b!=1 && a!=1 && row_ok((x,y)->x==x*y &&
                a*(2b+a-1)*x==b*(1-b)*y))]
    end
    [s for (s,ok) in labels if ok]
end

# Each branch returns polynomial equalities and inequations; denominators are
# cleared only after including their original non-vanishing conditions.
function deng_triple(k, a, b, c, R)
    E = typeof(a)[]; N = typeof(a)[a,b,c]
    eq(z...) = append!(E,z)
    ne(z...) = append!(N,z)
    if k==1; eq(2a-1,b+1,c-1)
    elseif k==2; eq(2a+1,b-1,c-1)
    elseif k==3; eq(2a+b,c-1); ne(b-1,b+1)
    elseif k==4; eq(b+c-1,2a+b+c-1)
    elseif k==5; eq(2a+b+c-1); ne(b+c-1,c-1)
    elseif k==6; eq(b+1,c-1); ne(2a-1,a-1)
    elseif k==7; eq(b-1,c-1); ne(2a+1,a+1)
    elseif k==8; eq(c-1); ne(2a+b,a+b,b-1,b+1)
    elseif k==9; eq(b+c-1); ne(2a+b,2a+c-1)
    elseif k==10; ne(2a+b+c-1,2a+2b+c-1,b+c-1,c-1,2a+c-1)
    elseif k==11; eq(a-1,b+1,c-1)  # repeated 1 on the printed coefficient line
    elseif k==12; eq(a+1,b-1,c-1)
    elseif k==13; eq(a+b,c-1); ne(b-1,b+1)
    elseif k==14; eq(a+1,b-2,c+1)
    elseif k==15; eq(a+b-1,c+1); ne(b-2)
    end
    for (x,y,z) in R
        u=1-x; v=1-y; w=1-z
        if k==1
            eq(u*y*(z-1),x*y*(4z-3),x*v*(4z-1))
        elseif k==2
            eq(u*y*z,x*y*(4z-1),x*v*(4z-3))
        elseif k==3
            eq(u*y,2y*z-(1+a)*y,2x*v*z-(1-a)*x*v)
        elseif k==4
            eq(u*y*(1-z),u*v*z,2c*x*y*z-(1+a)*x*y,2v*z-(1-a)*x*v)
        elseif k==5
            eq(u*z*(1-y),c*(b-2a)*u*z-b*(1-b)*u*y,2c*x*y*z-(1+a)*x*y,
               b*c*x*v*z-a*(a-1)*x*v)
        elseif k==6
            eq(2x*y*z-(2-a)*x*y,u*y*w,2x*v*z-(1-a)*x*v)
        elseif k==7
            eq(y*z-x*y*z,2x*y*z+a*x*y,2x*v*z-a*(1-a)*x*v)
        elseif k==8
            eq(u*y,2x*y*z-(1-a-b)*y,2x*v*z-(1-a)*x*v)
        elseif k==9
            eq(c*(2a+c-1)*v*z-a*(1-a)*x*v,u*y*(1-z),
               c*(2a+b)*x*y*z-(a+b)*(1-a-b)*x*y)
        elseif k==10
            eq(c*(2a+c-1)*x*v*z-a*(1-a)*x*v,c*(2b+c-1)*u*z-b*(1-b)*u*y,
               u*z*(1-y),c*(2a+2b+c-1)*x*y*z-(a+b)*(1-a-b)*x*y)
        elseif k==11
            eq(u*y*(z-1),x*v*z)
        elseif k==12
            eq(y*z-x*y*z,x*y*z-x*z+x*v)
        elseif k==13
            eq(u*y,2b*(x*y*z-x*z)+a*(a-1)*x*v)
        elseif k==14
            eq(2v*z+x*v,u*y*(1-z))
        elseif k==15
            eq(2b*x*v*z-a*(1-a)*x*v,u*z*(1-y),2u*y*z-b*u*y)
        end
    end
    E,N
end
