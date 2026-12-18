from pathlib import Path as P
import csv, json, re, hashlib
import numpy as np
base=P(__file__).resolve().parent
import os
os.chdir(base)
labels=np.fromfile('labels.bin','u1')
ref=np.fromfile('reference.bin','u1').reshape(-1,10)
assert len(ref)==len(labels)==10000
stages=['Input','Conv 1','Conv 2','Conv 3','Conv 4','Conv 5','Conv 6','Pool','Conv 7']
def write(name,fields,rows):
 with open(name,'w',newline='') as f:
  w=csv.writer(f)
  w.writerow(fields)
  w.writerows(rows)
table=[]
samples=[]
means={}
def record(name,t,scores):
 n=len(t)
 assert t.shape==(n,9) and (t>0).all() and np.array_equal(scores,ref[:n])
 total=t.sum(axis=1)
 acc=(scores.argmax(axis=1)==labels[:n]).mean()*100
 table.append([name,n,acc,total.mean(),np.median(total),np.percentile(total,95),1000/total.mean(),np.max(total),int(np.sum(scores!=ref[:n]))])
 means[name]=t.mean(0)
 for i,x in enumerate(t):samples.append([name,i,*x,total[i]])
arm=np.fromfile('timed_cycles.bin','<u4').reshape(-1,9)
zta=np.diff(np.fromfile('quiet_ticks.bin','<u4').reshape(-1,10),axis=1)
data=np.column_stack([np.arange(10000),arm/666666.667,zta/666666.667])
assert np.allclose(data,np.loadtxt('per_image.csv',delimiter=',',skiprows=1),atol=1e-6)
for name,offset,file in [('A9',1,'timed_scores.bin'),('ZTA',10,'quiet_scores.bin')]:
 score=np.fromfile(file,'u1').reshape(-1,10)
 record(name,data[:,offset:offset+9],score)
for name,tag in [('1 core','1_1000'),('2 cores','2_1000'),('4 cores','4_1000'),('4 tuned','4opt_1000'),('Pool v2','4pool_1000'),('Tuned v1','4opt_10000'),('Tuned','4pool_10000')]:
 n=int(tag.split('_')[1])
 assert 'Complete '+str(n) in P(tag+'.log').read_text(errors='replace')
 ticks=np.fromfile(tag+'_ticks.bin','<u4').reshape(n,10)
 t=np.diff(ticks,axis=1)/666666.667
 record(name,t,np.fromfile(tag+'_scores.bin','u1').reshape(n,10))
write('summary.csv',['Run','N','Top1 %','Mean ms','Median ms','P95 ms','FPS equivalent','Max ms','Score errors'],table)
write('samples.csv',['Run','Image index',*stages,'Total ms'],samples)
write('stage_means_ms.csv',['Stage',*means],zip(stages,*means.values()))
def util(path):
 lines=P(path).read_text().splitlines()
 return [float(next(l for l in lines if l.startswith('| '+key)).split('|')[2]) for key in ['Slice LUTs','Slice Registers','Block RAM Tile','DSPs ']]
area=[[i,*util(f'physical{i}/synth_util.rpt')] for i in (1,2,4)]
write('synthesis.csv',['Physical cores','LUT','FF','BRAM tiles','DSP'],area)
m={x[0]:x[3] for x in table}
def fmt(x):
 return f'{x:.3f}' if isinstance(x,float) else str(x)
def grid(headers,rows):
 return '<table><thead><tr>'+''.join(f'<th>{k}</th>' for k in headers)+'</tr></thead><tbody>'+''.join('<tr>'+''.join(f'<td>{fmt(k)}</td>' for k in row)+'</tr>' for row in rows)+'</tbody></table>'
def bars(keys):
 return ''.join(f'<div class="bar"><strong>{k}</strong><div><span style="width:{m[k]/max(m[j] for j in keys)*100:.3f}%"></span></div><b>{m[k]:.2f} ms</b></div>' for k in keys)
