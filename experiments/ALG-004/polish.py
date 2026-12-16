"""Polish a numerical solution with Levenberg-Marquardt on point-evaluation residuals."""
import sys, numpy as np
from math import comb
from scipy.optimize import least_squares
A=np.load(sys.argv[1]); p=int(sys.argv[2]); m,n=A.shape
rng=np.random.default_rng(1); D=comb(n+p-1,p); X=rng.standard_normal((3*D,n)); X/=np.linalg.norm(X,axis=1,keepdims=True)
def res(v):
    B=v.reshape(m,n); return ((X@B.T)**p).sum(1)-1.0
def jac(v):
    B=v.reshape(m,n); Y=X@B.T; J=p*(Y**(p-1))[:,:,None]*X[:,None,:]; return J.reshape(len(X),m*n)
r=least_squares(res,A.ravel(),jac=jac,method='lm',xtol=1e-15,ftol=1e-15,gtol=1e-15,max_nfev=2000)
B=r.x.reshape(m,n)
Z=np.random.default_rng(7).standard_normal((5000,n)); Z/=np.linalg.norm(Z,axis=1,keepdims=True)
print(sys.argv[1],'max |residual| on 5000 fresh unit vectors:', np.max(np.abs(((Z@B.T)**p).sum(1)-1)))
sv=np.linalg.svd(jac(r.x),compute_uv=False); print('jacobian rank (tol 1e-8):', (sv>1e-8*sv[0]).sum(), 'of', m*n, 'forms dim', D)
np.save(sys.argv[1].replace('.npy','_polished.npy'),B)
