# 12 Revit MCP Server（Claude 端）：安裝 Prompt

- 對應清單項目：12 Revit MCP Server（Claude 端）
- 官方／來源：—
- 完成條件：在 Claude 輸入「讀取 Revit 目前視圖名稱」能得到回覆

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
2. 閱讀清單 11 的外掛倉庫 README（https://github.com/mcp-servers-for-revit/revit-mcp-plugin），找出它搭配的 MCP Server 專案。找不到的話請告訴我，不要自己猜測網址。
3. 把該 Server 專案 git clone 到 C:\BIMCourse\mcp（資料夾不存在先問我）。
4. 依該專案 README 安裝相依套件並建置（例如 npm install 與 npm run build，以 README 為準）。
5. 用目前環境支援的方式註冊 MCP：Claude Code 使用 claude mcp add；Claude Desktop 對話則修改 claude_desktop_config.json，修改前先備份原檔並保留既有設定。不確定請先問我。
6. 告訴我是否需要重開 Claude。接著請我開啟 Revit（外掛已啟動），再用「讀取 Revit 目前視圖名稱」測試。
完成條件：在 Claude 輸入「讀取 Revit 目前視圖名稱」能得到回覆。

共通規則：
- 我的作業系統是 Windows，課程資料夾是 C:\BIMCourse（不存在的話，先問我，我同意後再建立）。
- 每個會改動系統的指令，執行前先用一句話說明要做什麼。
- 只從官方來源下載（上面指定的網址或 winget），不要使用其他網站。
- 完成後用「完成條件」驗證，並回報：安裝前狀態、做了什麼、驗證結果。失敗時說明原因與下一步，不要假裝成功。
```

## 遇到問題

- 把錯誤訊息完整複製（或截圖）貼給 Claude，請它「依錯誤訊息排除，並說明原因」
- 仍無法解決，請到本倉庫的 Issues 回報，並附上軟體版本與錯誤訊息
