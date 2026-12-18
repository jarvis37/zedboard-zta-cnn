import subprocess, threading, queue, time, os
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
class Board:
 def __init__(self):
  self.q=queue.Queue()
  self.seq=0
  self.pending=False
  self.p=subprocess.Popen([os.environ.get('ZTA_XSDB', r'S:\Xilinx\2025.2\Vitis\bin\xsdb.bat'),'stream.tcl'],stdin=-1,stdout=-1,stderr=-2,text=True,errors='replace',creationflags=subprocess.CREATE_NO_WINDOW)
  threading.Thread(target=self.read,daemon=True).start()
 def read(self):
  for line in self.p.stdout:self.q.put(line.strip())
  self.q.put(None)
 def wait(self,key,timeout):
  end=time.monotonic()+timeout
  log=[]
  while True:
   try:s=self.q.get(timeout=max(0,end-time.monotonic()))
   except queue.Empty:s=None
   if s is None:raise RuntimeError('Check J17 and board power. '+str(log[-6:])[:400])
   if s.startswith(key):return s
   if s:log.append(s[:100])
 def push(self,x=None):
  if x is None and not self.pending:raise RuntimeError('Nothing to drain')
  if x is not None and len(x)!=3072:raise ValueError('Bad frame size')
  self.p.stdin.write(('DRAIN' if x is None else x.hex())+'\n')
  self.p.stdin.flush()
  if not self.pending:
   self.wait('PRIMED',6)
   self.pending=True
   return None
  self.pending=x is not None
  self.seq+=1
  r=list(map(int,self.wait('RESULT ',6).split()[1:]))
  if len(r)!=11 or r[0]!=self.seq:raise RuntimeError('Invalid reply')
  return bytes(r[1:])
 def send(self,x):
  if self.pending:raise RuntimeError('Drain previous frame first')
  self.push(x)
  return self.push()
 def start(self):
  self.wait('READY',50)
  if self.send(Path('demo.bin').read_bytes())!=bytes([65,43,39,255,47,87,60,78,42,66]):raise RuntimeError('Self-test failed')
 def close(self):
  try:
   self.p.stdin.write('QUIT\n')
   self.p.stdin.close()
  except OSError:pass
  try:self.p.wait(7)
  except subprocess.TimeoutExpired:subprocess.run(['taskkill','/PID',str(self.p.pid),'/T','/F'],creationflags=subprocess.CREATE_NO_WINDOW)
if __name__=='__main__':
 b=Board()
 try:
  b.start()
  print('PASS')
 finally:b.close()
