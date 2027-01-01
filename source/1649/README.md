# cheryl｜1649 USB PD 與 PPS 充電協商

先依 [1521 建置說明](../1521/) 準備原始碼及補丁。保留 0435 的核心補丁與 1521 的電池識別補丁，再從 Android 工作區根目錄套用本次增量補丁：

```bash
PATCH=/absolute/path/to/kernel_pd_pps.patch
KERNEL=kernel/razer/msm8998
git -C "$KERNEL" apply --check "$PATCH" &&
git -C "$KERNEL" apply "$PATCH"
```

確認成功後，以 `aosp_cheryl-userdebug` 執行 `mka -j24 bacon`。本次只修改核心的 `drivers/usb/pd/policy_engine.c` 和 `drivers/power/supply/qcom/smb-lib.c`。
