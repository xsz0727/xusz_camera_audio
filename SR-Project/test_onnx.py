#!/usr/bin/env python3
import onnxruntime as ort
import numpy as np
from PIL import Image
import time, os, json

sr_dir = '/home/xsz/xsz_work/SR-Project'
input_dir = sr_dir + '/input'
output_dir = sr_dir + '/output'
model_dir = sr_dir + '/models/onnx'

os.makedirs(output_dir, exist_ok=True)
test_imgs = [f for f in os.listdir(input_dir) if f.lower().endswith(('.jpg','.png','.jpeg'))]
if test_imgs:
    img_path = os.path.join(input_dir, test_imgs[0])
else:
    img_path = '/home/xsz/xsz_work/ai_models/1600.jpg'

print(f'测试图片: {img_path}')
img = Image.open(img_path).convert('RGB')
w, h = img.size
print(f'输入: {w}x{h}\n')

models = [
    ('ClearRealityV1_fp32.onnx', 'input', False),
    ('real_esrgan_general_x4v3.onnx', 'input', False),
    ('xlsr.onnx', 'image', False),
    ('UltraSharpV2_Lite_fp16.onnx', 'input', True),
    ('sesr_m5.onnx', 'input', False),
]

results = []
for fname, iname, is_fp16 in models:
    fpath = os.path.join(model_dir, fname)
    if not os.path.exists(fpath):
        continue
    inp = np.array(img).astype(np.float32) / 255.0
    inp = inp.transpose(2,0,1)[None]
    if is_fp16:
        inp = inp.astype(np.float16)
    print(f'  {fname}...', end=' ', flush=True)
    try:
        sess = ort.InferenceSession(fpath)
        t0 = time.time()
        out = sess.run(None, {iname: inp})[0]
        elapsed = time.time() - t0
        o = (out[0].transpose(1,2,0).clip(0,1) * 255).astype('uint8')
        Image.fromarray(o).save(os.path.join(output_dir, fname.replace('.onnx','') + '.png'))
        print(f'OK {elapsed:.3f}s')
        results.append({'model':fname,'time':round(elapsed,3)})
    except Exception as e:
        print(f'FAIL: {e}')

with open(os.path.join(output_dir, 'summary.json'), 'w') as f:
    json.dump(results, f, indent=2)
print(f'\n完成! 结果: {output_dir}/')
