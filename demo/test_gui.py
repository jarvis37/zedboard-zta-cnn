import live as app
from pathlib import Path
import numpy as np
app.root.withdraw()
class Dummy:
 def release(self):pass
app.camera=Dummy
data=np.fromfile('../pixels.bin','u1',count=3072*100).reshape(100,3,32,32)
ref=np.fromfile('../reference.bin','u1').reshape(-1,10)
i=0
def frame(_):
 global i
 x=data[i%100]
 i+=1
 return x.transpose(1,2,0),x.transpose(1,2,0),x.tobytes()
app.frame=frame
original=app.events.put
valid=0
def put(msg):
 global valid
 if msg[0]=='frame':
  _,small,scores,_,_=msg[1]
  match=np.where(np.all(data==small.transpose(2,0,1),axis=(1,2,3)))[0]
  if len(match)!=1 or scores!=ref[match[0]].tobytes():raise ValueError('misaligned')
  valid+=1
 original(msg)
app.events.put=put
def check():
 if not app.busy or app.count>=30:
  print(app.count,valid,app.metrics.cget("text"),flush=True)
  app.close()
 else:app.root.after(100,check)
app.toggle()
check()
app.root.mainloop()
assert not app.busy and valid>=30
print("PASS")
