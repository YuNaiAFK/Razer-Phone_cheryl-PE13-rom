# Razer Phone 第一代｜PixelExperience 13

**1649 · 2027 年 1 月 1 日**　適用於 Razer Phone 第一代（`cheryl`），不適用於 Razer Phone 2（`aura`）。這是以 Android 13（API 33）與 Linux 4.4.302 為基礎的非官方移植版。

**[下載 1649 完整刷機包](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/download/pe13-cheryl-20270101-1649-pd-pps-clean/PixelExperience_cheryl-13.0-20270101-1649-PD-PPS-CLEAN-UNOFFICIAL.zip)**　·　[1649 發布說明](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/tag/pe13-cheryl-20270101-1649-pd-pps-clean)　·　[歷代版本](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases)　·　[原始碼與建置](source/1649/)

## 1649｜修正 USB PD 與 PPS 充電協商

適用於 Razer Phone 第一代（`cheryl`），不適用於第二代（`aura`）。完整 A/B OTA 為純淨版，未內建 Root。

- 統一 PD 電流比較單位，避免把提高電流誤判為降流。
- PPS 請求與驅動程式記錄使用相同的 20 mV 電壓與 50 mA 電流步進。
- 拒絕充電器未提供的檔位及超出範圍的請求，移除多餘的 `PPSDIAG` 日誌。保留原廠 7083 充電曲線與 1521 電池識別機制。

### 1649 實機測試

一台 RCL PVT 測試機從 1438 保留資料升級至 1649，略過 OTA 安裝後的編譯最佳化。使用同版開機映像檔重新取得 Magisk 30.6 Root。首次開機解鎖後，原本設為內部儲存空間的 microSD 自動掛載。

| 測試項目 | 結果 |
| --- | --- |
| 固定電壓 PD | 電腦端協商為 5 V／3 A；牆充先協商為 5 V／2 A。 |
| PPS 牆充 | 自動切換至第 6 檔（5–11 V、最高 3 A），請求電壓由 5.14 V 降至 5.12 V，再降至 5.10 V。 |
| 充電電流 | 電量 90%、電池溫度 36°C 時，PPS 請求為 3 A，電池端實測約 944–981 mA。未測試低電量時的最高功率。 |
| 電池識別 | 實測 213 kΩ，成功以 240 kΩ 備用查找載入 FIH RCL 4000 mAh 參數。 |
| 電量計 | 設計容量 4068 mAh，學習滿充容量 3661 mAh，剩餘電量計數器約 3134 mAh。學習值不能直接視為電池健康度。 |

## 1521｜修正 213 kΩ 時無法識別電池的問題

僅適用於 Razer Phone 第一代（`cheryl`）。完整 OTA 為純淨版，不含 Root。

1438 只有在 236–244 kΩ 時才會重試，因此測得 213 kΩ 時仍可能顯示未知電池或容量為零。1521 參照原廠 7083 的備用流程，在一般查找失敗時改以 240 kΩ 查找原廠參數，仍顯示實測阻值。充電曲線與關機電源管理均未變更。

**實機驗證**：一台執行 1438 的 RCL PVT 手機換上修正核心後，連續重新啟動三次，均測得 213 kΩ、載入 FIH RCL 4000 mAh 參數，電量顯示 70%。設計容量與滿充容量均回報 4068 mAh，剩餘電量計數器約 2513–2514 mAh。這些讀值不能用來判定電池健康度。1521 完整 OTA 尚未刷入實機。

**刷入前**請備份重要資料。更換過電池的手機請先確認規格與原廠相容；載入電池參數可能重設電量計學習值和循環次數。

## 1438 修正電池識別與容量讀值

參照原廠 7083 的電池識別流程，修正部分手機顯示 `Unknown Battery`、容量讀值為 0 的問題。只有在原本的查找失敗，且實測阻值介於 **236–244 kΩ** 時，才改用 240 kΩ 的原廠參數重試。系統仍保留實測阻值，未修改關機電源管理或充電曲線。

