"""Deterministic combinatorial and exact discrete regressions, not SU(2) Gibbs data."""
from itertools import product, combinations
from collections import defaultdict, deque
from fractions import Fraction
from random import Random
import json

def lattice(L,d):
    vs=list(product(range(L),repeat=d))
    def step(v,i):
        w=list(v); w[i]=(w[i]+1)%L; return tuple(w)
    es=[(v,i) for v in vs for i in range(d)]
    ends={e:(e[0],step(*e)) for e in es}
    pls=[[(v,i),(step(v,i),j),(step(v,j),i),(v,j)]
         for v in vs for i,j in combinations(range(d),2)]
    neigh=defaultdict(set)
    for p in pls:
        for e in p: neigh[e].update(set(p)-{e})
    seam={e for e in es if e[1]==0 and e[0][0]==L-1}
    circles=[set(((k,)+v,0) for k in range(L)) for v in product(range(L),repeat=d-1)]
    return vs,es,ends,pls,neigh,seam,circles

def check_signs(L,d,number=None):
    vs,es,ends,pls,neigh,seam,circles=lattice(L,d)
    assert max(map(len,neigh.values()))<=6*(d-1)
    rng=Random(20261229+L+d)
    samples=product((0,1),repeat=len(vs)) if number is None else (
        [rng.randrange(2) for _ in vs] for _ in range(number))
    trials=0; min_witness=len(es)
    for choices in samples:
        signs=dict(zip(vs,choices))
        F={e for e,(x,y) in ends.items() if ((e in seam)^bool(signs[x]^signs[y]))}
        assert all(len(set(p)&F)%2==0 for p in pls)
        assert all(len(c&F)%2==1 for c in circles)
        remain=set(F); comps=[]
        while remain:
            e=remain.pop(); stack=[e]; C={e}
            while stack:
                new=neigh[stack.pop()]&remain
                remain.difference_update(new); C.update(new); stack.extend(new)
            comps.append(C)
        witness=[]
        for C in comps:
            assert all(len(set(p)&C)%2==0 for p in pls)
            parities={len(c&C)%2 for c in circles}
            assert len(parities)==1
            if parities=={1}: witness.append(C)
        assert witness
        m=len(circles)
        assert all(len(C)>=m for C in witness)
        min_witness=min(min_witness,min(map(len,witness)))
        # Explicit connected m-subset in one witness.
        C=witness[0]; subset={next(iter(C))}
        while len(subset)<m:
            new=set().union(*(neigh[e] for e in subset))&C-subset
            assert new; subset.add(next(iter(new)))
        assert len(subset)==m
        trials+=1
    return {'L':L,'dimension':d,'trials':trials,'minimum_observed_witness':min_witness,
            'required_area':len(circles),'maximum_adjacency_degree':max(map(len,neigh.values()))}

def deletion():
    # Q8 unit coordinate quaternions as an exact reflection-symmetric analogue.
    spins=[tuple(s if j==i else 0 for j in range(4)) for i in range(4) for s in (-1,1)]
    def dot(x,y):return sum(a*b for a,b in zip(x,y))
    trials=assignments=0
    for n,edges in [(3,[(0,1),(1,2),(2,0)]),(4,[(0,1),(1,2),(2,3),(3,0),(0,2)])]:
        M=len(edges)
        for a in (2,3):
            a=Fraction(a); sums=[Fraction(0) for _ in range(1<<M)]
            directly=[Fraction(0) for _ in sums]
            for g in product(spins,repeat=n):
                ex=[dot(g[x],g[y]) for x,y in edges]
                full=a**sum(ex)
                for mask in range(1<<M):
                    deleted=[i for i in range(M) if (mask>>i)&1]
                    sums[mask]+=a**(sum(ex)-sum(ex[i] for i in deleted))
                    directly[mask]+=full*a**(-sum(1+ex[i] for i in deleted))
                assignments+=1
            for mask,zdel in enumerate(sums):
                r=mask.bit_count()
                assert zdel<=sums[0]
                assert directly[mask]==a**(-r)*zdel
                assert directly[mask]/sums[0]<=a**(-r)
                trials+=1
    return {'discrete_exact_deletion_checks':trials,'spin_assignments':assignments,
            'warning':'Q8 subgroup analogue only, not Haar measure'}

if __name__=='__main__':
    print(json.dumps({'topology':[check_signs(3,2),check_signs(3,3,512),check_signs(4,3,512)],
                      'deletion':deletion(),'verdict':'PASS'},indent=2))
