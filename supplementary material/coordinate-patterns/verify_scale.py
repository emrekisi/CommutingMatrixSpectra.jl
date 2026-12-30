"""Cramer check using Q4_bases.tsv and the original Python determinant routines.
Run from the bundle directory with NumPy. No Julia output is read.
"""
import itertools as it
import numpy as np
from quad_verify import D,det,getbases
def norm(x): return x[...,0]**2-x[...,0]*x[...,1]+x[...,1]**2
def form(x,r):
    a,b=x[:,:,0],x[:,:,1]; c,d=r[:,:,0].T,r[:,:,1].T
    return a@c-b@d,a@d+b@c-b@d
def main():
    assert 7059-1-25*275 > 0 and (7059-1-25*275)**2>100*275
    _,Y=getbases()
    S=np.array(list(it.product(D,repeat=5)),np.int64)
    R=np.array([r for r in it.product(D,repeat=5) if next((c for c in r if c!=(0,0)),None)==(1,0)],np.int64)
    a,b=form(Y,R); N=a*a-a*b+b*b
    choices=[]; survived=0
    for row in N:
        candidates=np.flatnonzero((row>0)&(row*275<=row.max()))
        if not len(candidates):continue
        survived+=1
        P=list(it.combinations(np.flatnonzero(row==0),4))
        for j in candidates:
            for k in np.flatnonzero(row>=275*row[j]):
                choices.extend([(j,*p,k) for p in P])
    Z=R[np.array(choices)].swapaxes(1,2)
    print("Surviving normals and assignments:",survived,len(Z),flush=True)
    B=Z[:,:,:5,:].copy()
    d=det(B)
    V=[]
    for j in range(5):
        T=B.copy()
        T[:,:,j,:]=Z[:,:,5,:]
        V.append(det(T))
    V=np.stack(V,axis=1)
    ok=(norm(d)>0)&np.all(norm(V)>0,axis=1)
    V,d=V[ok],d[ok]
    hits=total=0; lambdas=set()
    for i in range(0,len(d),512):
        den=d[i:i+512]
        a,b=form(V[i:i+512],S)
        x=den[:,0,None]-a; y=den[:,1,None]-b
        diff=x*x-x*y+y*y-7059*norm(den)[:,None]
        assert diff.max()<=0
        total+=diff.size
        for j,k in zip(*np.where(diff==0)):
            hits+=1
            e,f=den[j]; n=e*e-e*f+f*f
            g=x[j,k]*(e-f)+y[j,k]*f; h=y[j,k]*e-x[j,k]*f
            assert g%n==0 and h%n==0
            lambdas.add((int(g//n),int(h//n)))
    assert hits>0 and lambdas=={(47,-50),(97,50)}
    print("Nonsingular all-nonzero solutions:",len(d))
    print("Tests of s, equality hits with repetitions, lambda pairs:",total,hits,sorted(lambdas))
    print("Maximum squared scale = 7059")
if __name__=="__main__":main()
