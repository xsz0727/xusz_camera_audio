# SR-Project 超分辨率模型测试框架

## 项目简介

本项目是一个统一的超分辨率（Super-Resolution）模型测试框架，集成了多种主流超分模型，支持一键测试和对比不同模型的超分效果和性能。

支持两种模型格式：
- **NCNN 模型** (`.param` + `.bin`) — 使用 `realsr-ncnn` 引擎
- **ONNX 模型** (`.onnx` + `.data`) — 使用 `onnxruntime` 引擎

## 环境要求

### 硬件
- CPU: x86-64 处理器（测试用），ARM64 可用
- 内存: 建议 8GB+
- 硬盘: 建议 10GB+ 空闲空间（超分输出图片较大）

### 软件

#### 基础环境
| 软件 | 版本要求 | 用途 |
|------|---------|------|
| Linux / WSL | 任意 | 运行环境 |
| Python 3 | 3.8+ | ONNX 模型推理 |
| bash | 4.0+ | 运行测试脚本 |

#### Python 依赖
```bash
pip install onnx onnxruntime numpy pillow
```

#### NCNN 引擎
`realsr-ncnn` 和 `resize-ncnn` 可执行文件已预编译在项目目录中，无需额外安装。

## 项目结构

```
SR-Project/
├── run_all.sh                    # 一键全跑（NCNN + ONNX）
├── test_ncnn.sh                  # 仅测试 NCNN 模型
├── test_onnx.py                  # 仅测试 ONNX 模型
├── realsr-ncnn                   # NCNN 推理引擎（预编译）
├── resize-ncnn                   # 图像缩放工具（预编译）
├── readme.md                     # 本文件
│
├── input/                        # 输入图片目录
│   └── 1600.jpg                  # 默认测试图片
│
├── output/                       # 输出结果目录
│
├── models/
│   ├── ncnn/                     # NCNN 模型文件
│   │   ├── 4xNomos8k_span_otf_weak/
│   │   ├── 4xNomos8k_span_otf_medium/
│   │   └── 4xNomos8k_span_otf_strong/
│   │
│   └── onnx/                     # ONNX 模型文件
│       ├── ClearRealityV1_fp32.onnx       # Kim2091, Apache-2.0
│       ├── real_esrgan_general_x4v3.onnx  # xinntao
│       ├── xlsr.onnx                     # Qualcomm
│       ├── UltraSharpV2_Lite_fp16.onnx   # Kim2091, CC-NC
│       └── sesr_m5.onnx                  # Qualcomm
│
└── 其他目录/                    # 原始模型资源（备份）
```

## 包含的模型

### NCNN 模型

| 模型 | 架构 | 倍数 | 训练方式 | 适用场景 | 授权 |
|------|------|------|---------|---------|------|
| **4xNomos8k_span_otf_weak** | SPAN | 4x | OTF 真实退化(弱) | 清晰照片轻量增强 | — |
| **4xNomos8k_span_otf_medium** | SPAN | 4x | OTF 真实退化(中) | 通用照片超分 | — |
| **4xNomos8k_span_otf_strong** | SPAN | 4x | OTF 真实退化(强) | 噪点多/画质差的图 | — |

> OTF = On-The-Fly 退化训练，训练时随机加入模糊、噪声、JPEG 压缩等真实退化，对实际摄像头拍摄的照片效果更好。

### ONNX 模型

| 模型 | 架构 | 倍数 | 特点 | 授权 |
|------|------|------|------|------|
| **ClearRealityV1** | SPAN | 4x | 自然照片优化，人像/风景效果好 | Apache-2.0 ✅ |
| **Real-ESRGAN general v3** | RRDB | 4x | 通用真实超分，xinntao 官方 | Apache-2.0 ✅ |
| **XLSR** | CNN | 4x | Qualcomm 轻量实时超分 | Qualcomm 许可 |
| **UltraSharpV2 Lite** | 复杂CNN | 4x | 极致锐化，细节丰富 | CC-BY-NC-SA ❌ |
| **SESR-M5** | CNN | 4x | 极轻量，速度快 | Qualcomm 许可 |

## 使用方法

### 1. 快速开始
```bash
cd /home/xsz/xsz_work/SR-Project

# 一键测试所有模型
./run_all.sh
```

### 2. 单独测试 NCNN 模型
```bash
./test_ncnn.sh                          # 使用默认图片
./test_ncnn.sh input/my_picture.jpg     # 使用自定义图片
```

### 3. 单独测试 ONNX 模型
```bash
python3 test_onnx.py
```

### 4. 测试自定义图片
```bash
# 把图片放到 input 目录
cp /path/to/your/image.jpg input/

# 运行
./run_all.sh input/your_image.jpg
```

## 输出说明

测试完成后，结果在 `output/` 目录：

```
output/
├── 4xNomos8k_span_otf_weak.png       # NCNN 模型输出
├── 4xNomos8k_span_otf_medium.png
├── 4xNomos8k_span_otf_strong.png
├── ClearRealityV1_fp32.png           # ONNX 模型输出
├── real_esrgan_general_x4v3.png
├── xlsr.onnx.png
├── UltraSharpV2_Lite_fp16.png
└── summary.json                      # 性能汇总
```

### 查看对比效果
```bash
# 用 eog 看图
eog output/*.png

# 或者用对比工具并列查看
eog input/1600.jpg
eog output/ClearRealityV1_fp32.png
```

### 性能汇总
`output/summary.json` 包含每个模型的推理耗时：
```json
[
  {"model": "ClearRealityV1_fp32.onnx", "time": 6.988},
  {"model": "UltraSharpV2_Lite_fp16.onnx", "time": 103.224}
]
```

## 注意事项

1. **大图处理**：1600×1200 输入 → 4x → 6400×4800 输出，PNG 文件可达 40MB+
2. **CPU 推理**：ONNX 模型在 CPU 上推理较慢（数秒到数分钟），这是正常的
3. **UltraSharpV2** 为 CC-BY-NC-SA 授权，不可商用
4. **ClearRealityV1** 为 Apache-2.0 授权，可商用

## 添加新模型

### NCNN 模型
```bash
# 将 .param + .bin 文件放入 models/ncnn/your_model/
# 然后运行 test_ncnn.sh 即可
```

### ONNX 模型
```bash
# 将 .onnx 文件放入 models/onnx/
# 然后在 test_onnx.py 的 models 列表中添加
```

## 参考来源

- [RealSR-NCNN-Android](https://github.com/tumuyan/RealSR-NCNN-Android) — NCNN 推理引擎来源
- [SPAN-ncnn-vulkan](https://github.com/TNTwise/SPAN-ncnn-vulkan) — SPAN OTF 模型
- [Kim2091/ClearRealityV1](https://huggingface.co/Kim2091/ClearRealityV1) — ClearRealityV1 模型
