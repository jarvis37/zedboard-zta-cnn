from board import Board
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/'ZTA_Webcam'/'packages'))
sys.path.insert(0,'packages')
import cv2,numpy as np
from cv2_enumerate_cameras import enumerate_cameras
def camera():
 for c in enumerate_cameras(cv2.CAP_DSHOW):
  if 'integrated camera' in c.name.lower():
   cap=cv2.VideoCapture(c.index,cv2.CAP_DSHOW)
   if cap.isOpened():return cap
   cap.release()
 raise RuntimeError('Integrated camera unavailable. Check Windows permissions and close other camera apps.')
def frame(cap):
 ok,a=cap.read()
 if not ok:raise RuntimeError('Camera read failed')
 h,w=a.shape[:2]
 d=min(h,w)
 y,x=(h-d)//2,(w-d)//2
 rgb=cv2.cvtColor(a[y:y+d,x:x+d],cv2.COLOR_BGR2RGB)
 small=cv2.resize(rgb,(32,32),interpolation=cv2.INTER_AREA)
 return rgb,small,small.transpose(2,0,1).tobytes()