### 實機驗證範圍

在一台執行 0846 的 RCL PVT 手機上測試1438 核心。實測阻值為 236 kΩ，修正後成功載入 FIH RCL 4000 mAh 電池參數。

| 電量計讀值 | 修正前 | 修正後 |
| --- | ---: | ---: |
| 設計容量 | 0 mAh | 4068 mAh |
| 滿充容量 | 0 mAh | 4068 mAh |
| 剩餘電量計數器 | 0 mAh | 約 1791 mAh |

4068 mAh 是電量計回報值，不能據此判定電池健康度。**尚未驗證關機耗電是否改善。** 測試核心首次重新啟動後未自動連回 ADB，拔線並按電源鍵冷開機後完成驗證。當時僅測試核心。

若更換過電池，請先確認電池規格與原廠相容。載入參數時，電量計可能重設學習值及循環次數。

## 0846 修正播放中重新開啟 Dolby Atmos 後音效失效

音樂持續播放時，關閉再開啟杜比，過去可能出現開關顯示已開啟、系統卻仍將音效掛起的情況。0846 已將修正整合進 AudioFlinger，保留 Qualcomm 音量監聽，不需另外安裝 Magisk 修復模組。

### 0846 完整包實機測試

在一台 Razer Phone 第一代（`cheryl`）上從 0435 保留資料升級至 0846，略過 OTA 安裝後的編譯最佳化。使用同版開機映像檔重新取得 Magisk 30.6 Root，並移除舊的 `cheryl_dap0435` 模組。

| 測試項目 | 實測結果 |
| --- | --- |
| Dolby Atmos | 使用網易雲音樂透過手機喇叭持續播放，連續關閉再開啟 5 輪。5 次關閉與 5 次開啟均成功，每次開啟後 DAP 都恢復執行，未被系統掛起。 |
| 音訊服務 | 5 輪測試期間播放工作階段不變，音訊服務未重新啟動，Qualcomm 音量監聽持續運作。 |
| 擴容卡 | 首次進入 Android 時，加密 ext4 microSD 通過檔案系統檢查並自動掛載，無須手動重掛。 |
| 資料比對 | 卡片識別碼與 50 個第三方 App 的清單均與升級前一致。原有 352 筆共享檔案的路徑與大小均相符，未逐一比對檔案內容。 |

測試使用 ROM 內建的音效修正，透過 AudioFlinger 確認引擎狀態。未評估主觀聽感，也未測試藍牙或 USB 耳機。

## 0435 修正擴容卡首次開機無法掛載

先前將 microSD 設為內部儲存空間後，更新系統第一次開機可能找不到卡片，移到卡上的 App 也會暫時消失。原因是其他程序可能沿用檢查前的臨時掛載，讓檔案系統檢查回報「裝置忙碌」。

0435 改由 e2fsck 直接檢查加密 ext4 擴容卡，通過後才掛載。可攜式 SD 卡的處理方式不變。**已經擴容的卡片不必重新格式化。**

實測一台 cheryl 從 0358 保留資料升級至 0435，首次開機即自動掛載，不需再重開機。卡片識別碼、49 個第三方 App 的清單，以及 346 筆共享檔案的路徑與大小均與更新前一致。這次未逐一比對檔案內容。

## 從同系列 PE13 更新

1. 確認機型、Bootloader 解鎖狀態及可用的還原方式。先將手機和擴容卡的重要資料備份到其他裝置。解鎖 Bootloader 可能清除資料。
2. 若仍使用 0435 的 `cheryl_dap0435` 或舊的 `cheryl_dax1714` 模組，請先停用。若曾另裝相機測試版，更新後請確認它沒有覆蓋內建版本。
3. 使用相容的 Recovery 安裝上方完整 A/B OTA ZIP。純淨版未內建 Root，不需另外刷入 boot 映像檔。GitHub 自動產生的 Source code 壓縮檔和 `source-patches.zip` 都不是刷機包。
4. 開機解鎖後，檢查「設定 → 儲存空間」與移至卡上的 App。若卡片仍未顯示，**請勿格式化或忘記卡片**，保留錯誤訊息並回報。

