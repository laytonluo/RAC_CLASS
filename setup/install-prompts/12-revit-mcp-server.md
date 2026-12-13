# 12 Revit MCP Server（Claude 端）：安裝 Prompt

- 對應清單項目：12 Revit MCP Server（Claude 端）
- 官方／來源：—
- 完成條件：Claude 能回報目前開啟的專案名稱與 Revit 版本

## 使用方式

1. 開啟 Claude Code（桌面版的 Code 分頁，或終端機輸入 `claude`）
2. 複製下面整段 Prompt，貼上並送出
3. Claude 每次要執行指令前都會詢問，請看過內容再同意
4. 完成後，對照上面的「完成條件」自行確認

## Prompt

```text
請幫我安裝 Revit MCP Server（Claude 端），並註冊到 Claude。
前置：我已完成清單 05（Node.js）與清單 11（Revit MCP 外掛）。
1. 先問我：我現在用的是 Claude Code 還是 Claude Desktop。
2. 閱讀清單 11 的外掛倉庫 README（https://github.com/mcp-servers-for-revit/revit-mcp-plugin），找出它搭配的 MCP Server 專案（可能與外掛在同一個倉庫，也可能是另一個倉庫，以 README 為準）。找不到的話請告訴我，不要自己猜測網址。
3. 把該 Server 專案 git clone 到 C:\BIMCourse\mcp（資料夾不存在先問我）。
4. 依該專案 README 安裝相依套件並建置（例如 npm install 與 npm run build，以 README 為準）。
5. 註冊 MCP（這一步最容易出錯，請照下列做法）：
   a. 先找出該專案 README 提供的設定範例（command 與 args），把其中的路徑換成我電腦上的實際完整路徑。入口檔必須是實際存在的檔案（例如建置後的 build\index.js），請先確認它存在。
   b. 如果我用 Claude Desktop：設定檔是 %APPDATA%\Claude\claude_desktop_config.json。
      請直接用檔案工具操作，不要叫我手動複製貼上，步驟如下：
      ① 用 Read 讀取目前設定檔；若檔案不存在，先建立內容為 {"mcpServers":{}} 的空白設定。
      ② 備份：把目前內容寫入同資料夾的 claude_desktop_config.backup.json（已有備份則加上日期後綴避免覆蓋）。
      ③ 在 mcpServers 底下新增本項目設定，保留其他既有項目不動；路徑的反斜線寫成兩個，或改用斜線。
      ④ 用 Write/Edit 把合併後的 JSON 直接寫回原檔案。
      ⑤ 在對話中顯示寫入後的完整 JSON，讓我確認內容正確後再繼續。
   c. 如果我用 Claude Code：使用 claude mcp add <名稱> --scope user -- <command> <args>，完成後執行 claude mcp list 確認。
   d. 請我完全結束 Claude（桌面版要連系統匣一起結束）後重新開啟，設定才會生效。
   e. 不確定我用哪一種，或設定檔格式和預期不同時，先問我，不要硬改。
   Revit MCP 的設定格式範例（實際以 README 為準，路徑要換成我電腦上的實際路徑）：
   {
     "mcpServers": {
       "revit-mcp": {
         "command": "node",
         "args": ["<建置後的檔案完整路徑>\\build\\index.js"]
       }
     }
   }
6. 告訴我是否需要重開 Claude。接著請我開啟 Revit 並開啟一個專案，到功能區「增益集」分頁，確認 Revit MCP Switch 顯示 On（Listening on port 8080）；不是 On 就點一下按鈕開啟。
7. 依 https://github.com/laytonluo/RAC_CLASS/blob/main/setup/mcp-test.md 的 Revit 測試 Prompt 驗證：回報目前開啟的專案名稱、Revit 版本，以及作用中視圖。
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
