# Razer Phone（第一代）｜PixelExperience 13

這是為 **Razer Phone 第一代（代號 `cheryl`）** 移植的非官方 PixelExperience 13，基於 Android 13。**不適用於 Razer Phone 2（`aura`）或其他機型。**

> **不需要 Root 請選純淨版；需要 Root 請用 Magisk。** KernelSU Next 在本機的 1614 測試版無法使用，已停止支援。

## 下載

- **[1338 SD 卡內部儲存正式版](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/tag/pe13-cheryl-20261209-1338-sd-adopt-ext4-clean)**：設定可將 microSD 格式化為加密 ext4；已實測重開機後自動掛載並正確讀回加密檔案。另提供 [1338 同版乾淨 boot.img](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/download/pe13-cheryl-20261209-1338-sd-adopt-ext4-clean/PixelExperience_cheryl-13.0-20261209-1338-clean-boot.img) 供自行用 Magisk 修補。
- **[1624 充電降速正式版](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/tag/pe13-cheryl-20261208-1624-charge90-test-clean)**：90% 起降低電池充電電流，90% 前維持原廠分段；純淨版、不內建 Root。另提供 [1624 同版乾淨 boot.img](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/download/pe13-cheryl-20261208-1624-charge90-test-clean/PixelExperience_cheryl-13.0-20261208-1624-clean-boot.img) 供自行用 Magisk 修補。
- [0231 指紋恢復測試版](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/tag/pe13-cheryl-20261208-0231-fpc-resume-test)：用於驗證長時間待機後的指紋喚醒，問題仍可能重現。

- **[0056 純淨正式版](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/tag/pe13-cheryl-20261208-0056-mtp-fix-clean)**：修正 USB 檔案傳輸重複顯示儲存空間。另提供 [0056 同版乾淨 boot.img](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/download/pe13-cheryl-20261208-0056-mtp-fix-clean/PixelExperience_cheryl-13.0-20261208-0056-clean-boot.img) 供自行用 Magisk 修補。
- **[1756 純淨版](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/tag/pe13-cheryl-20261207-1756-gesture-edge-clean)**：隱藏手勢列時一併取消底部預留空間。另提供 [1756 同版乾淨 boot.img](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/download/pe13-cheryl-20261207-1756-gesture-edge-clean/PixelExperience_cheryl-13.0-20261207-1756-clean-boot.img) 供自行修補。
- [1703 純淨版](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/tag/pe13-cheryl-20261207-1703-clean)：上一版，已實測原有手勢列開關與 Magisk Root。
- [0006 一般版](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/tag/pe13-cheryl-20261207-0006)：不含 Root 的舊版，不含後續的主畫面搜尋與最近任務修正。
- **已停止支援的測試版**： [1614](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/tag/pe13-cheryl-20261207-1614-thumbnailfix-ksu-test) 和 [0503](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/tag/pe13-cheryl-20261207-0503-ksu-test) 的 KSU 測試包保留供比對，不建議用來取得 Root。

ROM 為 Android 13（API 33）的完整 A/B OTA ZIP，核心基於 Linux 4.4.302。下載後可用 PowerShell 的 `Get-FileHash -Algorithm SHA256 -LiteralPath '你的 ROM.zip'`，與 GitHub 發行附件的 SHA-256 比對。

## 版本變更

### 1338 正式版新增

- 在設定選擇「格式化為內部儲存空間」時，microSD 直接建立加密 ext4 私有卷，而不是 F2FS；便攜式儲存流程不變。
- 修正 SD 卡私有 ext4 卷的軟體加密讀取；內建儲存的 ICE 硬體加密不變。保留 1624 的充電曲線與既有修正。
- 格式化會清空 SD 卡，且卡片會綁定這台手機。只想存放可在其他裝置讀取的檔案，請選便攜式儲存。

### 1624 正式版新增

- **90% 起降低充電電流**：90% 前沿用原廠 7083 的分段曲線，90% 起將電池側電流目標降為 1.0 A。保留原有的充滿終止、回充閾值與溫控。

