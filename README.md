# Razer Phone（第一代）｜PixelExperience 13

這是為 **Razer Phone 第一代（代號 `cheryl`）** 移植的非官方 PixelExperience 13，基於 Android 13。**不適用於 Razer Phone 2（`aura`）或其他機型。**

> **預發行測試版。** 刷機包已通過離線檢查，但尚未在實機驗證開機或硬體功能。不建議直接用作日常系統。

## 下載

- [下載 ROM ZIP（約 1.32 GiB）](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/download/pe13-cheryl-20261207-0006/PixelExperience_cheryl-13.0-20261207-0006-UNOFFICIAL.zip)
- [查看發行說明](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/tag/pe13-cheryl-20261207-0006)

| 項目 | 資訊 |
| --- | --- |
| 建置版本 | `PixelExperience_cheryl-13.0-20261207-0006-UNOFFICIAL` |
| 系統版本 | Android 13（API 33） |
| 套件類型 | 完整 A/B OTA ZIP |
| 核心版本 | Linux 4.4.302 |
| 離線檢查 | ZIP 完整性通過；OTA 中繼資料標記為 `cheryl` |

GitHub 發行附件提供 **SHA-256**，可用來檢查下載檔案是否完整。在 Windows PowerShell 中，進入 ZIP 所在的資料夾後執行：

```powershell
Get-FileHash -Algorithm SHA256 .\PixelExperience_cheryl-13.0-20261207-0006-UNOFFICIAL.zip
```

應與 GitHub 顯示的雜湊值一致：

```text
325b2f5fd60c2bb70df07487e724137f30293a2d09ebdb0f84ef8bdc026d430c
```

## 已知限制

- **指紋解鎖**：已包含電源鍵指紋感應器的驅動、服務及韌體；錄入和解鎖尚未實測。
- **人臉解鎖、KernelSU**：此發行版未包含。
- **實機相容性**：首次開機、120 Hz 顯示、觸控、相機、音訊、行動網路與 microSD 尚未驗證。

## 刷機前

1. 確認裝置是 `cheryl`，並確認 Bootloader 解鎖狀態。解鎖可能會清除使用者資料；請先備份，不要為了備份才解鎖。
2. 備份相片、檔案與應用程式資料；驗證器和重要聊天紀錄請另外使用應用程式內建功能匯出。備份完成後，保留目前系統可用的還原途徑。
3. 本版的 Recovery 安裝流程還沒實機確認。建置會產生同版 `boot.img`，沒有獨立的 `recovery.img`；目前 GitHub 發行頁提供的是 **ROM ZIP**。不要使用其他機型的映像檔，也不要把 OTA ZIP 當成分割區映像檔直接刷入。

## 回報問題

請透過 [GitHub Issues](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/issues) 提供建置版本、原系統版本、操作步驟，以及相關錯誤訊息。貼上記錄前，請移除裝置序號、帳號及其他個人資訊。

## 上游專案

- [PixelExperience 13 原始碼清單](https://github.com/PixelExperience/manifest/tree/thirteen)
- [LineageOS 20 的 `cheryl` 裝置樹](https://github.com/LineageOS/android_device_razer_cheryl/tree/lineage-20)
- [LineageOS 的 Razer MSM8998 核心](https://github.com/LineageOS/android_kernel_razer_msm8998/tree/lineage-20)
