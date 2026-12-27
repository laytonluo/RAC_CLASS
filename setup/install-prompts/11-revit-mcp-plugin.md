# 11 Revit MCP 外掛（Revit 端）：安裝 Prompt

- 對應清單項目：11 Revit MCP 外掛（Revit 端）
- 官方／來源：https://github.com/mcp-servers-for-revit/mcp-servers-for-revit
- 完成條件：重開 Revit 無錯誤對話框，Revit MCP Plugin 面板出現 Revit MCP Switch 與 Settings 按鈕，且已開啟服務

## 使用方式

1. 開啟 Claude Code（桌面版的 Code 分頁，或終端機輸入 `claude`）
2. 複製下面整段 Prompt，貼上並送出
3. Claude 每次要執行指令前都會詢問，請看過內容再同意
4. 完成後，對照上面的「完成條件」自行確認

## Prompt

```text
請幫我安裝 Revit MCP 外掛（Revit 端）。
來源：https://github.com/mcp-servers-for-revit/mcp-servers-for-revit
前置：我已安裝 Revit (2020～2026)。
1. 先問我：Revit 的年份。並請我先關閉 Revit。
2. 到該倉庫的 Releases 頁面，找出與我的 Revit 年份相符的 ZIP (檔名例如 mcp-servers-for-revit-v1.0.0-Revit2026.zip)，把檔案名稱給我確認後再下載。
3. 解壓縮到 %AppData%\Autodesk\Revit\Addins\<我的 Revit 年份>\。放入前先告訴我要放哪些檔案；應包含 mcp-servers-for-revit.addin 與 revit_mcp_plugin 資料夾。
   若裡面已有舊版 revit-mcp 外掛，先告訴我，不要直接覆蓋。
4. 對放入的 DLL 與 .addin 執行 Unblock-File 解除封鎖，並列出最後資料夾內的檔案給我看。
5. 請我開啟 Revit。第一次載入時 Revit 可能跳出安全性對話框，請引導我選擇「永遠載入（Always Load）」。
6. 引導我在 Revit MCP Plugin 面板按 Settings，勾選要使用的指令後存檔。
7. 提醒我：按 Revit MCP Switch 開啟服務（再按一次會停止），每次重開 Revit 都要確認一次。
完成條件：重開 Revit 無錯誤對話框，面板出現 Revit MCP Switch 與 Settings 按鈕，且已開啟服務。

共通規則：
- 我的作業系統是 Windows，課程資料夾是 C:\BIMCourse（不存在的話，先問我，我同意後再建立）。
- 每個會改動系統的指令，執行前先用一句話說明要做什麼。
- 只從官方來源下載（上面指定的網址或 winget），不要使用其他網站。
- 完成後用「完成條件」驗證，並回報：安裝前狀態、做了什麼、驗證結果。失敗時說明原因與下一步，不要假裝成功。
```

## 遇到問題

- 把錯誤訊息完整複製（或截圖）貼給 Claude，請它「依錯誤訊息排除，並說明原因」
- 仍無法解決，請到本倉庫的 Issues 回報，並附上軟體版本與錯誤訊息
