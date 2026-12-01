# 09 AutoCAD MCP：安裝 Prompt

- 對應清單項目：09 AutoCAD MCP
- 官方／來源：https://github.com/puran-water/autocad-mcp
- 完成條件：在 Claude 輸入「列出目前圖面的所有圖層」能得到回覆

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
5. 用目前環境支援的方式註冊 MCP：Claude Code 使用 claude mcp add；Claude Desktop 對話則修改 claude_desktop_config.json，修改前先備份原檔並保留既有設定。不確定請先問我。
6. 告訴我是否需要重開 Claude 或 AutoCAD。接著請我開啟 AutoCAD 並開一張圖，再用「列出目前圖面的所有圖層」測試。
完成條件：在 Claude 輸入「列出目前圖面的所有圖層」能得到回覆。

共通規則：
- 我的作業系統是 Windows，課程資料夾是 C:\BIMCourse（不存在的話，先問我，我同意後再建立）。
- 每個會改動系統的指令，執行前先用一句話說明要做什麼。
- 只從官方來源下載（上面指定的網址或 winget），不要使用其他網站。
- 完成後用「完成條件」驗證，並回報：安裝前狀態、做了什麼、驗證結果。失敗時說明原因與下一步，不要假裝成功。
```

## 遇到問題

- 把錯誤訊息完整複製（或截圖）貼給 Claude，請它「依錯誤訊息排除，並說明原因」
- 仍無法解決，請到本倉庫的 Issues 回報，並附上軟體版本與錯誤訊息
