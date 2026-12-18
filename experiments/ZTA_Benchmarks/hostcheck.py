import os
os.environ["OPENBLAS_NUM_THREADS"]="3"
import struct as s
b=open('model.bin','rb').read()[:297552]
def u(p):return s.unpack_from('<I',b,p)[0]
def ref(p):return p+u(p)
def field(p,n):
 v=p-s.unpack_from('<i',b,p)[0]
 h=lambda x:s.unpack_from('<H',b,x)[0]
 a=4+2*n
 return p+h(v+a) if a<h(v) and h(v+a) else 0
def vec(p,n):
 f=field(p,n)
 if not f:return []
 a=ref(f)
 return list(range(a+4,a+4+4*u(a),4))
def ints(p,n):return [u(i) for i in vec(p,n)]
def tabs(p,n):return [ref(i) for i in vec(p,n)]
m=ref(0)
g=tabs(m,2)[0]
ts=tabs(g,0)
codes=[b[field(t,0)] if field(t,0) else 0 for t in tabs(m,1)]
def scalar(p,i):return u(field(p,i)) if field(p,i) else 0
def q(t):
 a=ref(field(t,4))
 return [s.unpack_from('<f',b,i)[0] for i in vec(a,2)],[s.unpack_from('<q',b,i)[0] for i in vec(a,3)[::2]]
def buf(t):
 a=tabs(m,4)[scalar(t,2)]
 return ref(field(a,0))+4 if field(a,0) else 0
import math,numpy as np
def predict(x):
 layers=[]
 checks=[]
 for op in tabs(g,3):
  ids=ints(op,1)
  if len(ids)==1:
   x=(x.sum((1,2),keepdims=True)+32)//64
   continue
  if len(ids)!=3:continue
  a,w,d=[ts[i] for i in ids]
  y=ts[ints(op,2)[0]]
  n,k,_,c=ints(w,0)
  stride=scalar(ref(field(op,4)),1)
  size=x.shape[1]
  pad=int(k==3 and stride==1)
  f,e=math.frexp(q(a)[0][0]*q(w)[0][0]/q(y)[0][0])
  mult=round(f*2**31)
  z=q(y)[1][0]
  layers.append([size,c,n,k,stride,pad,buf(w),buf(d),mult,-e,z])
  W=np.frombuffer(b,'u1',n*k*k*c,buf(w)).reshape(n,-1).astype('int32')-128
  B=np.frombuffer(b,'<i4',n,buf(d))
  p=np.pad(x,((0,0),(pad,k-1-pad),(pad,k-1-pad),(0,0)))
  X=np.lib.stride_tricks.sliding_window_view(p,(k,k),axis=(1,2))[:,::stride,::stride].transpose(0,1,2,4,5,3).reshape(-1,k*k*c)
  v=np.rint(X.astype(float)@W.T).astype('int64')+B
  v=v*mult+2**(30-e)
  x=np.clip((v>>(31-e))+z,0,255).reshape(len(x),size//stride,size//stride,n).astype('int32')
 
 return x.reshape(len(x),10).astype('u1')
pixels=np.fromfile('pixels.bin','u1').reshape(-1,3,32,32).transpose(0,2,3,1)
with open('reference.bin','wb') as f:
 for i in range(0,len(pixels),40):
  predict(pixels[i:i+40].astype('int32')).tofile(f)
  if i%1000==0: print(i,flush=True)

