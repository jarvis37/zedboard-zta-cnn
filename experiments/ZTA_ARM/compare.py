from pathlib import Path
import hashlib, re, json, csv
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.backends.backend_pdf import PdfPages
def log(name):
 raw=Path(name).read_bytes()
 return raw.decode('utf-16' if raw.startswith(b'\xff\xfe') else 'utf8')
def fnv(path):
 h=2166136261
 for v in Path(path).read_bytes():h=(h^v)*16777619&0xffffffff
 return f'{h:08X}'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
hashes={p:sha(p) for p in ['model.bin','pixels.bin','labels.bin','ps7_init.tcl','reference.bin']}
assert hashes['model.bin']=='e140980e6a5cb9653f99065fc69c0c2c83f052ab21fc836618c1c4a3ad539cce'
assert hashes['pixels.bin']=='177777c33ba79825320efa646ad04a94bdc3c80e4ebE3bd21724f8cdfd4b9d56'.lower()
xhash=fnv('pixels.bin')
labels=np.fromfile('labels.bin','u1')
assert (np.bincount(labels)==1000).all()
def scores(p):return np.fromfile(p,'u1').reshape(10000,10)
ref=scores('reference.bin')
result={'sha256':hashes}
outputs=[]
for name in ['arm','zta']:
 text=log(name+'.log')
 assert 'Complete 10000' in text
 assert (xhash,fnv(name+'_scores.bin'))==tuple(re.search(r'FNV (\w+) (\w+)',text).groups())
 ms=int(re.search(r'Elapsed (\d+) ms',text)[1])
 arr=scores(name+'_scores.bin')
 outputs.append(arr)
 ranks=np.argsort(-arr.astype(int),axis=1,kind='stable')
 result[name]=dict(elapsed_ms=ms,ms_per_image=ms/10000,images_per_second=1e7/ms,correct=int((ranks[:,0]==labels).sum()),top1_percent=round(100*(ranks[:,0]==labels).mean(),2),top5_percent=round(100*(ranks[:,:5]==labels[:,None]).any(axis=1).mean(),2),mismatches_vs_host=int((arr!=ref).sum()))
a,z=outputs
result['score_differences']=int((a!=z).sum())
result['class_differences']=int((a.argmax(1)!=z.argmax(1)).sum())
arm,zta=result['arm'],result['zta']
ratio=arm['elapsed_ms']/zta['elapsed_ms']
result['zta_speedup']=ratio
cycles=np.fromfile('arm_cycles.bin','<u4').reshape(10000,7)
assert np.all(cycles>0)
means=cycles.mean(axis=0)
result['arm_mean_layer_cycles']=means.tolist()
with open('layer_cycles.csv','w',newline='') as f:
 w=csv.writer(f);w.writerow(['image']+['conv'+str(i+1) for i in range(7)])
 for i,row in enumerate(cycles):w.writerow([i,*row])
with open('predictions.csv','w',newline='') as f:
 w=csv.writer(f);w.writerow(['index','label','ARM','ZTA','equal_scores']+[f'{m}_{j}' for m in ['arm','zta'] for j in range(10)])
 for i in range(10000):w.writerow([i,labels[i],a[i].argmax(),z[i].argmax(),int(np.array_equal(a[i],z[i])),*a[i],*z[i]])
Path('comparison.json').write_text(json.dumps(result,indent=2))
print(arm,zta,ratio,result['score_differences'],means)
ink='#112e45';soft='#45647a';teal='#00796f';blue='#325eab'
plt.rcParams.update({'font.family':'DejaVu Sans','text.color':ink,'ytick.color':ink,'xtick.color':soft})
def page(title,sub,num):
 f=plt.figure(figsize=(16,9))
 f.text(.06,.925,'ZEDBOARD    /    ZTA-CNN     \u2022     CIFAR-10',color=teal,fontsize=15,weight='bold')
 f.text(.94,.925,f'{num}   /   2',ha='right',color=soft,fontsize=14)
 f.text(.06,.813,title,fontsize=32,weight='bold')
 f.text(.06,.745,sub,fontsize=17,color=soft)
 return f
with PdfPages('comparison.pdf') as pdf:
 f=page(f'ZTA reached {ratio:.2f}\u00d7 single-core ARM throughput',f"10,000 test images   \u2022   {100000-result['score_differences']:,} of 100,000 scores matched across both implementations",1)
 for i,(key,label) in enumerate([('ms_per_image','Mean time per image (ms)'),('images_per_second','Throughput (images/s)')]):
  x=.06+.47*i
  f.text(x,.633,label,fontsize=19,weight='bold')
  ax=f.add_axes([x+.095,.392,.30,.20])
  vals=[arm[key],zta[key]]
  ax.barh([1,0],vals,color=[blue,teal],height=.53)
  ax.set_yticks([1,0],['ARM NEON','ZTA'],fontsize=15)
  for v,y in zip(vals,[1,0]):ax.text(v+.025*max(vals),y,f'{v:.2f}',va='center',fontsize=16,weight='bold')
  ax.set_xticks([]);ax.spines[:].set_visible(False);ax.set_xlim(0,1.26*max(vals));ax.tick_params(length=0)
 for i,(label,value) in enumerate([('ARM top-1 accuracy',arm['top1_percent']),('ZTA top-1 accuracy',zta['top1_percent']),('ARM top-5 accuracy',arm['top5_percent']),('ZTA top-5 accuracy',zta['top5_percent'])]):
  x=.06+.23*i;f.text(x,.274,label,fontsize=15,color=soft);f.text(x,.202,f'{value:.2f}%',weight='bold',fontsize=23)
 f.text(.06,.09,'One full run per implementation. Timing includes initialization with the data in DDR and excludes JTAG transfers.',fontsize=14,color=soft)
 f.text(.06,.052,'ARM uses Vitis GCC with NEON and caches. ZTA uses four accelerator cores with RISC-V control. No power measurements.',fontsize=13,color=soft)
 f.savefig('comparison.png',dpi=135);pdf.savefig(f);plt.close(f)
 f=page('Which layers cost the most on ARM?', 'Mean Cortex-A9 cycles per image for each convolution, including input preparation and requantization.',2)
 ax=f.add_axes([.16,.18,.73,.48]);vals=means/1e6
 ax.barh(range(7),vals,color=[teal if i==np.argmax(vals) else blue for i in range(7)],height=.62)
 ax.set_yticks(range(7),[f'Conv {i+1}' for i in range(7)],fontsize=15);ax.invert_yaxis()
 ax.set_xticks([]);ax.spines[:].set_visible(False);ax.tick_params(length=0)
 ax.set_xlim(0,1.28*max(vals))
 for i,v in enumerate(vals):ax.text(v+.02*max(vals),i,f'{v:.3f} M    ({100*v/sum(vals):.1f}%)',va='center',fontsize=14)
 f.text(.06,.08,'Percentages refer to the sum of convolution cycles. Pooling, startup and score readout are excluded from these bars.',fontsize=14,color=soft)
 f.savefig('arm_layers.png',dpi=135);pdf.savefig(f);plt.close(f)