| 電量 | 電池側充電電流目標 |
| --- | ---: |
| 0–25% | 3.9 A（原廠） |
| 26–89% | 1.9 A（原廠） |
| 90–100% | 1.0 A |

這些數值是電池側目標，不是 USB 輸入電流或保證功率。已離線核對最終 OTA 中的開機映像與核心電流表。

### 1624 延續的修正

- **PPS 充電**：修正協商電流超出充電晶片可設定範圍時，切換 PPS 後可能掉到接近 0 W 的問題。保留 `PPSDIAG` 診斷記錄，不強制升壓。
- **指紋喚醒**：調整待機恢復時的指紋中斷處理；長時間待機後仍可能失效。
- **關機鬧鐘**：先完成設定初始化，再註冊廣播並同步目前的鬧鐘，修正初始化順序。
- **USB 檔案傳輸（MTP）**：修正 Windows 重複列出 SD 卡和內部共用儲存空間。
- **手勢列**：隱藏時一併取消底部預留空間，保留手勢感應區。
- **主畫面與最近使用的應用程式**：修正搜尋框無法開啟、啟動器停止運作，以及最近使用的應用程式縮圖與卡片切換問題。
- **NFC 與桌布**：修正 NFC 無法使用及桌布無法更換的問題。

## 實機驗證

- **1338 SD 卡**：同一張卡從設定格式化為加密 ext4，不遷移資料。拔除電腦傳輸線並重新開機後，密鑰仍在，私有卷自動掛載，DE 與 CE 測試檔案逐位元組一致。

以下是較早建置的實測紀錄：

- **0056**：Windows USB 檔案傳輸重連 3 次，每次只顯示一個 SD 卡和一個內部共用儲存空間。
- **1614**：最近使用的應用程式可顯示縮圖並切回應用程式；主畫面搜尋框及結果列表可開啟。
- **1035**：同一 PPS 充電器與線材重插後，曾量到約 10 W，未重現切換後接近 0 W 的情況。
- **基本功能與早期建置**：機主確認 120 Hz 顯示、觸控、相機、音訊、行動網路與 microSD 正常；0006 已驗證開機與指紋解鎖，0503 一般版已確認 NFC 與桌布更換可用。

## 已知問題與限制

- **長時間待機後指紋可能失效**：0231 的喚醒修正在長時間待機後仍曾重現問題，尚未確認已完全解決。
- **PPS 不一定升到高壓**：1035 的測試中，手機曾從固定 5 V 切到 PPS、成功請求至約 5.28 V，之後主動下調。修正接近 0 W 的異常不代表一定會達到更高充電功率。
- **Download／Fastboot 可能無法進入**：曾在實機遇到。若無法確認可進入，先不要刷入 Magisk 修補過的 boot。
- **不支援人臉解鎖或 KernelSU Next**：純淨版不內建 Root；需要 Root 請使用同版乾淨 boot 自行用 Magisk 修補。

### 1624 待實機驗證

- 90% 切換前後的實際電流、充滿後是否停止充電，以及關機充電是否採用同一分段曲線。
- 關機鬧鐘修正後，長時間使用是否仍會遇到服務崩潰或非預期重啟。先前崩潰與指紋失效是否有關，尚未確認。

## 隱藏手勢列

路徑：**設定 → 系統 → 手勢 → 系統導覽 → 手勢導覽旁的齒輪 → 隱藏手勢列**。開關預設關閉。

- **1703**：只隱藏指示列，應用程式下方仍可能留有空間。機主已確認開關可正常使用。
- **1756 正式版**：開啟時也取消應用程式下方的導航列預留空間，讓內容延伸到底緣；手勢感應區保留。關閉後恢復原本配置。底部留白、返回、回到主畫面及最近任務手勢仍待 1756 實機驗證。

## 需要 Root 時

純淨版不內建 Root。1703 已實測 Magisk Root；1614 也曾使用 Magisk 30.6 取得 `uid=0(root)`。

