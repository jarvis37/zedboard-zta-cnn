import re, csv, json, hashlib
from pathlib import Path
import numpy as np
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.backends.backend_pdf import PdfPages
from matplotlib.colors import LinearSegmentedColormap
def fnv(path):
 h=2166136261
 for x in Path(path).read_bytes():h=(h^x)*16777619&0xffffffff
 return '%08X'%h
raw=Path('validate.log').read_bytes()
log=raw.decode('utf-16' if raw.startswith(b'\xff\xfe') else 'utf8')
assert 'Complete 10000' in log and 'EMIO status 7B' in log
assert tuple(re.search(r'FNV (\w+) (\w+)',log).groups())==(fnv('pixels.bin'),fnv('scores.bin'))
ms=int(re.search(r'Elapsed (\d+) ms',log)[1])
names='Airplane Automobile Bird Cat Deer Dog Frog Horse Ship Truck'.split()
y=np.fromfile('labels.bin','u1').astype(int)
assert np.array_equal(np.bincount(y),np.full(10,1000))
s=np.fromfile('scores.bin','u1').reshape(10000,10)
ref=np.fromfile('reference.bin','u1').reshape(10000,10)
pred=s.argmax(1)
order=np.argsort(-s.astype(int),axis=1,kind='stable')
cm=np.zeros((10,10),int)
np.add.at(cm,(y,pred),1)
recall=cm.diagonal()/10
wrong=cm.copy();np.fill_diagonal(wrong,0)
a,b=np.unravel_index(wrong.argmax(),wrong.shape)
acc=100*(pred==y).mean()
correct=int(np.trace(cm))
ties=int(((s==s.max(1,keepdims=True)).sum(1)>1).sum())
stats=dict(images=len(y),correct=correct,top1_percent=round(acc,2),top5_percent=round(100*(order[:,:5]==y[:,None]).any(axis=1).mean(),2),
 tied_maxima=ties,first_index_breaks_ties=True,host_top1_percent=round((ref.argmax(1)==y).mean()*100,2),different_predictions=int((ref.argmax(1)!=pred).sum()),different_score_bytes=int((ref!=s).sum()),different_vectors=int((ref!=s).any(axis=1).sum()),max_difference=int(abs(s.astype(int)-ref).max()),elapsed_ms=ms,ms_per_image=ms/10000,images_per_second=10000000/ms,recall_percent=dict(zip(names,recall)),confusion=cm.tolist(),model_sha256=hashlib.sha256(Path('model.bin').read_bytes()).hexdigest())
print(str(stats)[:510])
Path('results.json').write_text(json.dumps(stats,indent=2))
with open('predictions.csv','w',newline='') as f:
 w=csv.writer(f);w.writerow(['index','actual','hardware','host','correct','matches_host_scores']+names)
 for i in range(len(y)):w.writerow([i,names[y[i]],names[pred[i]],names[ref[i].argmax()],int(pred[i]==y[i]),int(np.array_equal(s[i],ref[i])),*s[i]])
navy='#102c43';teal='#007e75';grey='#445e70';orange='#be4a24'
plt.rcParams.update({'font.family':'DejaVu Sans','text.color':navy,'axes.labelcolor':navy,'xtick.color':grey,'ytick.color':navy})
def page(title,sub,num):
 fig=plt.figure(figsize=(16,9),facecolor='white')
 fig.text(.06,.924,'ZTA-CNN    /    ZEDBOARD      ?      CIFAR-10 TEST SET',fontsize=14,color=teal,weight='bold')
 fig.text(.94,.924,f'{num:02}   /   02',ha='right',fontsize=13,color=grey)
 fig.text(.06,.825,title,fontsize=32,weight='bold')
 fig.text(.06,.765,sub,fontsize=17,color=grey)
 return fig
with PdfPages('validation.pdf') as pdf:
 f=page(f'{acc:.2f}% top-1 accuracy on 10,000 test images',f'{correct:,} correct classifications. Each class contributes 1,000 images. Ties use the lowest class index.',1)
 ax=f.add_axes([.155,.125,.47,.57])
 ids=np.argsort(-recall)
 ax.barh(range(10),recall[ids],height=.64,color=[teal]*9+[orange])
 ax.set_yticks(range(10),[names[i] for i in ids],fontsize=14);ax.invert_yaxis()
 ax.set_xlim(0,110);ax.set_xticks([]);ax.tick_params(length=0)
 ax.spines[:].set_visible(False)
 for j,i in enumerate(ids):ax.text(recall[i]+1,j,f'{recall[i]:.1f}%',va='center',fontsize=13)
 f.text(.06,.71,'Recall by class',fontsize=15,weight='bold')
 for y0,label,v in [(.61,'Images per second',f'{10000000/ms:.2f}'),(.43,'Mean time per image',f'{ms/10000:.2f} ms'),(.25,'Scores matching host computation',f'{int((s==ref).sum()):,} / 100,000')]:
  f.text(.66,y0,label,fontsize=15,color=grey);f.text(.66,y0-.068,v,fontsize=25,weight='bold')
 f.text(.06,.05,'Timing starts with images in DDR and includes firmware initialization. JTAG loading and checksum verification are excluded.',fontsize=13,color=grey)
 f.savefig('accuracy.png',dpi=150);pdf.savefig(f);plt.close(f)
 f=page('Where the classifier made mistakes',f'The most frequent error was predicting {names[b].lower()} for {names[a].lower()} ({wrong[a,b]} images).',2)
 ax=f.add_axes([.18,.16,.73,.55])
 ax.imshow(cm,aspect='auto',cmap=LinearSegmentedColormap.from_list('scale',['#f0f6f7','#70c9be',teal]),vmin=0,vmax=1000)
 ax.set_xticks(range(10),names,fontsize=13);ax.set_yticks(range(10),names,fontsize=13)
 ax.tick_params(length=0,pad=8);ax.spines[:].set_visible(False)
 ax.set_xlabel('Predicted class',fontsize=15,labelpad=10);ax.set_ylabel('Actual class',fontsize=15,labelpad=14)
 for i in range(10):
  for j in range(10):
   ax.text(j,i,str(cm[i,j]),ha='center',va='center',fontsize=13,color='white' if cm[i,j]>680 else orange if (i,j)==(a,b) else navy,weight='bold' if i==j or (i,j)==(a,b) else 'normal')
 f.text(.06,.038,'Cells count images. The diagonal shows correct classifications. Source  ?  University of Toronto CIFAR-10 binary test batch.',fontsize=13,color=grey)
 f.savefig('confusion.png',dpi=150);pdf.savefig(f);plt.close(f)

