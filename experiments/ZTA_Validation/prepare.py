import hashlib,tarfile,numpy as np
from pathlib import Path
p=Path('cifar.tar.gz')
assert hashlib.md5(p.read_bytes()).hexdigest()=='c32a1d4ab5d03f1284b67883e8d87530'
with tarfile.open(p) as f:
 data=f.extractfile('cifar-10-batches-bin/test_batch.bin').read()
a=np.frombuffer(data,'u1').reshape(10000,3073)
assert (np.bincount(a[:,0])==1000).all()
a[:,0].tofile('labels.bin')
a[:,1:].tofile('pixels.bin')
Path('model.bin').write_bytes(Path('firmware/payload.bin').read_bytes()[:297552])
assert hashlib.sha256(Path('model.bin').read_bytes()).hexdigest()=='e140980e6a5cb9653f99065fc69c0c2c83f052ab21fc836618c1c4a3ad539cce'
print('Verified',hashlib.sha256(data).hexdigest())
