from camera import *
import tkinter as tk
from PIL import Image,ImageTk
import threading,queue,time
names='Airplane Automobile Bird Cat Deer Dog Frog Horse Ship Truck'.split()
bg='#101923'
mint='#64e3c0'
root=tk.Tk()
root.title('ZedBoard   /   Pipelined classification')
root.configure(bg=bg,padx=24,pady=18)
def label(parent,s,size=12,color='#edf5ff'):
 return tk.Label(parent,text=s,font=('Segoe UI',size,'bold'),bg=bg,fg=color,anchor='w')
label(root,'ZTA  /  CIFAR-10     +     ZEDBOARD   XC7Z020',12,mint).pack(fill='x')
status=label(root,'Ready to connect',16)
status.pack(fill='x',pady=8)
body=tk.Frame(root,bg=bg)
body.pack()
preview=label(body,'')
preview.grid(row=0,column=0)
side=tk.Frame(body,bg=bg,width=280,height=384)
side.grid(row=0,column=1,padx=(20,0))
side.pack_propagate(False)
label(side,'MODEL INPUT    /    32 x 32 RGB',10,mint).pack(fill='x')
smallview=label(side,'')
smallview.pack(anchor='w',pady=6)
label(side,'TOP 5    /    RAW SCORES',10,mint).pack(fill='x')
rows=[]
for i in range(5):
 row=label(side,'-',17 if not i else 13,mint if not i else '#d3deeb')
 row.pack(fill='x')
 rows.append(row)
metrics=label(root,'Center one object in the square.',11)
metrics.pack(fill='x',pady=6)
label(root,'Every frame gets one of ten labels, even when the object is outside CIFAR-10.',10,'#9cafc4').pack(fill='x')
def show(widget,a,n):
 im=Image.fromarray(a) if a is not None else Image.new('RGB',(n,n),'#1b2b3c')
 widget.img=ImageTk.PhotoImage(im.resize((n,n),Image.Resampling.NEAREST if n==128 else Image.Resampling.BILINEAR))
 widget.configure(image=widget.img)
def clear():
 show(preview,None,384)
 show(smallview,None,128)
 for r in rows:r.config(text='-')
clear()
events=queue.Queue(2)
stop=threading.Event()
busy=closing=False
count=0
def worker():
 b=cap=None
 try:
  b=Board()
  b.start()
  if stop.is_set():return
  cap=camera()
  start=time.perf_counter()
  n=0
  prev=None
  while not stop.is_set():
   rgb,small,x=frame(cap)
   t=time.perf_counter()
   scores=b.push(x)
   if prev is not None:
    now=time.perf_counter()
    n+=1
    last,lastsmall,submitted=prev
    if not events.full():events.put(('frame',(last,lastsmall,scores,n/(now-start),1000*(now-submitted))))
   prev=rgb,small,t
  if b.pending:b.push()
 except Exception as e:events.put(('error',str(e)))
 finally:
  if cap is not None:cap.release()
  try:
   if b:b.close()
  finally:events.put(('done',None))
def toggle():
 global busy,count
 if busy:
  stop.set()
  button.config(state='disabled')
  status.config(text='Stopping...')
  clear()
  return
 stop.clear()
 busy=True
 count=0
 button.config(text='Stop camera')
 status.config(text='Programming FPGA and checking test image...')
 metrics.config(text='Keep J17 connected. Startup takes about 15 seconds.')
 threading.Thread(target=worker,daemon=True).start()
def close():
 global closing
 closing=True
 if busy:toggle()
 else:root.destroy()
def tick():
 global busy,count
 while not events.empty():
  kind,v=events.get()
  if kind=='done':
   busy=False
   clear()
   if closing:
    root.destroy()
    return
   button.config(text='Start camera',state='normal')
   if stop.is_set():
    status.config(text='Camera stopped')
    metrics.config(text='Ready to reconnect')
  elif kind=='error':
   status.config(text='Connection interrupted')
   metrics.config(text=v,wraplength=650,justify='left')
  elif not stop.is_set():
   rgb,sm,s,fps,ms=v
   count+=1
   show(preview,rgb,384)
   show(smallview,sm,128)
   status.config(text='Low light   /   Check shutter and lighting' if sm.mean()<30 else 'Live   /   Center one object')
   for r,k in zip(rows,sorted(range(10),key=lambda k:-s[k])):
    r.config(text=f'{names[k]}    {s[k]}')
   metrics.config(text=f'{fps:.1f} classifications/s     |     {ms:.1f} ms from submission     |     Preview {count}')
 root.after(15,tick)
button=tk.Button(root,text='Start camera',command=toggle,font=('Segoe UI',12,'bold'),bg=mint,fg=bg,relief='flat',pady=7)
button.pack(fill='x',pady=10)
root.protocol('WM_DELETE_WINDOW',close)
root.bind('<Escape>',lambda e:close())
tick()
if __name__=='__main__':root.mainloop()