1. 確認手機是 Razer Phone 第一代（`cheryl`），並在「設定 → 關於手機」確認建置版本。執行 **1338** 時，下載 [1338 同版乾淨 boot.img](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/download/pe13-cheryl-20261209-1338-sd-adopt-ext4-clean/PixelExperience_cheryl-13.0-20261209-1338-clean-boot.img)；執行 **1624** 時，下載 [1624 同版乾淨 boot.img](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/download/pe13-cheryl-20261208-1624-charge90-test-clean/PixelExperience_cheryl-13.0-20261208-1624-clean-boot.img)；執行 **1703** 時，下載 [1703 同版乾淨 boot.img](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/download/pe13-cheryl-20261207-1703-clean/PixelExperience_cheryl-13.0-20261207-1703-clean-boot.img)；如果目前執行 **1756**，請下載 [1756 同版乾淨 boot.img](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/download/pe13-cheryl-20261207-1756-gesture-edge-clean/PixelExperience_cheryl-13.0-20261207-1756-clean-boot.img)。如果目前執行 **0056**，請下載 [0056 同版乾淨 boot.img](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/releases/download/pe13-cheryl-20261208-0056-mtp-fix-clean/PixelExperience_cheryl-13.0-20261208-0056-clean-boot.img)。不同建置的 boot 映像不要混用。
2. 在要安裝 Root 的這台手機開啟 Magisk，選 **安裝 → 選擇並修補一個檔案**，再選剛下載的乾淨映像。這一步只產生修補檔，不會寫入分割區。
3. 修補完成後，將 `Download` 資料夾裡的 `magisk_patched-*.img` 備份到電腦，並保留原始乾淨映像。確認 Bootloader 已解鎖且有可用的還原方式，再參考 [Magisk 官方安裝說明](https://topjohnwu.github.io/Magisk/install.html) 寫入。如果無法進入 Download／Fastboot 模式，先不要刷入。

GitHub 只提供原始乾淨映像，不提供已修補的 boot。請勿使用其他手機、舊建置或 KSU 測試版的 boot。

## 刷機前

1. 確認裝置是 `cheryl`，並確認 Bootloader 解鎖狀態。解鎖可能會清除使用者資料；請先備份，不要為了備份才解鎖。
2. 備份相片、檔案與應用程式資料；驗證器和重要聊天紀錄請另外使用應用程式內建功能匯出。備份完成後，保留目前系統可用的還原途徑。
3. 一般版曾透過 Recovery 安裝並開機；1614 也已在實機完成安裝並開機。建置會產生同版 `boot.img`，沒有獨立的 `recovery.img`；1338、1624、0056、1756 與 1703 的發行頁皆提供 **ROM ZIP** 與選用的同版乾淨 **boot.img**；只安裝純淨 ROM 時不需要另外下載 boot.img。不要使用其他機型的映像檔，也不要把 OTA ZIP 當成分割區映像檔直接刷入。

## 回報問題

請透過 [GitHub Issues](https://github.com/YuNaiAFK/Razer-Phone_cheryl-PE13-rom/issues) 提供建置版本、原系統版本、操作步驟，以及相關錯誤訊息。回報充電問題時，請附上電量、是否開機、充電器與線材；有功率計時再附電壓和電流。貼上記錄前，請移除裝置序號、帳號及其他個人資訊。

## 原始碼

[1338 原始碼、固定上游版本與建置說明](source/1338/README.md) · [1624 原始碼](source/1624/README.md)

## 上游專案

- [PixelExperience 13 原始碼清單](https://github.com/PixelExperience/manifest/tree/thirteen)
- [LineageOS 20 的 `cheryl` 裝置樹](https://github.com/LineageOS/android_device_razer_cheryl/tree/lineage-20)
- [LineageOS 的 Razer MSM8998 核心](https://github.com/LineageOS/android_kernel_razer_msm8998/tree/lineage-20)
