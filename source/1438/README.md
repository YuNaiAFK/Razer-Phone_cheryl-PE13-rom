# cheryl｜電池識別修正

以 [0846 原始碼與建置說明](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/tree/e960405d93714c6d3bd87fab1f5fae02947a623d/source/0846) 為基礎。先按該版說明準備 0435 固定清單、八份補丁、OEM 檔案和 0846 音訊補丁，再從 Android 工作區根目錄執行：

```bash
PATCH=/absolute/path/to/kernel_battery_id.patch
KERNEL=kernel/razer/msm8998
test "$(git -C "$KERNEL" rev-parse HEAD)" = f72e9e04a0c29e64fc621090e7a6169a3327f886 &&
git -C "$KERNEL" apply --check "$PATCH" &&
git -C "$KERNEL" apply "$PATCH"
```

確認套用成功後，以 `aosp_cheryl-userdebug` 執行 `mka bacon`。此補丁只修改 `drivers/power/supply/qcom/qpnp-fg-gen3.c` 的 `fg_get_batt_profile()`，不是刷機包。

## 如何驗證

- 原有查找成功時直接使用原結果。只有 RCL 機型在找不到參數且實測值介於 236000 至 244000 Ω（含端點）時，才以 240 kΩ 再試一次。讀取錯誤或範圍外的電池不走此路徑。
- 保留實測阻值。測試機的核心紀錄顯示 `RCL: measured 236000 ohms, retrying 240 kOhm profile`，之後找到 FIH RCL 4000 mAh 參數。
- 在 `/sys/class/power_supply/bms/` 查看 `resistance_id`、`battery_type`、`charge_full_design`、`charge_full` 和 `charge_counter`。容量單位為 µAh。請勿把初始化時的滿充讀值當成電池健康度。
