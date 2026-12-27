# 00 環境檢查與回報給老師

- 用途：依清單逐項檢查你的電腦，列出完成狀態，最後產生一段可以複製給老師的回報文字
- 建議：安裝完各項目後執行，開課前一週至少回報一次
- 這份 Prompt 只檢查、不安裝，也不會自動寄出任何資料

## 使用方式

1. 開啟 Claude Code（桌面版的 Code 分頁，或終端機輸入 `claude`）
2. 複製下面整段 Prompt，貼上並送出
3. Claude 會問你幾個問題（姓名、帳號狀態等），請依實際情況回答
4. 最後把「回報給老師」那段文字，用老師指定的方式送出

## Prompt

```text
請幫我做「課前環境檢查」，並整理成回報給老師的文字。
來源清單：https://github.com/laytonluo/RAC_CLASS 的 setup/checklist.csv（也可讀 setup/README.md）。
規則：這次只檢查，不安裝、不修改、不刪除任何東西；只執行唯讀指令（例如 git --version、node -v、python --version、dir、where、winget list），每個指令執行前先用一句話說明。

步驟：
1. 讀取上面的清單，逐項取得「項目」與「完成條件」。讀不到的話，請告訴我，並請我把 checklist.csv 的內容貼給你。
2. 逐項檢查我的電腦，能用指令判斷的就自己判斷，例如：
   - Git、Node.js、Python、VS Code：版本號。
   - AutoCAD、Revit：是否已安裝，以及年份（查 C:\Program Files\Autodesk 底下的資料夾名稱）。
   - PyRevit、RevitLookup、RevitParameterInspector：安裝資料夾或 Addins 資料夾是否存在。
   - AutoCAD MCP、Revit MCP：依下列兩層依序偵測——
     （層一）讀取 %APPDATA%\Claude\claude_desktop_config.json，確認 mcpServers 底下是否有 autocad-mcp 與 mcp-server-for-revit（舊版名稱 revit-mcp）的項目；只回報名稱，不顯示其他設定內容。
     （層二）檢查這個 Claude Code Session 目前載入的工具清單，確認是否已出現對應的 MCP 工具（例如 mcp-server-for-revit（舊版 revit-mcp）工具群、autocad-mcp 工具群）。
     兩層都通過（設定檔有寫 + 工具清單有載入）→ 判定為「已安裝且已連線」，進入步驟 3A。
     任一層未通過 → 判定為「未安裝或連線失敗」，進入步驟 3B。
3. 無法用指令判斷的項目（Claude 帳號方案、GitHub 帳號、授權狀態），請逐項問我，一次一題，並提供選項讓我選。
3A. MCP 已安裝且已連線（兩層皆通過）：請我確認 AutoCAD 或 Revit 是否已開啟，並已啟動 MCP：Revit 功能區「增益集」的 Revit MCP Switch 顯示 On；AutoCAD 已載入 mcp_dispatch.lsp（每個圖面都要載入）。再依 https://github.com/laytonluo/RAC_CLASS/blob/main/setup/mcp-test.md 的測試 Prompt 實際呼叫一次，回報目前開啟的專案或圖檔名稱與軟體版本，以驗證端對端連線正常。若呼叫成功，標示為「已完成」；若失敗，改進入 3B。
3B. MCP 未安裝或連線失敗：先問我想要哪種協助——
     (a) 從頭安裝：引導我依照 install-prompts 資料夾內對應的安裝 Prompt（09-autocad-mcp.md、10-autocad-mcp-big5.md、11-revit-mcp-plugin.md、12-revit-mcp-server.md）逐步安裝。
     (b) 障礙排除：請我描述錯誤訊息或現象，逐步協助診斷（例如 JSON 路徑錯誤、addin 未正確放置、Server 未啟動等）。
4. 輸出一張狀態表，欄位：流水號、項目、狀態（已完成／未完成／無法判斷）、依據（版本號或原因，一句話）。選用項目（清單標示選用的）與必要項目分開列。
5. 在表格下方列出「建議下一步」：未完成的必要項目，依清單順序，並指出該貼哪一份安裝 Prompt（install-prompts 資料夾內對應的檔案）。
6. 讀取 setup/environment-guide.md，依我的情況（先問我是否要自己編譯 C# 增益集）告訴我 Python、.NET、VS Code 套件哪些需要、哪些可以不裝。
7. 最後產生一段「回報給老師」的文字，我可以直接複製貼給老師。格式：
   - 第一行：姓名（先問我）與檢查日期。
   - 接著：已完成幾項、未完成幾項、無法判斷幾項。
   - 接著：未完成項目的流水號與名稱，以及遇到的錯誤訊息（有的話）。
   - 文字裡不要放電腦名稱、使用者名稱、完整路徑、帳號、金鑰或權杖。
   你不要自己寄出或上傳這段文字；請我自行用老師指定的方式（信件或群組）送出。
8. 提醒我：處理完未完成的項目後，可以再貼一次這份 Prompt 重新檢查，並重新回報。
```

## 注意

- Claude 無法判斷的項目會問你，請如實回答，不用為了顯示完成而選擇「已完成」
- 回報文字不含電腦名稱與完整路徑；送出前請自己再看一次
