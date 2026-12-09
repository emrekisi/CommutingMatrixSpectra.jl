from collections import defaultdict
from itertools import product

# Sparse Laurent polynomials in a, b, h, l, t1, t2, t3 with integer coefficients.
# a and b are the two nonzero coefficients. All the other variables are arbitrary.
D = 7
def scalar(x):
    if isinstance(x, P):
        return x
    return P({(0,) * D: x}) if x else P({})

class P:
    def __init__(self, terms):
        self.terms = {k: v for k, v in terms.items() if v}

    def __add__(self, other):
        c = self.terms.copy()
        for m, v in scalar(other).terms.items():
            c[m] = c.get(m, 0) + v
        return P(c)
    __radd__ = __add__

    def __neg__(self):
        return P({m: -v for m, v in self.terms.items()})

    def __sub__(self, other):
        return self + (-scalar(other))
    def __rsub__(self, other):
        return scalar(other) + (-self)

    def __mul__(self, other):
        c = defaultdict(int)
        for k, v in self.terms.items():
            for m, w in scalar(other).terms.items():
                c[tuple(a + b for a, b in zip(k, m))] += v * w
        return P(c)
    __rmul__ = __mul__

def variable(i, power=1):
    return P({tuple(power * int(k == i) for k in range(D)): 1})

a,b,h,l,t1,t2,t3 = [variable(i) for i in range(D)]
ia,ib = variable(0,-1),variable(1,-1)

# To obtain arbitrary solutions, assign one t to a left vertex in each
# connected component; along an edge solve scaled X_i+Y_j = h or l.
def roots(edges, colors, ncol=3):
    v = {}
    ts = iter((t1,t2,t3))
    for start in range(3):
        if start in v:
            continue
        v[start] = next(ts)
        for _ in range(6):
            for (i,j), color in zip(edges,colors):
                k = j+3
                w = (h,l)[color]
                if i in v and k not in v:
                    v[k] = w-v[i]
                elif k in v and i not in v:
                    v[i] = w-v[k]
    return [v[i]*ia for i in range(3)], [v[j+3]*ib for j in range(ncol)]

# Published identities in Theorem 8, pp. 33-34, with c2 from Eq. (7).
# Each returned residual must vanish identically, including on each joint row.
def residuals(item, edges, X, Y, P1, P2):
    p,q,r = (X[i] for i in P1)
    s,t,g = (Y[j] for j in P2)
    u,v,S,T = p-r,q-r,s-g,t-g    # i=1 and j=2 in the four certificates
    dx,dy = p-q,s-t
    z = a*r + b*g
    k = 2*a*b
    c1 = a*a*(u+v) + a*(2*z-h-l)
    c2 = b*b*(S+T) + b*(2*z-h-l)
    c3,c4,c5 = -a*a*u*v, -b*b*S*T, (z-h)*(z-l)
    if item == 1:
        out = [c1, c3+c2*dy+k*u*S, c4+S*(c2+k*u), c5+c3]
    elif item == 2:
        out = [c3+v*(c1+k*S)+c2*dy, c4-c1*dx+S*(c2+k*v), c5+c1*dx-c2*dy-k*v*S]
    elif item == 5:
        out = [c1+k*S, c3+c2*dy, c4+c2*T, c5]
    elif item == 8:
        out = [c1+k*S, c3-k*S*u, c4+c2*T, c2*dy+k*u*S, c5]
    for i,j in edges:
        left,right = int(i != P1[2]),int(j != P2[2])
        A,B = X[i]-r,Y[j]-g
        if item == 1:
            out += [B-S*right-dy*(left-1), A*B-S*u*(left+right-1)]
        elif item == 2:
            out += [A-v*left-dx*(1-right), B-S*right-dy*(left-1), left+right-1-left*right]
        elif item == 5:
            out += [B-dy*left-T*right, A*B-S*A]
        elif item == 8:
            out += [dy*A*B-S*dy*(A-u*left)-S*u*(B-T*right)]
    return out

certificates = [
    (2, '11 22 33',       '123', '231'),
    (1, '11 21 22 33',    '213', '231'),
    (5, '11 12 23 33',    '231', '312'),
    (8, '11 21 22 32 33', '213', '132')
]
for item, words, row_order, col_order in certificates:
    E = [tuple(int(k)-1 for k in word) for word in words.split()]
    U,V = ([int(i)-1 for i in string] for string in (row_order,col_order))
    count = tests = 0
    for colors in product(range(2),repeat=len(E)):
        if any((i==s or j==t) and colors[m]==colors[n]
               for m,(i,j) in enumerate(E) for n,(s,t) in enumerate(E[:m])):
            continue
        X,Y=roots(E,colors)
        R = residuals(item,E,X,Y,U,V)
        for z in R:
            assert not scalar(z).terms, (item, colors, scalar(z).terms)
        count+=1
        tests+=len(R)
    print(f'case={item}, edges={words}, root orders={row_order}/{col_order}, assignments={count}, zero polynomial residuals={tests}')

# Theorem 2.7 (2022), direct reduction of the two clauses required for
# full cubic spectrum, using the second quadratic root as the basepoint.
for item, words in [('a6','11 21 32'), ('a15','12 21 31 32')]:
    E = [tuple(int(k)-1 for k in word) for word in words.split()]
    count=tests=0
    for colors in product(range(2), repeat=len(E)):
        if any((i==s or j==t) and colors[m]==colors[n]
               for m,(i,j) in enumerate(E) for n,(s,t) in enumerate(E[:m])):
            continue
        X,Y=roots(E,colors,ncol=2)
        p,q,r=X
        s,g=Y
        u,v,d=p-r,q-r,s-g
        z=a*r+b*g
        k=2*a*b
        c1=a*a*(u+v)+a*(2*z-h-l)
        c2=b*b*d+b*(2*z-h-l)
        c3=-a*a*u*v
        c4=(z-h)*(z-l)
        if item=='a6':
            out=[c1+k*d,c3+c2*d,c4]
        else:
            out=[c1*v+k*v*d+c3,c2,c4,c3+c1*u]
        for i,j in E:
            B1,B2=X[i]-r,Y[j]-g
            P1=int(i!=2)
            if item=='a6':
                out.append(B2-d*P1)
            else:
                out.append((u-v)*B1*B2+v*d*(B1-u*P1))
        assert all(not scalar(eq).terms for eq in out)
        count+=1
        tests+=len(out)
    print(f'2022 {item}, edges={words}, assignments={count}, zero polynomial residuals={tests}')

