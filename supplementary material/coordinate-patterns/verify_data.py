"""Check the 104729 T7 witnesses, a fixed-vector Q5 example and balanced digits."""
from pathlib import Path
from fractions import Fraction as F
from itertools import product
from math import gcd, lcm
from quad_verify import mul,norm,D
import csv, numpy as np
P=Path
def batch(rows):
    # Vectorized exact Bareiss determinants with pivoting. Entries of the input lie in {-1,0,1}.
    n=len(rows)
    A=np.array([list(map(int,r[2].replace(';',',').split(','))) for r in rows],np.int64).reshape(-1,7,7)
    b=np.array([list(map(int,r[3].split(','))) for r in rows],np.int64)
    assert np.abs(A).max()==1 and np.abs(b).max()<=1
    numbers=[list(map(F,r[1].split(','))) for r in rows]
    assert all(z[0]==F(r[0]) and all(z) for z,r in zip(numbers,rows))
    scale=[lcm(*(t.denominator for t in z)) for z in numbers]
    v=np.array([[int(t*S) for t in z] for S,z in zip(scale,numbers)],np.int64)
    assert np.all((A@v[:,:,None])[:,:,0]==b*np.array(scale,np.int64)[:,None])
    old=np.ones(n,dtype=np.int64)
    for i in range(6):
        k=np.argmax(A[:,i:,i]!=0,axis=1)+i
        idx=np.arange(n)
        temp=A[idx,k].copy(); A[idx,k]=A[:,i]; A[:,i]=temp
        new=A[:,i,i].copy();assert np.all(new)
        M=A[:,i+1:,i+1:]*new[:,None,None]-A[:,i+1:,i,None]*A[:,i,None,i+1:]
        assert np.all(M%old[:,None,None]==0)
        A[:,i+1:,i+1:]=M//old[:,None,None]
        old=new
    assert np.all(np.abs(A[:,6,6])==np.array([int(r[-1]) for r in rows])) and np.all(A[:,6,6])
    return set(z[0] for z in numbers)
def verify():
    V=set()
    with open("T7_witnesses.tsv",encoding="ascii") as f:
        r=csv.reader(f,delimiter='\t');next(r)
        buf=[]
        for row in r:
            buf.append(row)
            if len(buf)==2048:V.update(batch(buf));buf=[]
        if buf:V.update(batch(buf))
    assert V=={F(*map(int,line.split())) for line in P("T7_magnitudes.tsv").read_text().splitlines()[1:]}
    assert len(V)==104729 and F(89,91) in V and F(355,361) not in V and F(359,361) not in V
    print("Independent exact check of all",len(V),"T7 systems, determinants and solutions passed.")
    win=P("T7_scaling.tsv").read_text().splitlines()[1].split('\t');batch([win])
    assert 1+sum(abs(F(z)) for z in win[1].split(','))==1820
    print("T7 scaling factor = 1820. Example lower bound for M14 =",1820*454)
    x=[(-30,-3),(-2,-10),(10,12),(-14,-19),(5,7)]
    def E(t,s):
        return tuple(t[k]-sum(mul(i,j)[k] for i,j in zip(s,x)) for k in range(2))
    n,y,t,s=max((norm(E(t,s)),E(t,s),t,s) for s in product(D,repeat=5) for t in D)
    assert n==4617 and y==(63,-9)
    print("Q5 fixed-vector example",y,"squared modulus",n,"delta",t,"s",s)
    print("For the global maximum in Proposition 4.7, run verify_scale.py or verify_scale5.jl.")
    sums={tuple(sum(v[j] for v in r) for j in (0,1)) for r in product(D,repeat=3)}
    assert all(x in sums for x in product((-1,0,1),repeat=2))
    print("All nine balanced Eisenstein digits occur in D+D+D.")
    for k in range(1,9):
        h=(3**k-1)//2
        assert {sum(a*3**i for i,a in enumerate(t)) for t in product((-1,0,1),repeat=k)}==set(range(-h,h+1))
    print("Balanced ternary interval checked for k=1,...,8.")
if __name__=="__main__":verify()
