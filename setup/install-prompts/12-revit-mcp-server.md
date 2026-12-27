# 12 Revit MCP Server（Claude 端）：安裝 Prompt

- 對應清單項目：12 Revit MCP Server（Claude 端）
- 官方／來源：https://github.com/mcp-servers-for-revit/mcp-servers-for-revit
- 完成條件：Claude 能回報目前開啟的專案名稱與 Revit 版本

## 使用方式

1. 開啟 Claude Code（桌面版的 Code 分頁，或終端機輸入 `claude`）
2. 複製下面整段 Prompt，貼上並送出
3. Claude 每次要執行指令前都會詢問，請看過內容再同意
4. 完成後，對照上面的「完成條件」自行確認

## Prompt

```text
請幫我安裝 Revit MCP Server（Claude 端），並註冊到 Claude。
來源：https://github.com/mcp-servers-for-revit/mcp-servers-for-revit
前置：我已完成清單 05（Node.js 18 以上）與清單 11（Revit MCP 外掛）。
MCP Server 是 npm 套件 mcp-server-for-revit，用 npx 執行，不需要 git clone 或自行建置。
1. 先問我：我現在用的是 Claude Code 還是 Claude Desktop。
2. 如果我用 Claude Desktop：設定檔是 %APPDATA%\Claude\claude_desktop_config.json。
   請直接用檔案工具操作，不要叫我手動複製貼上：
   ① 讀取目前設定檔；若不存在，先建立內容為 {"mcpServers":{}} 的空白設定。
   ② 備份到同資料夾的 claude_desktop_config.backup.json（已有備份則加上日期後綴）。
   ③ 在 mcpServers 底下新增下列項目，保留其他既有項目：
      "mcp-server-for-revit": { "command": "cmd", "args": ["/c", "npx", "-y", "mcp-server-for-revit"] }
   ④ 若已有舊版的 revit-mcp 項目，先問我要不要移除。
   ⑤ 寫入後顯示完整 JSON 讓我確認。
3. 如果我用 Claude Code：執行 claude mcp add mcp-server-for-revit -- cmd /c npx -y mcp-server-for-revit，完成後執行 claude mcp list 確認。
4. 請我完全結束 Claude（桌面版要連系統匣一起結束）後重新開啟，設定才會生效。
5. 請我開啟 Revit 與一個專案，確認已按 Revit MCP Switch 開啟服務。
6. 依 https://github.com/laytonluo/RAC_CLASS/blob/main/setup/mcp-test.md 的 Revit 測試 Prompt 驗證：回報目前開啟的專案名稱、Revit 版本，以及作用中視圖。
完成條件：Claude 能回報目前開啟的專案名稱與 Revit 版本。

共通規則：
- 我的作業系統是 Windows，課程資料夾是 C:\BIMCourse（不存在的話，先問我，我同意後再建立）。
- 每個會改動系統的指令，執行前先用一句話說明要做什麼。
- 只從官方來源下載（上面指定的網址或 winget），不要使用其他網站。
- 完成後用「完成條件」驗證，並回報：安裝前狀態、做了什麼、驗證結果。失敗時說明原因與下一步，不要假裝成功。
```

## 遇到問題

- 把錯誤訊息完整複製（或截圖）貼給 Claude，請它「依錯誤訊息排除，並說明原因」
- 仍無法解決，請到本倉庫的 Issues 回報，並附上軟體版本與錯誤訊息
