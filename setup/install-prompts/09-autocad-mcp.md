# 09 AutoCAD MCP：安裝 Prompt

- 對應清單項目：09 AutoCAD MCP
- 官方／來源：https://github.com/puran-water/autocad-mcp
- 完成條件：在 Claude 輸入「列出目前圖面的所有圖層」能得到回覆，且能回報目前開啟的圖檔名稱與 AutoCAD 版本

## 使用方式

1. 開啟 Claude Code（桌面版的 Code 分頁，或終端機輸入 `claude`）
2. 複製下面整段 Prompt，貼上並送出
3. Claude 每次要執行指令前都會詢問，請看過內容再同意
4. 完成後，對照上面的「完成條件」自行確認

## Prompt

```text
請幫我安裝並設定 AutoCAD MCP。
來源：https://github.com/puran-water/autocad-mcp
前置：我已安裝 AutoCAD，並完成清單 03（Git）、05（Node.js）、06（Python）。
1. 先問我：AutoCAD 的年份、我現在用的是 Claude Code 還是 Claude Desktop。
2. 在 C:\BIMCourse\mcp 底下 git clone 上面的倉庫（資料夾不存在先問我）。
3. 先完整閱讀該倉庫的 README，依「安裝／設定」章節操作。需要的套件請依 README 指定的方式安裝，不要自行猜測。
4. 若 README 要求在 AutoCAD 載入檔案（例如用 APPLOAD 載入 LISP），請一步一步引導我操作，並告訴我檔案的完整路徑。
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
6. 告訴我是否需要重開 Claude。AutoCAD 的 MCP 是用 LISP 啟動：請我開啟 AutoCAD 並開一張圖，然後引導我載入 autocad-mcp 的 lisp-code\mcp_dispatch.lsp（在命令列輸入 (load "完整路徑/lisp-code/mcp_dispatch.lsp")，路徑用斜線；請你依實際位置寫好完整指令給我複製。也可以用 APPLOAD 載入）。每個新開的圖面都要再載入一次（以該專案 README 為準）。
7. 載入後，用「列出目前圖面的所有圖層」測試，再依 https://github.com/laytonluo/RAC_CLASS/blob/main/setup/mcp-test.md 的 AutoCAD 測試 Prompt 驗證：回報目前開啟的圖檔名稱與 AutoCAD 版本。
完成條件：在 Claude 輸入「列出目前圖面的所有圖層」能得到回覆，且能回報目前開啟的圖檔名稱與 AutoCAD 版本。

共通規則：
- 我的作業系統是 Windows，課程資料夾是 C:\BIMCourse（不存在的話，先問我，我同意後再建立）。
- 每個會改動系統的指令，執行前先用一句話說明要做什麼。
- 只從官方來源下載（上面指定的網址或 winget），不要使用其他網站。
- 完成後用「完成條件」驗證，並回報：安裝前狀態、做了什麼、驗證結果。失敗時說明原因與下一步，不要假裝成功。
```

## 遇到問題

- 把錯誤訊息完整複製（或截圖）貼給 Claude，請它「依錯誤訊息排除，並說明原因」
- 仍無法解決，請到本倉庫的 Issues 回報，並附上軟體版本與錯誤訊息
