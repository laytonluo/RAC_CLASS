# 23 C# 建置環境（.NET SDK，AI 代為編譯用）：安裝 Prompt

- 對應清單項目：23 C# 建置環境（.NET SDK，AI 代為編譯用）
- 官方／來源：https://dotnet.microsoft.com/download
- 完成條件：dotnet --list-sdks 顯示符合軟體年份的 SDK，且測試專案 dotnet build 成功

## 使用方式

1. 開啟 Claude Code（桌面版的 Code 分頁，或終端機輸入 `claude`）
2. 複製下面整段 Prompt，貼上並送出
3. Claude 每次要執行指令前都會詢問，請看過內容再同意
4. 完成後，對照上面的「完成條件」自行確認

## Prompt

```text
請幫我準備「讓 Claude 替我編譯 C# 增益集」所需的 .NET 建置環境（我不會自己寫或編譯程式，之後由 Claude 代為編譯）。
1. 先問我：要開發 AutoCAD、Revit，還是兩者都要。
2. 檢查已安裝的 AutoCAD 與 Revit 年份（查 C:\Program Files\Autodesk 底下的資料夾名稱），並執行 dotnet --list-sdks 與 dotnet --list-runtimes 查看現況。
3. 依年份決定需要的 SDK：2022 到 2024 編譯 net48、2025 到 2026 編譯 net8.0-windows、2027 編譯 net10.0-windows。新版 SDK 可編譯舊目標；請只安裝實際需要的版本，不要全裝。net48 專案若缺少參考組件，請告訴我處理方式（例如使用 NuGet 的 Microsoft.NETFramework.ReferenceAssemblies 套件，或安裝 .NET Framework 4.8 Developer Pack），不要自己猜。
4. 缺少的 SDK，優先用 winget 安裝（先用 winget search Microsoft.DotNet.SDK 確認實際的套件 ID，不要憑記憶）。winget 不能用時，引導我到 https://dotnet.microsoft.com/download 下載。執行前先說明，並等我同意。
5. 安裝後，在 C:\BIMCourse\buildtest 建立一個最小的測試專案並執行 dotnet build，確認能成功建置；完成後告訴我測試資料夾位置，不要刪除任何檔案。
6. 回報：偵測到的年份、需要的目標框架、已安裝與新裝的 SDK、建置測試結果。
完成條件：dotnet --list-sdks 顯示符合我軟體年份的 SDK，且測試專案 dotnet build 成功。

共通規則：
- 我的作業系統是 Windows，課程資料夾是 C:\BIMCourse（不存在的話，先問我，我同意後再建立）。
- 每個會改動系統的指令，執行前先用一句話說明要做什麼。
- 只從官方來源下載（上面指定的網址或 winget），不要使用其他網站。
- 完成後用「完成條件」驗證，並回報：安裝前狀態、做了什麼、驗證結果。失敗時說明原因與下一步，不要假裝成功。
```

## 遇到問題

- 把錯誤訊息完整複製（或截圖）貼給 Claude，請它「依錯誤訊息排除，並說明原因」
- 仍無法解決，請到本倉庫的 Issues 回報，並附上軟體版本與錯誤訊息
