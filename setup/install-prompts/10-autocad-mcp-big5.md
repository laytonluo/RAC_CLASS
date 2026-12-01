# 10 AutoCAD MCP支援BIG5：安裝 Prompt

- 對應清單項目：10 AutoCAD MCP支援BIG5
- 官方／來源：https://github.com/laytonluo/AUTOCAD_MCP
- 完成條件：圈選中文TEXT ID 請AI解析中文成功

## 使用方式

1. 開啟 Claude Code（桌面版的 Code 分頁，或終端機輸入 `claude`）
2. 複製下面整段 Prompt，貼上並送出
3. Claude 每次要執行指令前都會詢問，請看過內容再同意
4. 完成後，對照上面的「完成條件」自行確認

## Prompt

```text
請幫我安裝並設定支援 BIG5 中文的 AutoCAD MCP。
來源：https://github.com/laytonluo/AUTOCAD_MCP
前置：我已安裝 AutoCAD，並完成清單 03（Git）、05（Node.js）、06（Python）。
1. 先問我：AutoCAD 的年份、我現在用的是 Claude Code 還是 Claude Desktop，以及我是否已安裝清單 09 的 AutoCAD MCP。
2. 若已安裝清單 09 的版本，兩個 MCP 請使用不同的名稱註冊，並提醒我不要同時啟用，以免互相干擾。
3. 在 C:\BIMCourse\mcp 底下 git clone 上面的倉庫（資料夾不存在先問我）。
4. 先完整閱讀該倉庫的 README，依「安裝／設定」章節操作，不要自行猜測。
5. 若 README 要求在 AutoCAD 載入檔案，請一步一步引導我操作，並告訴我檔案的完整路徑。
6. 註冊 MCP（這一步最容易出錯，請照下列做法）：
   a. 先找出該專案 README 提供的設定範例（command 與 args），把其中的路徑換成我電腦上的實際完整路徑。入口檔必須是實際存在的檔案（例如建置後的 build\index.js），請先確認它存在。
   b. 如果我用 Claude Desktop：設定檔是 %APPDATA%\Claude\claude_desktop_config.json。先備份成同資料夾的 claude_desktop_config.backup.json。檔案已有內容時，只在 mcpServers 底下新增項目，保留既有設定；檔案不存在就建立。JSON 內的路徑，反斜線要寫成兩個，或改用斜線。寫完後用 JSON 解析驗證格式正確，再把最後內容給我看。
   c. 如果我用 Claude Code：使用 claude mcp add <名稱> --scope user -- <command> <args>，完成後執行 claude mcp list 確認。
   d. 請我完全結束 Claude（桌面版要連系統匣一起結束）後重新開啟，設定才會生效。
   e. 不確定我用哪一種，或設定檔格式和預期不同時，先問我，不要硬改。
7. 告訴我是否需要重開 Claude 或 AutoCAD，接著引導我測試：在 AutoCAD 圈選一個中文 TEXT，請你取得它的 ID 並解析內容。
完成條件：圈選中文 TEXT，AI 能取得 ID 並成功解析中文內容。

共通規則：
- 我的作業系統是 Windows，課程資料夾是 C:\BIMCourse（不存在的話，先問我，我同意後再建立）。
- 每個會改動系統的指令，執行前先用一句話說明要做什麼。
- 只從官方來源下載（上面指定的網址或 winget），不要使用其他網站。
- 完成後用「完成條件」驗證，並回報：安裝前狀態、做了什麼、驗證結果。失敗時說明原因與下一步，不要假裝成功。
```

## 遇到問題

- 把錯誤訊息完整複製（或截圖）貼給 Claude，請它「依錯誤訊息排除，並說明原因」
- 仍無法解決，請到本倉庫的 Issues 回報，並附上軟體版本與錯誤訊息
