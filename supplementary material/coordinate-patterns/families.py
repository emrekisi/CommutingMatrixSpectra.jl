"""Exact compact representation for seven tripotents. Python 3 standard library.
Run from the unpacked directory. A record determines all admissible column choices.
"""
from pathlib import Path
from fractions import Fraction as F
from itertools import product, combinations, islice
from hashlib import sha256
import os
import sys
DATA=Path(os.environ.get("LAA_T7_NORMALS","T7_normals.dvar"))
def read_delta(fp):
    v=0; shift=0
    while True:
        b=fp.read(1)
        if not b:raise ValueError('truncated stream')
        v|=(b[0]&127)<<shift
        if b[0]<128:return v
        shift+=7
def enc(v):
    b=bytearray()
    while v>127:
        b.append(128+(v&127));v>>=7
    b.append(v)
    return b
def header(fp):
    assert fp.readline().strip().split()==[b'tripotent-isolated-v1',b'7',b'10027783']
def normals():
    with DATA.open('rb') as f:
        header(f);k=0
        for j in range(10027783):
            k+=read_delta(f)
            yield tuple(k.to_bytes(7,'big'))
        assert not f.read(1)
def restore():
    # Recover separately hashed T6 table and the shorter tables, without storing duplicates in the ZIP.
    with DATA.open('rb') as f:
        header(f); k=0
        for m,n in enumerate((1,1,2,8,113,11219)):
            lines=['\t'.join('w'+str(j+1) for j in range(m+1))]
            for j in range(n):
                k+=read_delta(f);w=k.to_bytes(7,'big')[-m-1:]
                assert min(w)>0
                lines.append('\t'.join(str(x) for x in w))
            if m:Path(f'normals_{m}.tsv').write_text('\n'.join(lines)+'\n',encoding='ascii')
        k+=read_delta(f)
        data=b'tripotent-isolated-v1\t7\t10016439\n'+enc(k)+f.read()
        assert sha256(data).hexdigest()=='97c578360164827b858966f7eef389aa0eac53e4da869bb44f14de4df8e17494'
        Path('T6.dvar').write_bytes(data)
    print("Reconstructed T6.dvar with matching SHA-256, and all shorter tables.")
def column(code):
    assert 1<=abs(code)<=1093
    t=abs(code)+1093
    return tuple((1 if code>0 else -1)*((t//3**i)%3-1) for i in range(7))
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def record(index):
    """One-based index. Return y, six-dimensional hyperplane directions, complement."""
    if index<1 or index>10027783:raise ValueError("record outside range")
    y=next(islice(normals(),index-1,None))
    H=[];C=[]
    for code in range(1,1094):
        (C if dot(column(code),y) else H).append(code)
    return y,H,C
def inverse(A):
    n=len(A)
    B=[list(map(F,x))+[F(i==j) for j in range(n)] for i,x in enumerate(A)]
    for j in range(n):
        i=next((i for i in range(j,n) if B[i][j]),None)
        if i is None:return None
        B[i],B[j]=B[j],B[i];d=B[j][j]
        B[j]=[x/d for x in B[j]]
        for i in range(n):
            if i!=j and B[i][j]:
                t=B[i][j]; B[i]=[p-t*q for p,q in zip(B[i],B[j])]
    return [r[n:] for r in B]
def solve(y,signed_codes,b):
    """Signed codes: an outside column followed by six independent inside columns,
    in any order among the six. All nonzero isolated vectors occur this way."""
    assert len(b)==len(signed_codes)==7 and set(b)<={-1,0,1}
    cols=list(map(column,signed_codes))
    assert dot(cols[0],y) and not any(dot(c,y) for c in cols[1:])
    A=list(zip(*cols));R=inverse(A)
    if not R:return None
    v=tuple(dot(r,b) for r in R)
    assert all(dot(a,v)==t for a,t in zip(A,b))
    return v if all(v) else None
def independent(H,first=0,pivots=(),inside=()):
    if len(inside)==6:
        yield inside
        return
    for h in range(first,len(H)-(6-len(inside))+1):
        v=list(map(F,column(H[h])))
        for j,u in pivots:
            if v[j]:v=[x-v[j]*z for x,z in zip(v,u)]
        j=next((i for i,x in enumerate(v) if x),None)
        if j is not None:
            u=tuple(x/v[j] for x in v)
            yield from independent(H,h+1,pivots+((j,u),),inside+(H[h],))
def representatives(index):
    """Lazy generator of witnesses for this normal. Permit all signed permutations
    of the returned coefficients for the complete set. Repeats are possible."""
    y,H,C=record(index)
    for inside in independent(H):
        for outside in C:
            codes=(outside,)+inside
            A=list(zip(*(column(j) for j in codes)));R=inverse(A)
            if R is None:break
            for b in product((-1,0,1),repeat=7):
                x=tuple(dot(r,b) for r in R)
                if all(x):yield x,codes,b
def affine(rows,m=7):
    """For any chosen support return all disjoint affine components (x0,N).
    The parameters t in x=x0+N*t range over C, omitting all x with a zero entry.
    Uses at most 3^m assignments, regardless of support size. All-zero rows allowed.
    Rows may be supplied as signed nonzero direction codes for m=7, or as tuples.
    """
    S=[column(r) if isinstance(r,int) and m==7 else tuple(r) for r in rows]
    assert all(len(r)==m and set(r)<={-1,0,1} for r in S)
    M=[];p=[];ids=[]
    for h,r in enumerate(S):
        v=list(map(F,r))
        for a,j in zip(M,p):
            if v[j]:v=[x-v[j]*y for x,y in zip(v,a)]
        j=next((k for k,x in enumerate(v) if x),None)
        if j is None:continue
        v=[x/v[j] for x in v]
        for k,a in enumerate(M):
            if a[j]:M[k]=[x-a[j]*y for x,y in zip(a,v)]
        M.append(v);p.append(j);ids.append(h)
        if len(p)==m:break
    J=[k for k in range(m) if k not in p]
    R=inverse([[S[i][j] for j in p] for i in ids])
    N=[[F(i==j) for j in J] for i in range(m)]
    for k,i in enumerate(p):N[i]=[-M[k][j] for j in J]
    for b in product((-1,0,1),repeat=len(p)):
        x=[F(0) for _ in range(m)]
        for i,r in zip(p,R):x[i]=dot(r,b)
        if any(not x[i] and not any(N[i]) for i in range(m)):continue
        if all(dot(row,x) in {-1,0,1} for row in S):
            yield tuple(x),tuple(tuple(r) for r in N)
def test():
    assert sum(1 for _ in affine([(1,0),(0,1)],2))==4
    assert len(list(affine([(1,1)],2)))==3
    assert not list(affine([(1,0),(0,1),(1,1),(1,-1)],2))
    for k in (1,2,11,11344,11345):
        y,H,C=record(k); x,s,b=next(representatives(k))
        assert x==solve(y,s,b)
        assert all(dot(column(i),y)==0 for i in H)
    print('Exact generator checks passed.')
if __name__=='__main__':
    if len(sys.argv)>1 and sys.argv[1]=='restore':restore()
    elif len(sys.argv)>1 and sys.argv[1]=='test':test()
    else:
        k=int(sys.argv[1]) if len(sys.argv)>1 else 11345
        y,H,C=record(k)
        print('normal',y,'inside',len(H),'outside',len(C))
        x,s,b=next(representatives(k))
        print('column codes',s,'target',b,'solution',tuple(str(t) for t in x))
