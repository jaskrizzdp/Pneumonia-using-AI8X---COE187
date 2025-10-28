#!/bin/sh
python train.py \
    --epochs 5 \
    --optimizer Adam \
    --lr 0.001 \
    --wd 0 \
    --deterministic \
    --compress policies/schedule-pneumonia.yaml \
    --qat-policy policies/qat_policy_pneumonia.yaml \
    --model ai85cdnet \
    --dataset chest_xray \
    --confusion \
    --param-hist \
    --embedding \
    --device MAX78000 \
    --enable-tensorboard
"$@"
