#!/bin/bash
# SR-Project 模型效果对比测试
# 测试所有超分模型，对比效果和耗时
set -e
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$PROJECT_DIR"

INPUT_IMG="${1:-input/1600.jpg}"
if [ ! -f "$INPUT_IMG" ]; then
    echo "错误: 找不到输入图片 $INPUT_IMG"
    echo "用法: $0 [输入图片路径]"
    exit 1
fi

echo "========================================"
echo "  SR-Project 模型效果对比测试"
echo "========================================"
echo "输入: $INPUT_IMG"
echo "时间: $(date)"
echo

# 1. 测试 ncnn 模型
echo ">>> [1/2] ncnn 模型测试..."
bash test_ncnn.sh "$INPUT_IMG"
echo

# 2. 测试 ONNX 模型
echo ">>> [2/2] ONNX 模型测试..."
python3 test_onnx.py
echo

# 3. 汇总结果
echo "========================================"
echo "  测试完成"
echo "========================================"
echo "输出目录: $PROJECT_DIR/output/"
ls -lh output/*.png 2>/dev/null | wc -l
echo "张图片"
