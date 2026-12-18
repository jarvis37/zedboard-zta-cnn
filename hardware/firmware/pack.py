from pathlib import Path
import hashlib,json
p=Path(r"C:\Users\Swastik\Downloads\zta-cnn-main\zta-cnn-main\artifacts\hw")
files=[p/'cifar10_zta.tflite']+[p/f'cifar10_input_{i}.bmp' for i in range(10)]+[p/f'cifar10_expected_{i}.bin' for i in range(10)]
data=[f.read_bytes() for f in files]
assert hashlib.sha256(data[0]).hexdigest()=='e140980e6a5cb9653f99065fc69c0c2c83f052ab21fc836618c1c4a3ad539cce'
def fnv(b):
 h=2166136261
 for v in b:h=((h^v)*16777619)&0xffffffff
 return h
Path('payload.bin').write_bytes(b''.join(data))
Path('manifest.h').write_text('#define FILES 21\nstatic const u32 lengths[]={'+','.join(str(len(b)) for b in data)+'};\nstatic const u32 hashes[]={'+','.join(hex(fnv(b)) for b in data)+'};\n')
Path('files.json').write_text(json.dumps({f.name:[len(b),hex(fnv(b))] for f,b in zip(files,data)},indent=2))

