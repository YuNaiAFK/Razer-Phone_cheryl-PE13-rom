# cheryl｜Dolby Atmos 播放中開關修正

基底為 [0435 建置指南](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/tree/56043929b13e6259b217a3c0e069fefcfc105b9b/source/0435) 的固定清單及八份補丁。沿用該版的 OEM 相依檔案，另於 Android 工作區根目錄執行以下指令。此差異檔只供建置使用，不能刷入手機。

```bash
PATCH=/absolute/path/to/frameworks_av.patch
test "$(git -C frameworks/av rev-parse HEAD)" = d60dbd8d8ac791ed3e39400c18c2bfca2a640e71 &&
git -C frameworks/av apply --check "$PATCH" &&
git -C frameworks/av apply "$PATCH"
```

套用成功後，依 0435 指南執行 lunch 與 mka bacon。修正限定於 cheryl 全域混音工作階段的 Dolby DAP FULL 實作，不變更 Qualcomm 音量監聽器及其他音效的掛起規則。

驗證方法：以喇叭持續播放音樂，反覆關閉、開啟 Dolby Atmos。每次開啟後，在 adb shell dumpsys media.audio_flinger 的 DAP FULL 區段確認 Enabled 為 y、Suspended 為 n，並確認播放工作階段不變。這項檢查不能取代實際聽感測試。
