"""Integrate a synchronized DC power trace for a known number of inferences."""
import argparse,csv,math,json
def integrate(path,n,baseline=None):
 if n<1:raise ValueError("count must be positive")
 with open(path,encoding="utf-8-sig",newline="") as f:
  rows=list(csv.DictReader(f))
 if len(rows)<2:raise ValueError("Need at least two samples including both interval endpoints")
 energy=0
 for i,row in enumerate(rows):
  t,v,a=(float(row[k]) for k in ('seconds','volts','amps'))
  if not all(map(math.isfinite,[t,v,a])) or v<=0 or a<0:raise ValueError("Check units and samples")
  p=v*a
  if i:
   if t<=prev:raise ValueError("Times must increase strictly")
   energy+=(p+old)*(t-prev)/2
  else:start=t
  old,prev=p,t
 dt=t-start
 result=dict(samples=len(rows),inferences=n,seconds=dt,mean_W=energy/dt,total_J=energy,mJ_per_image=energy*1000/n,images_per_second=n/dt)
 if baseline is not None:
  if not math.isfinite(baseline) or baseline<0:raise ValueError("Invalid baseline")
  result["incremental_mJ_per_image"]=(energy-baseline*dt)*1000/n
 return result
if __name__=="__main__":
 parser=argparse.ArgumentParser(description=__doc__)
 parser.add_argument('trace')
 parser.add_argument('count',type=int)
 parser.add_argument('--idle',type=float,help='Optional separately measured idle watts for this configuration')
 args=parser.parse_args()
 print(json.dumps(integrate(args.trace,args.count,args.idle),indent=2))
