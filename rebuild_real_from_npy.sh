#!/usr/bin/env bash
set -euo pipefail

# 清除所有 .ipynb_checkpoints 文件夹
find /root/ -type d -name ".ipynb_checkpoints" -exec rm -rf {} +
find /root/autodl-tmp/ -type d -name ".ipynb_checkpoints" -exec rm -rf {} +

echo "[INFO] 已清除所有 .ipynb_checkpoints 文件夹"

cd /root/Diff_sup/2_Reconstruct/rebuild || { echo "目录不存在"; exit 1; }

VIS_MODE="fixed"
DATASET="real"

for SPLIT in train val test; do
  echo "==[REAL]== split: ${SPLIT}"

  IMG_DIR="/root/autodl-tmp/DiffusionForensics/images/${SPLIT}/imagenet/${DATASET}"

  D1_NPY_ROOT="/root/autodl-tmp/all_Reconstruct/imagenet/${VIS_MODE}/dire/${SPLIT}/img_adm/${DATASET}"
  DIFF_NPY_ROOT="/root/autodl-tmp/all_Reconstruct/imagenet/${VIS_MODE}/diffrecon/${SPLIT}/img_adm/${DATASET}"

  OUT_D1="/root/autodl-tmp/Reconstruct/imagenet/${VIS_MODE}/dire/${SPLIT}/img_adm/${DATASET}"
  OUT_DIFF="/root/autodl-tmp/Reconstruct/imagenet/${VIS_MODE}/diffrecon/${SPLIT}/img_adm/${DATASET}"

  mkdir -p "$OUT_D1" "$OUT_DIFF"

  python /root/Diff_sup/2_Reconstruct/rebuild_images_from_npy.py \
    --images_dir "$IMG_DIR" \
    --dire_npy_root "$D1_NPY_ROOT" \
    --diff_npy_root "$DIFF_NPY_ROOT" \
    --out_d1 "$OUT_D1" \
    --out_diff "$OUT_DIFF" \
    --vis_mode "$VIS_MODE" \
    --abs_d1 True \
    --abs_final_diff False \
    --default_ext ".jpg"

  echo "==[REAL]== split ${SPLIT} done."
done