首次將卡片格式化為內部儲存空間會清空卡片，並將它綁定這台手機。需要跨裝置讀取時，請選擇可攜式儲存空間。

### 選用：Magisk Root

需要 Root 時，請使用與目前系統相同版本的映像檔。執行 1649 時，下載 [1649 同版乾淨 boot.img](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/download/pe13-cheryl-20270101-1649-pd-pps-clean/PixelExperience_cheryl-13.0-20270101-1649-clean-boot.img)，在目標手機的 Magisk 選擇「安裝 → 選擇並修補一個檔案」。保留原始映像檔，確認可還原後再依 [Magisk 官方說明](https://topjohnwu.github.io/Magisk/install.html) 操作。若無法進入 Download／Fastboot 模式，請先不要刷入。不同版本的映像檔不可混用，KernelSU Next 已停止支援。

## 內建功能與歷代修正

- **原廠相機**：1748 整合相機與鏡頭切換修正，1856 修正錄影模式與停錄後切換鏡頭，0358 改善首次拍照不存檔與後鏡頭 4K 停錄卡頓。停錄後請等存檔完成再切換鏡頭。僅為原廠相機預設授予可撤銷的舊版儲存讀寫權限，撤銷後可能無法啟動。
- **Dolby Atmos**：內建音效介面與服務，修正跨使用者權限造成的服務反覆重啟，不需另裝修復模組。
- **充電**：保留 PPS 協商修正，恢復 7083 原廠曲線。電池側目標為 0–25% 3.9 A、26–100% 1.9 A，不再沿用 1624 的 90% 後 1 A 限制。實際電流仍受溫控與硬體保護調節。
- **指紋與 USB**：已確認長時間待機後指紋喚醒失效的問題修復。修正 Windows MTP 重複列出儲存空間。Recovery 加入使用者空間 fastbootd，並未替換原廠 Bootloader。
- **系統介面**：修正主畫面搜尋、最近使用的應用程式、桌布、NFC 與關機鬧鐘初始化。可從「設定 → 系統 → 手勢 → 系統導覽 → 手勢導覽旁的齒輪」隱藏手勢列並取消底部留白。

## 原始碼

[核心](source/0435/kernel/razer/msm8998/) · [裝置樹](source/0435/device/razer/cheryl/) · [vold](source/0435/system/vold/) · [系統補丁](source/0435/patches/) · [建置指南](source/0435/README.md) · [0846 音訊補丁與建置](source/0846/) · [1438 電池識別補丁與建置](source/1438/) · [1521 電池識別重試補丁與建置](source/1521/) · [1649 充電補丁與建置](source/1649/)

請用 Linux 上區分大小寫的檔案系統取用完整核心。只想刷機請下載 Release 的 OTA，不必複製整個倉庫。

[1338 原始碼](source/1338/) · [1624 原始碼](source/1624/) · [舊版下載與實測紀錄](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/blob/b635eeed3d6cc1f008233aab5150cbef5742d652/README.md)

## 回報問題

請透過 [GitHub Issues](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/issues) 提供建置版本、原系統版本、操作步驟，以及相關錯誤訊息。回報充電問題時，請附上電量、是否開機、充電器與線材；有功率計時再附電壓和電流。貼上記錄前，請移除裝置序號、帳號及其他個人資訊。

## 上游專案

- [PixelExperience 13 原始碼清單](https://github.com/PixelExperience/manifest/tree/thirteen)
- [LineageOS 20 的 `cheryl` 裝置樹](https://github.com/LineageOS/android_device_razer_cheryl/tree/lineage-20)
- [LineageOS 的 Razer MSM8998 核心](https://github.com/LineageOS/android_kernel_razer_msm8998/tree/lineage-20)
