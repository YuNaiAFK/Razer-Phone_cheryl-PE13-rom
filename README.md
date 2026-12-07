# Razer Phone（第一代）｜PixelExperience 13

這是為 **Razer Phone 第一代（代號 `cheryl`）** 移植的非官方 PixelExperience 13，基於 Android 13。**不適用於 Razer Phone 2（`aura`）或其他機型。**

> **非官方預發行版。** 1614 已在 Razer Phone 第一代實機開機，並通過最近使用的應用程式及主畫面搜尋測試。**KernelSU Root 尚未驗證。**

## 下載與版本選擇

| 版本 | 適合誰 | 下載 |
| --- | --- | --- |
| **1614 最近任務修正版（KSU 測試）** | 想使用已驗證的最近任務與主畫面搜尋修正 | [發行說明與 ROM ZIP](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/tag/pe13-cheryl-20261207-1614-thumbnailfix-ksu-test) |
| 0006 一般版 | 不需要 Root，或要保留已驗證可開機的一般版 | [發行說明](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/tag/pe13-cheryl-20261207-0006) |
| 0503 KernelSU 測試版 | 需要舊版作為比對 | [發行說明與 ROM ZIP](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/tag/pe13-cheryl-20261207-0503-ksu-test) |

以上皆為 Android 13（API 33）的完整 A/B OTA ZIP，核心基於 Linux 4.4.302。1614 內含 KernelSU Next 開機映像，但建置號不代表 Root 已啟用。

## 實機驗證

- **1614 最近使用的應用程式**：可顯示縮圖卡片，點選「設定」卡片可切回設定頁面。
- **1614 主畫面搜尋**：搜尋輸入框和結果列表可正常開啟，測試時未重現 Pixel 啟動器當機。
- **先前版本**：0006 一般版已測試開機與指紋解鎖；0503 一般版已確認 NFC 與桌布更換可用。

下載後可使用 PowerShell 的 `Get-FileHash -Algorithm SHA256 -LiteralPath '你的 ROM.zip'`，與對應 GitHub 發行附件的 SHA-256 比對。

## 已知限制

- **人臉解鎖**：未提供。
- **KernelSU**：0006 一般版不包含；1614 已確認開機，但尚未驗證 Root。測試版發行附件未提供管理器 APK。
- **其他功能**：120 Hz 顯示、觸控、相機、音訊、行動網路與 microSD 尚無完整測試紀錄。

## 刷機前

1. 確認裝置是 `cheryl`，並確認 Bootloader 解鎖狀態。解鎖可能會清除使用者資料；請先備份，不要為了備份才解鎖。
2. 備份相片、檔案與應用程式資料；驗證器和重要聊天紀錄請另外使用應用程式內建功能匯出。備份完成後，保留目前系統可用的還原途徑。
3. 一般版曾透過 Recovery 安裝並開機；1614 也已在實機完成安裝並開機。建置會產生同版 `boot.img`，沒有獨立的 `recovery.img`；目前 GitHub 發行頁提供的是 **ROM ZIP**。不要使用其他機型的映像檔，也不要把 OTA ZIP 當成分割區映像檔直接刷入。

## 回報問題

請透過 [GitHub Issues](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/issues) 提供建置版本、原系統版本、操作步驟，以及相關錯誤訊息。貼上記錄前，請移除裝置序號、帳號及其他個人資訊。

## 上游專案

- [PixelExperience 13 原始碼清單](https://github.com/PixelExperience/manifest/tree/thirteen)
- [LineageOS 20 的 `cheryl` 裝置樹](https://github.com/LineageOS/android_device_razer_cheryl/tree/lineage-20)
- [LineageOS 的 Razer MSM8998 核心](https://github.com/LineageOS/android_kernel_razer_msm8998/tree/lineage-20)
