# linux-sm7150-kernel-patches

SM7150 (EEBBK S6/H130) 在 Linux 7.3.6-ARCH 上的最小补丁集。

## 补丁

1. `0001-remoteproc-pas-add-sm7150-adsp-mpss.patch`
   - `qcom_q6v5_pas` 增加 `qcom,sm7150-adsp-pas` / `qcom,sm7150-mpss-pas`
   - ADSP 使用 sm8250 资源并移除 SM7150 不存在的 proxy PD 名
   - Modem 使用 `mpss_resource_init`
2. `0002-mdt-loader-continue-on-mem-setup-error.patch`
   - `qcom_pas_mem_setup` 失败时不中止加载（ADSP 用）
3. `0003-dts-h130-firmware-and-reserved-memory.patch`
   - `adsp.mbn`→`adsp.mdt`、`modem.mbn`→`modem.mdt`
   - reserved-memory 按 Android 实际布局重排

## 构建

```sh
KERNEL=/path/to/linux-7.3.6 ./scripts/build-modules.sh
```

## 注意

- `0003` 是反编译 DTS 的 diff，仅作参考；实际部署用 `linux-sm7150-h130/dtb/05-mapfix.dtb`
- 这些补丁只解决 bring-up，不是可上游的最终形态
