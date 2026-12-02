# 22 Revit SDK（建議，Revit API 開發者）：安裝 Prompt

- 對應清單項目：22 Revit SDK（建議，Revit API 開發者）
- 官方／來源：https://aps.autodesk.com/developer/overview/revit
- 完成條件：SDK 資料夾內有 Samples 資料夾與 API 說明文件

## 使用方式

1. 開啟 Claude Code（桌面版的 Code 分頁，或終端機輸入 `claude`）
2. 複製下面整段 Prompt，貼上並送出
3. Claude 每次要執行指令前都會詢問，請看過內容再同意
4. 完成後，對照上面的「完成條件」自行確認

## Prompt

```text
請協助我取得 Revit SDK（選用，進階）。
來源（Autodesk 官方）：https://aps.autodesk.com/developer/overview/revit
1. 先問我：Revit 的年份。
2. 先檢查我是否已安裝：搜尋 C:\Program Files\Autodesk 底下名稱含 Revit 與 SDK 的資料夾。找不到就如實告訴我。
3. 沒有的話，引導我用下列其中一種做法：(a) 從 Revit 安裝程式的「工具與公用程式」選裝 SDK；(b) 到上面的官方頁面（或我的 Autodesk 帳戶）下載與我 Revit 年份相符的 SDK。授權條款請我自己閱讀並同意，你不要代替我同意。
4. 安裝或解壓縮到沒有中文與空白的路徑。若可以自選路徑，建議 C:\BIMCourse\sdk\RevitSDK_<年份>。
5. 完成後列出資料夾第一層內容，確認有 Samples 資料夾與 API 說明文件。
6. 不要從非 Autodesk 的網站下載。另外提醒我：GitHub 上名稱像 RevitMCPSDK 的專案是社群專案，不是 Autodesk 的 Revit SDK。
完成條件：SDK 資料夾內有 Samples 資料夾與 API 說明文件。

共通規則：
- 我的作業系統是 Windows，課程資料夾是 C:\BIMCourse（不存在的話，先問我，我同意後再建立）。
- 每個會改動系統的指令，執行前先用一句話說明要做什麼。
- 只從官方來源下載（上面指定的網址或 winget），不要使用其他網站。
- 完成後用「完成條件」驗證，並回報：安裝前狀態、做了什麼、驗證結果。失敗時說明原因與下一步，不要假裝成功。
```

## 遇到問題

- 把錯誤訊息完整複製（或截圖）貼給 Claude，請它「依錯誤訊息排除，並說明原因」
- 仍無法解決，請到本倉庫的 Issues 回報，並附上軟體版本與錯誤訊息
