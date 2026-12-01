# 20 netDxf：安裝 Prompt

- 對應清單項目：20 netDxf
- 官方／來源：https://github.com/haplokuon/netdxf
- 完成條件：dotnet build 成功完成，沒有錯誤

## 使用方式

1. 開啟 Claude Code（桌面版的 Code 分頁，或終端機輸入 `claude`）
2. 複製下面整段 Prompt，貼上並送出
3. Claude 每次要執行指令前都會詢問，請看過內容再同意
4. 完成後，對照上面的「完成條件」自行確認

## Prompt

```text
請幫我下載並建置 netDxf（讀寫 DXF 檔的 .NET 函式庫）。
來源：https://github.com/haplokuon/netdxf
前置：我已完成清單 03（Git）。
1. 先執行 dotnet --version 檢查是否已安裝 .NET SDK。已安裝就回報版本。未安裝的話，先閱讀該倉庫的 README 與專案檔（.csproj）確認需要的 .NET 版本並告訴我，我同意後再用 winget 安裝對應的 .NET SDK（例如 winget install --id Microsoft.DotNet.SDK.8 -e，版本以專案需求為準）。
2. 在 C:\BIMCourse 底下 git clone 上面的倉庫（資料夾不存在先問我）。
3. 依 README 在專案資料夾執行 dotnet build，回報是否成功。有警告可以略過；有錯誤請說明原因與下一步。
4. 簡短告訴我：如果我要在自己的 C# 專案使用 netDxf，可以用 NuGet 加入（dotnet add package netDxf），並說明和「clone 後自行建置」兩種做法的差別。
完成條件：dotnet build 成功完成，沒有錯誤。

共通規則：
- 我的作業系統是 Windows，課程資料夾是 C:\BIMCourse（不存在的話，先問我，我同意後再建立）。
- 每個會改動系統的指令，執行前先用一句話說明要做什麼。
- 只從官方來源下載（上面指定的網址或 winget），不要使用其他網站。
- 完成後用「完成條件」驗證，並回報：安裝前狀態、做了什麼、驗證結果。失敗時說明原因與下一步，不要假裝成功。
```

## 遇到問題

- 把錯誤訊息完整複製（或截圖）貼給 Claude，請它「依錯誤訊息排除，並說明原因」
- 仍無法解決，請到本倉庫的 Issues 回報，並附上軟體版本與錯誤訊息