def section(i,title):return f'<h2><small>{i:02d}</small> {title}</h2>'
def timings(rows):return grid(['Run','Images','Top 1 %','Mean ms','Median ms','P95 ms','FPS*'],[x[:7] for x in rows])
replay=json.loads(P('pipeline/replay.json').read_text())
def rate(flag):
 runs=[r for r in replay if r['pipelined']==flag]
 assert len(runs)==2 and all(r['errors']==0 for r in runs)
 return sum(r['images'] for r in runs)/sum(r['seconds'] for r in runs)
h=f"""<!doctype html><html lang=en><meta charset=utf-8><meta name=viewport content="width=device-width,initial-scale=1">
<title>ZedBoard | CIFAR-10 benchmark</title>
<style>
body{{background:#f3f6f9;color:#132d41;margin:0;font:16px/1.55 'Segoe UI',sans-serif}}
main{{max-width:950px;margin:auto;padding:3vw}}
header{{background:#102d40;color:white;padding:30px;border-radius:12px}}
h1{{font-size:clamp(27px,4vw,45px);line-height:1.15;margin:15px 0}}
header b{{color:#66e0be;letter-spacing:2px;font-size:13px}}
h2{{margin-top:2em;line-height:1.25}}small{{color:#087d70;padding-right:12px}}
table{{display:block;overflow:auto;border-collapse:collapse;background:white;font:14px/1.45 'Segoe UI';font-variant-numeric:tabular-nums}}
td,th{{padding:10px 13px;text-align:right;white-space:nowrap;width:12%;border-bottom:1px solid #dfe7ed}}
th{{background:#e0ebef}}td:first-child,th:first-child{{text-align:left;font-weight:bold}}
.bar{{display:grid;grid-template-columns:75px 1fr 100px;gap:15px;align-items:center;margin:12px 0}}
.bar div{{background:#dee8ed}}span{{display:block;background:#207094;height:18px}}.bar:last-of-type span{{background:#058373}}
aside{{padding:16px;border-left:4px solid #db962e;background:#fff5de}}
@media print{{main{{padding:0}}header{{color:#132d41;background:white;padding:0}}body{{font-size:12px}}td,th{{font-size:11px;padding:5px}}table,.bar,aside{{break-inside:avoid}}h2{{break-after:avoid}}}}
</style><main><header><b>ZEDBOARD &nbsp; / &nbsp; XC7Z020 &nbsp; / &nbsp; CIFAR-10</b>
<h1>Four cores give the lowest latency</h1>
The tuned ZTA averaged {m['Tuned']:.2f} ms per image, a {m['A9']/m['Tuned']:.2f}&times; speedup over one Cortex-A9. Both reached 88.31% top-1 accuracy.</header>
{section(1,'Full test set')}
{timings(table[:2]+table[-2:])}
<p>All 100,000 output bytes per run agree with the independent integer reference. Ties go to the lowest class index. Each row covers the same 10,000 images in DDR. A9 uses NEON and caches. ZTA runs at 80/160 MHz with RISC-V orchestration.</p>
<p>* FPS is the reciprocal of mean stage time. A9 uses CPU cycle counts. ZTA uses an ARM observer reading stage markers in DDR. Both use the nominal 666.67 MHz counter. These sums exclude initialization, inter-image gaps, transfer and display. The instruments differ, so the ratios are approximate.</p>
{section(2,'Active cores on one bitstream')}
{bars(['1 core','2 cores','4 cores','4 tuned','Pool v2'])}
{timings(table[2:7])}
<p>First 1,000 test images, one pass per configuration. Each core handles 16 positions. Two cores deliver {m['1 core']/m['2 cores']:.2f}&times; the single-core throughput. Four deliver {m['1 core']/m['4 cores']:.2f}&times; ({25*m['1 core']/m['4 cores']:.1f}% parallel efficiency). Smaller tiles require extra transfers and launches. All four physical cores remain present. These data cannot establish power scaling.</p>
<p>Pool v2 keeps the original input conversion, handles 16 neighboring channels in each pooling loop and skips processor cache invalidations between layers that only the accelerator reads. Its subset mean differs from the original four-core run by {m['Pool v2']-m['4 cores']:+.3f} ms. Both tuning variants were then run on all 10,000 images. The full-set rows use Tuned v1 for the packed input experiment and Tuned for Pool v2.</p>
{section(3,'Layer timing in milliseconds')}
{grid(['Stage','A9','1 core','2 cores','4 cores','Tuned'],[[s,*[means[k][i] for k in ['A9','1 core','2 cores','4 cores','Tuned']]] for i,s in enumerate(stages)])}
<p>A9 and Tuned use the full test set. Active-core columns use the matched subset. The first optimization read four adjacent pixels at a time. That increased input time from {means["ZTA"][0]:.3f} to {means["Tuned v1"][0]:.3f} ms. The final firmware reverted that change and uses paired 16-bit sums for global average pooling. The maximum sum including rounding is 16,352 so the two lanes cannot spill into one another. Pooling fell from {means["ZTA"][7]:.3f} to {means["Tuned"][7]:.3f} ms. Tuning reduced total time by {100*(1-m['Tuned']/m['ZTA']):.2f}% across the full set.</p>
<p>Convolutions 2, 4 and 6 account for {100*means['Tuned'][[2,4,6]].sum()/m['Tuned']:.1f}% of tuned latency. The next experiment should measure activation traffic while reusing input tiles across output channel groups.</p>
{section(4,'Synthesis and routed design')}
{grid(['Physical cores','LUT','Registers','BRAM tiles','DSP'],area)}
<p>Vivado synthesis for the complete Zynq design. Only the four-core design has routing and hardware validation. Its routed design uses 39,386 LUTs (74.03%), 50,147 registers (47.13%), 115 BRAM tiles (82.14%) and 56 DSPs (25.45%). Worst setup slack rounds to 0.000 ns and hold slack is 0.034 ns. Recheck timing after any RTL change.</p>
{section(5,'Power and energy')}
<aside>Vivado vectorless estimates cover the chip only. There is no external meter trace. The estimates exclude external DDR, regulators and other board loads.</aside>
{grid(['Scenario','Estimated W','Stage ms','Estimated mJ/image'],[[k,p,m[k],p*m[k]] for k,p in [('A9',1.681),('ZTA',3.245),('Tuned',3.245)]])}
<p>Estimated mJ = W &times; ms. The tuned scenario holds ZTA power constant. At this latency it would need to average below {1.681*m['A9']/m['Tuned']:.2f} W to beat the A9 scenario. The ARM scenario is based on a PS-only design. Faster inference alone does not establish energy savings.</p>
<p>The earlier debugger batch logs gave 43.9693 ms on A9 and 27.9644 ms on ZTA, or 73.91 and 90.74 estimated mJ respectively. Those intervals include different overheads. This table applies a common stage boundary.</p>
{section(6,'Live camera path')}
<p>The previous 30-frame test matched all scores and reached 10.88 classifications/s including capture. The short GUI run reached 7.4/s. The mean JTAG round trip was 65.77 ms. The scene was dark and unlabeled, so the CIFAR-10 accuracy cannot be applied to camera footage. These are original firmware results.</p>
<p>For an independent USB replay test we sent the same 200 CIFAR-10 images sequentially, twice pipelined, then sequentially again. Using the same new firmware in both cases, throughput rose from {rate(False):.2f} to {rate(True):.2f} images/s ({rate(True)/rate(False):.2f}&times;). All 8,000 scores matched. A separate GUI check paired 32 replay frames with the correct score vectors. These rates exclude capture, GUI and startup. Overlap can increase per-frame wait even when throughput improves.</p>
{section(7,'Post-run chip temperature')}
<p>Five one-second Vivado system monitor readings ranged from 55.5 to 56.0 &deg;C. The recorded maximum register read 58.2 &deg;C. Its accumulation interval is unknown. These samples do not characterize an unattended overnight run. See sensor.log for the original readings.</p></main></html>"""
P('Report.html').write_text(h,encoding='utf8')
print(P('summary.csv').read_text())

