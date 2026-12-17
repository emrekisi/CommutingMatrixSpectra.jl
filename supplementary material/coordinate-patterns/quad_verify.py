"""Independent Q5 verification using the archived Q4 bases, with ordinary integers.
Run with Python 3 and numpy. Supply Q4_bases.tsv in the current directory, or LAA_SRC.
"""
import itertools as it, os, csv, math, pathlib, numpy as np
from fractions import Fraction as F
P=pathlib.Path
D=[(0,0),(1,0),(0,1),(-1,-1)]
def mul(u,v):
    a,b=u;c,d=v
    return a*c-b*d,a*d+b*c-b*d
def conj(u):a,b=u;return a-b,-b
def norm(u):a,b=u;return a*a-a*b+b*b
def ratio(t,u):
    a,b=mul(t,conj(u));d=norm(u)
    g=math.gcd(a,b,d)
    return a//g,b//g,d//g
def det(A):
    n=A.shape[1]
    x=np.zeros(len(A),dtype=np.int64);y=x.copy()
    for perm in it.permutations(range(n)):
        a=np.ones(len(A),dtype=np.int64);b=np.zeros(len(A),dtype=np.int64)
        for i,j in enumerate(perm):
            c,d=A[:,i,j,:].T
            a,b=a*c-b*d,a*d+b*c-b*d
        sign=(-1)**sum(perm[i]>perm[j] for i in range(n) for j in range(i+1,n))
        x+=sign*a;y+=sign*b
    return np.stack((x,y),axis=-1)
def getbases():
    name=P("Q4_bases.tsv")
    if not name.exists():
        p=P(os.environ["LAA_SRC"])/"results"/"quadripotent_4.tsv"
        v=[l.split('\t')[3].strip() for l in p.read_text().splitlines()[1:] if l.startswith("4\t")]
        name.write_text('\n'.join(v)+'\n',encoding="ascii")
    B=np.array([[[D[int(k)] for k in row] for row in line.split(',')] for line in name.read_text().splitlines()],dtype=np.int64)
    assert B.shape==(7701,4,5,2)
    Y=np.stack([(-1)**j*det(np.delete(B,j,axis=2)) for j in range(5)],axis=1)
    assert np.all(np.any(Y!=0,axis=-1))
    a,b=Y[:,None,:,0],Y[:,None,:,1]
    c,d=B[:,:,:,0],B[:,:,:,1]
    assert not (a*c-b*d).sum(2).any() and not (a*d+b*c-b*d).sum(2).any()
    return B,Y
def normalized(X):
    a,b=X
    return np.minimum(np.minimum(a*512+b,-b*512+a-b),(b-a)*512-a)
def vals(m):
    return set(tuple(map(int,x.split())) for x in P(f"Q{m}_coordinates.tsv").read_text().splitlines()[1:])
def checkfive():
    B,Y=getbases()
    # Use all 1024 rows, retaining one of each three associates only after evaluation.
    S=np.asarray(list(it.product(D,repeat=5)),np.int64)
    a,b=Y[:,:,0],Y[:,:,1]
    c,d=S[:,:,0].T,S[:,:,1].T
    YS=(a@c-b@d,a@d+b@c-b@d)
    V=normalized(YS);W,K=np.unique(V,return_inverse=True);K=K.reshape(V.shape)
    assert max(np.abs(x).max() for x in YS)<120 and W[-1]==0
    valsE=[(int((int(x)+256)//512),int((int(x)+256)%512-256)) for x in W[:-1]]
    R=np.zeros((len(W)-1,len(W)-1),np.bool_)
    for row in K:
        ids=np.unique(row)[:-1]
        R[np.ix_(ids,ids)]=True
    found=set()
    for i,j in np.argwhere(R):
        p=valsE[i]; q=valsE[j]
        for u in D[1:]:found.add(ratio(mul(u,p),q))
    V5=vals(5); assert found==V5 and len(found)==450642
    print("Q5 results from archived Q4 bases agree entry by entry:",len(found),flush=True)
    # Produce an explicit nonsingular Q5 extremizer, Cramer determinants.
    NN=YS[0]**2-YS[0]*YS[1]+YS[1]**2
    lo=np.min(np.where(NN>0,NN,10000000),axis=1);hi=NN.max(axis=1)
    assert np.all(hi<=819*lo) and np.any(hi==819*lo)
    for i in np.flatnonzero(hi==819*lo):
        u=S[np.flatnonzero(NN[i]==lo[i])[0]]; b=S[np.argmax(NN[i])]
        A=np.concatenate((u[:,None,:],B[i].transpose(1,0,2)),axis=1)
        assert all(tuple(v) in D for v in A.reshape(-1,2)) and all(tuple(v) in D for v in b)
        den=tuple(map(int,det(A[None,:])[0])); assert norm(den)>0
        x=[]
        for j in range(5):
            T=A.copy();T[:,j,:]=b
            x.append(ratio(tuple(map(int,det(T[None,:])[0])),den))
        if any(v[:2]==(0,0) for v in x):continue
        assert all(v in found for v in x)
        assert norm(x[0][:2])==819*x[0][-1]**2
        for r,t in zip(A,b):
            l=[mul(tuple(map(int,a)),(F(p,d),F(q,d))) for a,(p,q,d) in zip(r,x)]
            assert tuple(map(sum,zip(*l)))==tuple(t)
        lines=['basis_rows coded by 0,1,omega,omega^2 and target']+[''.join(str(D.index(tuple(z))) for z in r)+'\t'+str(D.index(tuple(t))) for r,t in zip(A,b)]+['determinant '+str(den),'coefficients (a,b,d) '+str(x)]
        P('Q5_example.txt').write_text('\n'.join(lines)+'\n',encoding='ascii'); print(*lines,sep='\n');break
    else:raise AssertionError
def checkheights():
    def unitmin(v):return min(mul(v,w) for w in D[1:])
    reps=sorted({unitmin((a,b)) for a in range(-40,41) for b in range(-40,41) if 0<norm((a,b))<=828},key=lambda x:(norm(x),x))
    for m in range(1,6):
        V=vals(m)
        def inv(z):a,b,d=z;return ratio((d,0),(a,b))
        assert all(inv(x) in V and (*conj(x[:2]),x[2]) in V and (*mul(x[:2],D[2]),x[2]) in V for x in V)
        N={F(norm(x[:2]),x[2]**2) for x in V}
        assert N=={F(*map(int,x.split())) for x in P(f'Q{m}_norms.tsv').read_text().splitlines()[1:]}
        g=-1; bad=set();real={F(a,d) for a,b,d in V if not b and a>0}
        for p in reps:
            if g>0 and norm(p)>g:break
            for q in reps:
                if norm(q)>norm(p): break
                x=ratio(p,q)
                if x not in V:bad.add(x);g=norm(p)
        pos=next((p,q) for q in range(1,100) for p in range(1,q+1) if F(p,q) not in real)
        print("Q",m,"complex",len(V),"square norms",len(N),"max squared",max(N),"first missing norm height",g,"example",min(bad),"real height",pos[1]-1,"real gap",pos, "negative counterexample",next((a for a in sorted(V,key=lambda a: (max(abs(a[0]),abs(a[1]),a[2]),a)) if (-a[0],-a[1],a[2]) not in V),None),flush=True)
if __name__=='__main__':
    checkfive()
    checkheights()
