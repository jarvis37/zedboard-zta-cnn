from board import *
import json
frames=Path('../pixels.bin').read_bytes()[:3072*200]
frames=[frames[i:i+3072] for i in range(0,len(frames),3072)]
ref=Path('../reference.bin').read_bytes()[:2000]
b=Board()
runs=[]
try:
 b.start()
 for piped in [False,True,True,False]:
  start=time.perf_counter()
  if piped:
   b.push(frames[0])
   out=[b.push(f) for f in frames[1:]]+[b.push()]
  else:out=[b.send(f) for f in frames]
  dt=time.perf_counter()-start
  assert b''.join(out)==ref
  runs.append(dict(pipelined=piped,images=len(out),seconds=dt,fps=len(out)/dt,errors=0))
  print(runs[-1],flush=True)
finally:b.close()
Path('replay.json').write_text(json.dumps(runs,indent=2))
