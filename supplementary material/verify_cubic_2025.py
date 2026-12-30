"""Check coverage of the four path types in the comparison with
Demirkol and Ünlütürk (2025), doi:10.3390/axioms14110848.

Use the expression for c2 from equation (7) in items (2), (1), (5)
and (8) of Theorem 8. Start from admissible joint rows and verify the
identities in each item. This does not test the converse implication.
The output counts scalar polynomial residuals, including each joint
row of each matrix identity. Only the Python standard library is used.
"""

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

def main():
    # One choice of root orders per support, shared by all its edges.
    # Each pair gives the number of alternating assignments and residuals.
    expected = {2: (8, 96), 1: (4, 48), 5: (4, 48), 8: (2, 20)}
    total = 0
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
                terms = scalar(z).terms
                if terms:
                    raise ArithmeticError(
                        f"Nonzero residual in item ({item}), assignment {colors}: {terms}"
                    )
            count+=1
            tests+=len(R)
        if (count, tests) != expected[item]:
            raise ArithmeticError(f"Unexpected counts for item ({item}): {count}, {tests}")
        total += tests
        print(f'case={item}, edges={words}, root orders={row_order}/{col_order}, assignments={count}, zero polynomial residuals={tests}')
    if {case[0] for case in certificates} != set(expected) or total != 212:
        raise ArithmeticError(f"Incomplete coverage check: {total} residuals")


if __name__ == "__main__":
    main()
