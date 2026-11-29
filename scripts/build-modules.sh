#!/bin/sh
set -e
KERNEL=${KERNEL:-/run/media/huang1057/新加卷/kbuild/linux-7.3.6}
for d in drivers/remoteproc drivers/soc/qcom drivers/iio/adc drivers/thermal/qcom drivers/gpu/drm/msm; do
  echo "== $d"
  KBUILD_MODPOST_WARN=1 make -C "$KERNEL" ARCH=arm64 LLVM=1 -j8 M="$d" modules
done
