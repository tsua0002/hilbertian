"""Evaluate a saved numerical solution at random points; report norms and angles."""
import sys, numpy as np
A=np.load(sys.argv[1]); p=int(sys.argv[2]); m,n=A.shape
rng=np.random.default_rng(0); X=rng.standard_normal((2000,n))
lhs=((X@A.T)**p).sum(1); rhs=(X**2).sum(1)**(p//2)
print(sys.argv[1], 'max rel err', np.max(np.abs(lhs-rhs)/rhs))
nr=np.linalg.norm(A,axis=1); print('norms min/max', nr.min(), nr.max())
U=A/nr[:,None]; G=np.abs(U@U.T)-np.eye(m); print('max |cos| between distinct', G.max())
print('distinct norm values (rounded 1e-6):', len(np.unique(np.round(nr**p,6))))
