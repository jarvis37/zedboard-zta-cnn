"""Run from this directory on Windows. Only the Live button resets the board."""
import tkinter as tk, subprocess, threading, queue, os, re
from pathlib import Path
from PIL import Image, ImageTk
import numpy as np
os.chdir(Path(__file__).resolve().parent)
names='Airplane Automobile Bird Cat Deer Dog Frog Horse Ship Truck'.split()
pixels=np.memmap('pixels.bin','u1','r',shape=(10000,3,32,32))
labels=np.fromfile('labels.bin','u1')
saved=np.fromfile('scores.bin','u1').reshape(10000,10)
root=tk.Tk()
root.title('ZTA-CNN   /   ZedBoard')
root.configure(bg='#102436')
def label(t,size,color='#edf6ff'):
 a=tk.Label(root,text=t,font=('Segoe UI',size,'bold'),fg=color,bg='#102436')
 a.pack(padx=20,pady=5)
 return a
label('ZTA-CNN   /   CIFAR-10',20)
status=label('Saved board results',12,'#6edbd1')
photo=label('',10)
result=label('',16)
bars=tk.Canvas(root,width=500,height=156,bg='#102436',highlightthickness=0)
bars.pack()
row=tk.Frame(root,bg='#102436');row.pack(pady=8)
idx=tk.IntVar(value=0)
def index():
 try:return min(9999,max(0,idx.get()))
 except tk.TclError:return 0
def render(i,s,mode):
 idx.set(i)
 img=Image.fromarray(pixels[i].transpose(1,2,0)).resize((224,224),Image.Resampling.NEAREST)
 photo.image=ImageTk.PhotoImage(img);photo.configure(image=photo.image)
 status.configure(text=mode)
 result.configure(text=f'Predicted   {names[s.argmax()]}     /     Actual   {names[labels[i]]}')
 bars.delete('all')
 for j,k in enumerate(np.argsort(-s.astype(int),kind='stable')[:5]):
  y=15+27*j
  bars.create_text(15,y,text=names[k],fill='white',anchor='w',font=('Segoe UI',11))
  bars.create_rectangle(135,y-6,135+int(s[k])*1.1,y+6,fill='#4ed4bd' if j==0 else '#5686ae',outline='')
  bars.create_text(470,y,text=str(s[k]),fill='white',anchor='e')
 bars.create_text(250,150,text='Top five raw model scores (0?255)',fill='#a7c1d4')
def replay():
 i=index();render(i,saved[i],'Saved board results')
q=queue.Queue()
def worker(i):
 try:
  path=Path('demo_scores.bin')
  if path.exists():path.unlink()
  pixels[i].tofile('demo.bin')
  tool=os.environ.get('XSDB',r'S:\Xilinx\2025.2\Vitis\bin\xsdb.bat')
  with open('live.log','w') as f:
   subprocess.run([tool,'validate.tcl','demo'],stdout=f,stderr=subprocess.STDOUT,check=True,timeout=120,creationflags=subprocess.CREATE_NO_WINDOW)
  log=Path('live.log').read_text(errors='replace')
  if 'Complete 1' not in log:raise ValueError()
  s=np.fromfile(path,'u1',count=10)
  if len(s)!=10:raise ValueError()
  match=np.array_equal(s,saved[i])
  q.put((i,s,'Live JTAG   /   '+('matches saved scores' if match else 'scores differ from saved run')))
 except Exception:q.put(None)
def poll():
 if q.empty():root.after(100,poll);return
 r=q.get()
 if r:render(*r)
 else:status.configure(text='Live run failed. See live.log. No live scores shown.')
 for a in row.winfo_children():a.configure(state='normal')
def live():
 i=index();replay()
 result.configure(text='Waiting for hardware?');bars.delete('all')
 status.configure(text='Running on ZedBoard via JTAG')
 for a in row.winfo_children():a.configure(state='disabled')
 threading.Thread(target=worker,args=(i,),daemon=True).start();poll()
tk.Spinbox(row,from_=0,to=9999,textvariable=idx,width=7,font=('Segoe UI',12)).pack(side='left')
for name,fn in [('Show saved',replay),('Random',lambda:(idx.set(int(np.random.randint(10000))),replay())),('Live JTAG',live)]:
 tk.Button(row,text=name,command=fn,font=('Segoe UI',11)).pack(side='left',padx=4)
label('Live JTAG resets the idle board and reloads FPGA and DDR.',10,'#a7c1d4')
replay()
root.mainloop()

