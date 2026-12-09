# cheryl PE13 1338 原始碼

這裡提供 [1338 正式版](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/tag/pe13-cheryl-20261209-1338-sd-adopt-ext4-clean) 的固定上游版本與八份原始碼補丁。不是整套 Android 原始碼的鏡像。

- `manifest.xml`：固定各 Repo 專案的上游提交，包含 cheryl 裝置樹與核心。
- `projects.tsv`：各補丁的套用路徑、基底提交與檔名。
- `patches/`：裝置設定、核心充電與指紋修正、系統介面與關機鬧鐘、設定、MTP、vold 的 SD 私有卷格式化，以及建置設定變更。補丁均已在對應基底檢查可套用。

## 取用與建置

在 Linux 開發環境以 Android Repo 初始化 PixelExperience `thirteen` 原始碼樹，使用本目錄的 `manifest.xml` 作為同步清單。同步後，在 `projects.tsv` 指定的專案目錄核對 HEAD，再以 `git apply --check` 檢查並套用相應補丁。最後在 Android 原始碼根目錄執行：

```bash
source build/envsetup.sh
lunch aosp_cheryl-userdebug
mka -j2 bacon
```

核心上游為 [LineageOS Razer MSM8998](https://github.com/LineageOS/android_kernel_razer_msm8998/tree/f72e9e04a0c29e64fc621090e7a6169a3327f886)；套用核心補丁後即包含 1338 的核心改動。

專有 Razer 元件與 Google APK 不在本目錄重新散布；需依清單從對應上游取得可合法使用的依賴。舊版 RenderScript 工具另外需要主機的 ncurses/tinfo 5 相容函式庫。未重新從空目錄完整同步、建置和比對 OTA；上游封存庫的可用性會影響重建。