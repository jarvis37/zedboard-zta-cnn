from pathlib import Path
import re,hashlib,json,csv
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.backends.backend_pdf import PdfPages
def log(p):
 b=Path(p).read_bytes()
 return b.decode('utf-16' if b.startswith(b'\xff\xfe') else 'utf8')
def system(rpt,run):
 txt=log(rpt)
 assert 'Design State     : routed' in txt
 def num(key):return float(re.search(r'\| '+re.escape(key)+r' +\| +([\d.]+)',txt)[1])
 p=num('Total On-Chip Power (W)')
 ms=int(re.search(r'Elapsed (\d+) ms',log(run))[1])/10000
 return dict(power_W=p,static_W=num('Device Static (W)'),dynamic_W=num('Dynamic (W)'),ms_per_image=ms,images_per_s=1000/ms,estimated_mJ=p*ms,estimated_images_per_J=1000/(p*ms))
a=system('arm_power.rpt','arm.log')
z=system('active_power.rpt','validate.log')
base=system('power.rpt','validate.log')
for f in ['arm.log','validate.log','quiet.log','timed.log']:
 assert 'FNV 06AA4A1F ECD04595' in log(f) and 'Complete 10000' in log(f),f
assert len(Path('reference.bin').read_bytes())==100000
for f in ['quiet_scores.bin','timed_scores.bin','arm_scores.bin','original.bin']:
 assert Path(f).read_bytes()==Path('reference.bin').read_bytes()
clock=666666.667
A=np.fromfile('timed_cycles.bin','<u4').reshape(10000,9)/clock
T=np.fromfile('quiet_ticks.bin','<u4').reshape(10000,10)
Z=np.diff(T,axis=1)/clock
assert np.all(A>0) and np.all(Z>0)
layers=['Input','Conv 1','Conv 2','Conv 3','Conv 4','Conv 5','Conv 6','Avg pool','Conv 7']
am,zm=A.mean(0),Z.mean(0)
print('Mean',am,zm,'sums',am.sum(),zm.sum(),'P0 and P100',Z.sum(1).min(),Z.sum(1).max())
print(a,z)
with open('layers.csv','w',newline='') as f:
 w=csv.writer(f)
 w.writerow(['Stage','ARM mean ms','ARM median ms','ARM p95 ms','ZTA mean ms','ZTA median ms','ZTA p95 ms','ARM time / ZTA time','ZTA share %'])
 for j,l in enumerate(layers):w.writerow([l,*[x for arr in [A,Z] for x in [arr[:,j].mean(),*np.percentile(arr[:,j],[50,95])]],am[j]/zm[j],100*zm[j]/sum(zm)])
with open('per_image.csv','w',newline='') as f:
 w=csv.writer(f);w.writerow(['index']+[k+' '+l+' ms' for k in ['ARM','ZTA'] for l in layers])
 for i in range(10000):w.writerow([i,*np.round(A[i],7),*np.round(Z[i],7)])
be=a['estimated_mJ']/z['ms_per_image']
ratio=z['estimated_mJ']/a['estimated_mJ']
stats=dict(ARM=a,ZTA=z,unconstrained_ZTA=base,energy_source='Vivado vectorless, on-chip only, not a physical measurement',ZTA_energy_ratio=ratio,break_even_ZTA_W=be,stage_total_ms=[sum(am),sum(zm)],images=10000,matched_scores_per_run=100000)
Path('summary.json').write_text(json.dumps(stats,indent=2))
ink='#102940';blue='#2f5ca9';green='#007c70';grey='#496178'
plt.rcParams.update({'font.family':'DejaVu Sans','text.color':ink,'ytick.color':ink,'xtick.color':grey})
def page(title,sub,num):
 f=plt.figure(figsize=(16,9))
 f.text(.06,.925,'ZEDBOARD    /    ZTA-CNN     +     CIFAR-10',color=green,fontsize=15,weight='bold')
 f.text(.94,.925,f'{num}   /   2',ha='right',color=grey,fontsize=14)
 f.text(.06,.822,title,fontsize=30,weight='bold')
 f.text(.06,.758,sub,fontsize=16,color=grey)
 return f
