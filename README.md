# Razer Phone（第一代）｜PixelExperience 13

這是為 **Razer Phone 第一代（代號 `cheryl`）** 移植的非官方 PixelExperience 13，基於 Android 13。**不適用於 Razer Phone 2（`aura`）或其他機型。**

> **不需要 Root 請選純淨版；需要 Root 請用 Magisk。** KernelSU Next 在本機的 1614 測試版無法使用，已停止支援。

## 下載

- **[1703 純淨版](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/tag/pe13-cheryl-20261207-1703-clean)**：新增「隱藏手勢列」開關，不內建 Root。
- [0006 一般版](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/tag/pe13-cheryl-20261207-0006)：不含 Root 的舊版，不含後續的主畫面搜尋與最近任務修正。
- **已停止支援的測試版**： [1614](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/tag/pe13-cheryl-20261207-1614-thumbnailfix-ksu-test) 和 [0503](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/tag/pe13-cheryl-20261207-0503-ksu-test) 的 KSU 測試包保留供比對，不建議用來取得 Root。

ROM 為 Android 13（API 33）的完整 A/B OTA ZIP，核心基於 Linux 4.4.302。下載後可用 PowerShell 的 `Get-FileHash -Algorithm SHA256 -LiteralPath '你的 ROM.zip'`，與 GitHub 發行附件的 SHA-256 比對。

## 實機驗證

- **基本功能**：機主確認 120 Hz 顯示、觸控、相機、音訊、行動網路與 microSD 皆正常。
- **1614**：最近使用的應用程式可顯示縮圖，點選卡片可切回應用程式；主畫面搜尋框和結果列表可正常開啟。
- **先前版本**：0006 一般版已驗證開機與指紋解鎖；0503 一般版已確認 NFC 與桌布更換可用。
- **1703 手勢列**：設定 → 系統 → 手勢 → 系統導覽 → 手勢導覽旁的齒輪 → 隱藏手勢列。預設顯示，切換只影響指示列，不停用導覽手勢。機主已在 1703 實機確認「隱藏手勢列」可正常使用。
- **未提供**：人臉解鎖。

## 需要 Root 時

Magisk 30.6 已在 1614 實機以 `su -c id` 驗證回傳 `uid=0(root)`；機主也確認 1703 另行安裝 Magisk 後可正常使用 Root。純淨版不內建 Root。請用 [Magisk 官方安裝說明](https://topjohnwu.github.io/Magisk/install.html) 並選用**與目前系統同版的乾淨 boot 映像**，不要沿用舊版或 KSU 測試映像。如果無法進入 Download／Fastboot 模式，先確認有可用的還原方式，再考慮寫入修補映像。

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
