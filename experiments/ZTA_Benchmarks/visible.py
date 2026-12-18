import sys,time,json,threading
from pathlib import Path
p=Path(__file__).resolve().parent/'pipeline'
sys.path.insert(0,str(p))
import live as a
import numpy as np
done=[];shown=[];light=[];delays=[];orig=a.Board.push;show=a.show
def push(self,x=None):
 out=orig(self,x)
 if out is not None and x is not None:done.append(time.perf_counter())
 return out
a.Board.push=push
def paint(w,img,n):
 show(w,img,n)
 if img is not None and n==128:
  light.append(float(img.mean()))
  a.root.update_idletasks()
  shown.append(time.perf_counter())
a.show=paint
def check():
 if not a.busy:
  print(a.metrics.cget('text'),flush=True)
  a.close()
 elif shown and time.perf_counter()-shown[0]>63:a.close()
 else:a.root.after(100,check)
a.root.title("ZedBoard  |  60 second FPS test  |  Esc to stop")
a.toggle()
check()
a.root.mainloop()
print('frames',len(shown),len(done),a.closing,flush=True)
if not shown or shown[-1]-shown[0]<62:sys.exit('incomplete')
start=shown[0]+3
def rate(data):
 return [sum(start+20*i<=x<start+20*(i+1) for x in data)/20 for i in range(3)]
r=dict(completed=rate(done),gui=rate(shown),mean_pixel=np.mean(light),p95_gui_interval_ms=np.percentile(np.diff([t for t in shown if start<=t<start+60])*1000,95))
print(r)
Path(__file__).with_name('visible.json').write_text(json.dumps(r))
