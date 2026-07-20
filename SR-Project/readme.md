# SR-Project Super-Resolution Model Testing Framework

## Overview

SR-Project is a unified super-resolution model testing framework that integrates multiple mainstream SR models, supporting one-click testing and comparison of upscaling quality and performance.

Two model formats are supported:
- **NCNN models** (`.param` + `.bin`) — using the `realsr-ncnn` engine
- **ONNX models** (`.onnx` + `.data`) — using the `onnxruntime` engine

## Requirements

### Hardware
- CPU: x86-64 processor (for testing), ARM64 compatible
- RAM: 8GB+ recommended
- Storage: 10GB+ free space recommended (upscaled outputs can be large)

### Software

#### Base Environment
| Software | Version | Purpose |
|----------|---------|---------|
| Linux / WSL | Any | Runtime environment |
| Python 3 | 3.8+ | ONNX model inference |
| bash | 4.0+ | Test script execution |

#### Python Dependencies
```bash
pip install onnx onnxruntime numpy pillow
```

#### NCNN Engine
Pre-compiled `realsr-ncnn` and `resize-ncnn` executables are included in the project directory.

## Project Structure

```
SR-Project/
├── run_all.sh                    # Run all tests (NCNN + ONNX)
├── test_ncnn.sh                  # Test NCNN models only
├── test_onnx.py                  # Test ONNX models only
├── realsr-ncnn                   # NCNN inference engine (pre-built)
├── resize-ncnn                   # Image resize tool (pre-built)
├── readme.md                     # This file (English)
├── readme_ch.md                  # Chinese documentation
│
├── input/                        # Input images directory
│   └── 1600.jpg                  # Default test image
│
├── output/                       # Output results directory
│
├── models/
│   ├── ncnn/                     # NCNN model files
│   │   ├── 4xNomos8k_span_otf_weak/
│   │   ├── 4xNomos8k_span_otf_medium/
│   │   └── 4xNomos8k_span_otf_strong/
│   │
│   └── onnx/                     # ONNX model files
│       ├── ClearRealityV1_fp32.onnx       # Kim2091, Apache-2.0
│       ├── real_esrgan_general_x4v3.onnx  # xinntao
│       ├── xlsr.onnx                     # Qualcomm
│       ├── UltraSharpV2_Lite_fp16.onnx   # Kim2091, CC-NC
│       └── sesr_m5.onnx                  # Qualcomm
│
└── other dirs/                 # Source model resources (backup)
```

## Included Models

### NCNN Models

| Model | Architecture | Scale | Training | Use Case | License |
|-------|-------------|-------|----------|----------|---------|
| **4xNomos8k_span_otf_weak** | SPAN | 4x | OTF real deg.(weak) | Light enhancement | — |
| **4xNomos8k_span_otf_medium** | SPAN | 4x | OTF real deg.(medium) | General photo SR | — |
| **4xNomos8k_span_otf_strong** | SPAN | 4x | OTF real deg.(strong) | Noisy/low-quality images | — |

> OTF = On-The-Fly degradation training. During training, random blur, noise, and JPEG compression are added, making these models more effective for real camera-captured images.

### ONNX Models

| Model | Architecture | Scale | Features | License |
|-------|-------------|-------|----------|---------|
| **ClearRealityV1** | SPAN | 4x | Realistic photos, excellent for portraits/landscapes | Apache-2.0 ✅ |
| **Real-ESRGAN general v3** | RRDB | 4x | General real-world SR, official xinntao | Apache-2.0 ✅ |
| **XLSR** | CNN | 4x | Qualcomm lightweight real-time SR | Qualcomm license |
| **UltraSharpV2 Lite** | Complex CNN | 4x | Extreme sharpening, rich details | CC-BY-NC-SA ❌ |
| **SESR-M5** | CNN | 4x | Ultra-lightweight, fast | Qualcomm license |

## Usage

### 1. Quick Start
```bash
cd /home/xsz/xsz_work/SR-Project

# Run all models at once
./run_all.sh
```

### 2. Test NCNN Models Only
```bash
./test_ncnn.sh                          # Use default image
./test_ncnn.sh input/my_picture.jpg     # Use custom image
```

### 3. Test ONNX Models Only
```bash
python3 test_onnx.py
```

### 4. Test with Custom Image
```bash
# Place your image in the input directory
cp /path/to/your/image.jpg input/

# Run
./run_all.sh input/your_image.jpg
```

## Output Description

Results are saved in the `output/` directory:

```
output/
├── 4xNomos8k_span_otf_weak.png       # NCNN model output
├── 4xNomos8k_span_otf_medium.png
├── 4xNomos8k_span_otf_strong.png
├── ClearRealityV1_fp32.png           # ONNX model output
├── real_esrgan_general_x4v3.png
├── xlsr.onnx.png
├── UltraSharpV2_Lite_fp16.png
└── summary.json                      # Performance summary
```

### Viewing Results
```bash
# Using eog image viewer
eog output/*.png

# Side-by-side comparison
eog input/1600.jpg
eog output/ClearRealityV1_fp32.png
```

### Performance Summary
`output/summary.json` contains inference times for each model:
```json
[
  {"model": "ClearRealityV1_fp32.onnx", "time": 6.988},
  {"model": "UltraSharpV2_Lite_fp16.onnx", "time": 103.224}
]
```

## Notes

1. **Large output files**: 1600x1200 input → 4x → 6400x4800 output, PNG files can reach 40MB+
2. **CPU inference**: ONNX models run slowly on CPU (several seconds to minutes), this is expected
3. **UltraSharpV2** uses CC-BY-NC-SA license — not for commercial use
4. **ClearRealityV1** uses Apache-2.0 license — free for commercial use

## Adding New Models

### NCNN Models
```bash
# Place .param + .bin files in models/ncnn/your_model/
# Then simply run test_ncnn.sh
```

### ONNX Models
```bash
# Place .onnx file in models/onnx/
# Then add an entry in test_onnx.py's models list
```

## References

- [RealSR-NCNN-Android](https://github.com/tumuyan/RealSR-NCNN-Android) — NCNN inference engine
- [SPAN-ncnn-vulkan](https://github.com/TNTwise/SPAN-ncnn-vulkan) — SPAN OTF models
- [Kim2091/ClearRealityV1](https://huggingface.co/Kim2091/ClearRealityV1) — ClearRealityV1 model