with PdfPages('analysis.pdf') as pdf:
 f=page('ZTA is faster, but estimated energy per image is higher', 'Measured latency for 10,000 images paired with Vivado 2025.2 on-chip power estimates.',1)
 for i,(title,key,fmt) in enumerate([('Mean latency (ms)','ms_per_image','.2f'),('Estimated power (W)','power_W','.3f'),('Estimated energy (mJ/image)','estimated_mJ','.2f')]):
  x=.06+.309*i
  f.text(x,.657,title,fontsize=15,weight='bold')
  ax=f.add_axes([x+.05,.452,.216,.155])
  v=[a[key],z[key]]
  ax.barh([1,0],v,height=.54,color=[blue,green])
  ax.set_yticks([1,0],['ARM','ZTA'],fontsize=13)
  ax.set_xlim(0,max(v)*1.48);ax.set_xticks([]);ax.tick_params(length=0);ax.spines[:].set_visible(False)
  for n,y in zip(v,[1,0]):ax.text(n+max(v)*.03,y,format(n,fmt),va='center',fontsize=14,weight='bold')
 f.text(.06,.343,f'Break-even power for ZTA is {be:.3f} W if ARM draws {a["power_W"]:.3f} W.',fontsize=21,weight='bold')
 f.text(.06,.281,f'The model puts ZTA {(ratio-1)*100:.1f}% higher in energy per image. Actual processor load and switching activity could change that ranking.',fontsize=15)
 f.text(.06,.17,'Vivado assumes 50% CPU load and default DDR activity. ZTA run and reset states are constrained. No workload trace was supplied.',fontsize=14,color=grey)
 f.text(.06,.115,'The ARM model is PS-only. The ZTA model includes the processing system and fabric. External DDR and board losses are excluded.',fontsize=14,color=grey)
 f.text(.06,.06,'Sources include Vivado report_power and XSDB elapsed times. Latency includes initialization with data in DDR and excludes JTAG transfers.',fontsize=13,color=grey)
 f.savefig('energy.png',dpi=135);pdf.savefig(f);plt.close(f)
 f=page('Layer latency on the same 10,000 images','Mean stage time in milliseconds. Both runs reproduced all 100,000 reference scores.',2)
 ax=f.add_axes([.145,.17,.54,.51]);y=np.arange(9)
 for delta,data,color,name in [(-.18,am,blue,'ARM Cortex-A9 with NEON'),(.18,zm,green,'ZTA and RV32')]:
  ax.barh(y+delta,data,height=.32,color=color,label=name)
  for i,v in enumerate(data):ax.text(v+.1,i+delta,f'{v:.3f}',va='center',fontsize=11)
 ax.set_yticks(y,layers,fontsize=13);ax.invert_yaxis();ax.set_xlim(0,1.17*max(max(am),max(zm)));ax.set_xticks([]);ax.spines[:].set_visible(False);ax.tick_params(length=0)
 ax.legend(loc='lower left',bbox_to_anchor=(0,1),ncol=2,frameon=False,fontsize=12)
 f.text(.719,.623,'ZTA time in Conv 2, 4 and 6',fontsize=14,weight='bold')
 f.text(.719,.54,f'{100*zm[[2,4,6]].sum()/zm.sum():.1f}%',fontsize=32,weight='bold',color=green)
 f.text(.719,.42,'Sum of stage means',fontsize=14,weight='bold')
 f.text(.719,.357,f'ARM     {am.sum():.2f} ms',fontsize=17,color=blue)
 f.text(.719,.301,f'ZTA      {zm.sum():.2f} ms',fontsize=17,color=green)
 f.text(.06,.089,'ARM cycles were recorded on core 0. For ZTA, ARM observed shared-memory stage markers without live JTAG polling.',fontsize=13,color=grey)
 f.text(.06,.043,'Stage sums exclude startup and work outside timing boundaries. End-to-end host timing on page 1 includes debugger overhead.',fontsize=13,color=grey)
 f.savefig('latency.png',dpi=135);pdf.savefig(f);plt.close(f)

