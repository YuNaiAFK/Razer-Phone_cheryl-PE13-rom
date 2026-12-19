# cheryl 0435｜原始碼與建置

[核心](kernel/razer/msm8998/)、[裝置樹](device/razer/cheryl/) 和 [vold](system/vold/) 是已套用修改的完整專案快照，供直接閱讀。其餘 Android 專案以固定上游版本與差異檔提供。核心授權見 [COPYING](kernel/razer/msm8998/COPYING)，其餘檔案保留各自的授權。

## 套用到乾淨的 Android 原始碼樹

請在 Linux 區分大小寫的檔案系統操作。先將本倉庫放在 Android 工作區外，在新的 Android 工作區執行以下指令。將 SRC 改成這個目錄的絕對路徑。

```bash
SRC=/path/to/Razer-Phone_cheryl-PE13-rom/source/0435
repo init -u https://github.com/PixelExperience/manifest -b thirteen
cp "$SRC/manifest.xml" .repo/manifests/cheryl-0435.xml
repo init -m cheryl-0435.xml
repo sync -c
bash "$SRC/apply.sh" --check
bash "$SRC/apply.sh"
```

[projects.tsv](projects.tsv) 列出八個專案的基底提交與補丁。腳本先檢查全部版本和補丁，再依序套用。每份補丁均相對於上游，不要先套用舊版補丁，也不要再以快照覆蓋。已在各基底測試套用，變更檔案與 0435 建置工作區相符；未從空目錄重新同步並完整編譯。舊版 RenderScript 工具需要主機提供 ncurses/tinfo 5 相容函式庫。

0435 的掛載修正在 [PrivateVolume.cpp](system/vold/model/PrivateVolume.cpp) 與 [Ext4.cpp](system/vold/fs/Ext4.cpp)。只有 cheryl 的 MMC 私有 ext4 卷略過臨時掛載，保留 e2fsck 與原本的錯誤處理。

## 建置所需檔案

請依 [OEM 檔案清單](oem-files.txt) 準備相對於 `device/razer/cheryl/local-oem/blobs/` 的檔案。本目錄不包含專有二進位檔或私鑰。請自行準備所需的 GMS 與裝置檔案。若有權使用同版映像，可從 system 與 vendor 取出已修正的 APK 和程式庫，依 device/razer/cheryl/local-oem/Android.bp 與 oem.mk 指定路徑放入 local-oem/blobs/。相機、Dolby UI 與服務分別對應 CherylRazerCamera、CherylDaxUI、CheryldaxService；請留意匯入時的目錄和檔名不同。未修正的原廠 APK 不能直接替代。

- 相機：CameraCommandExecutor 關閉時只清除指向自身的共用參照，讓下一個鏡頭建立新執行器。
- Dolby：DaxService 的廣播接收與傳送皆使用 Process.myUserHandle()，不需要跨使用者權限。

在 Android 原始碼根目錄執行：

```bash
source build/envsetup.sh
lunch aosp_cheryl-userdebug
mka bacon
```

輸出位於 out/target/product/cheryl/。自行建置時，請注意簽章不同會影響更新相容性。

## 相對於 1748 的相機修正

camera-video-from-1748.patch 為獨立的 APK 差異檔，不屬於 projects.tsv 的八個 Android 專案。已使用本版映像中的相機時，無需重複套用。

若有權修改 1748 的 CherylRazerCamera.apk，可使用 baksmali 2.5.2 解開主 classes.dex，在輸出的 smali 根目錄使用 git apply -p2 套用此檔，再使用 smali 重新組譯。保留 classes2.dex 和其他資源，對齊 APK 並使用自己的金鑰簽署；不同簽章不能直接覆蓋安裝。

- 後鏡頭邏輯 ID 3 在錄影 API 不存在時，改用廣角 ID 0；儲存偏好時保留邏輯 ID，避免切換後卡在後鏡頭。
- 相機清單暫時為空時，避免讀取無效索引。預覽裝置中斷時，關閉失效連線並嘗試重建前景相機畫面；錄影中不強制重建，並限制重試頻率。
- 本次未修改麥克風增益或音訊路由。

## 相對於 1856 的相機修正

camera-still-4k-from-1856.patch 以 1856 版相機為基底。使用 1856 的 APK 時，只需在 baksmali 2.5.2 解開的主 classes.dex 目錄執行 git apply -p2 套用本補丁。若從 1748 開始，先套用上一節的相機補丁，重新組譯並以相同版本 baksmali 解開後，再套用本補丁。已使用本版 APK 時不需套用。

- 找不到可用的零快門延遲影像時，備用流程等待對焦與曝光結果各以 1.2 秒為限，逾時仍繼續拍攝。正常預拍功能保留。
- 使用者按下停止錄影時，ClipStop 在背景呼叫 MediaRecorder.stop()，完成後交由主執行緒更新介面與處理存檔結果。仍保留檔案同步寫入；停止期間防止重複點擊，離開錄影畫面時必須等候收尾。
