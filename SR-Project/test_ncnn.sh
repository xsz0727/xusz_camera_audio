#!/bin/bash
# ncnn 模型测试脚本
INPUT_IMG="$1"
if [ -z "$INPUT_IMG" ]; then
    INPUT_IMG="input/1600.jpg"
fi
MODEL_DIR="models/ncnn"
OUTPUT_DIR="output"

mkdir -p "$OUTPUT_DIR"

echo "=== ncnn 模型测试 ==="
echo "输入: $INPUT_IMG"
ls -lh "$INPUT_IMG"
echo

# 测试 SPAN OTF 模型
for model in 4xNomos8k_span_otf_weak 4xNomos8k_span_otf_medium 4xNomos8k_span_otf_strong; do
    model_path="$MODEL_DIR/$model"
    if [ -f "$model_path.param" ]; then
        echo -n "  $model... "
        out_file="$OUTPUT_DIR/${model}.png"
        START=$(date +%s.%N)
        ./realsr-ncnn -i "$INPUT_IMG" -o "$out_file" -s 4 -m "$model_path" 2>/dev/null
        END=$(date +%s.%N)
        if [ -f "$out_file" ]; then
            TIME=$(echo "$END - $START" | bc)
            echo "✅ ${TIME}s"
        else
            echo "❌ 失败"
        fi
    fi
done

echo
echo "输出文件:"
ls -lh "$OUTPUT_DIR"/*.png 2>/dev/null | awk '{print "  " $NF " (" $5 ")"}'
