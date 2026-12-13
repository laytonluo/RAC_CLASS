# 10 AutoCAD MCP支援BIG5：安裝 Prompt

- 對應清單項目：10 AutoCAD MCP支援BIG5
- 官方／來源：https://github.com/laytonluo/AUTOCAD_MCP_BIG5
- 完成條件：圈選中文TEXT ID 請AI解析中文成功

## 使用方式

1. 開啟 Claude Code（桌面版的 Code 分頁，或終端機輸入 `claude`）
2. 複製下面整段 Prompt，貼上並送出
3. Claude 每次要執行指令前都會詢問，請看過內容再同意
4. 完成後，對照上面的「完成條件」自行確認

## Prompt

```text
請幫我安裝「AutoCAD MCP 的 BIG5 中文修正」。
說明：這不是另一個 MCP，而是一支修正腳本，要套用在清單 09 已安裝的 autocad-mcp 上，用來修正繁體中文（BIG5）亂碼。所以不要另外註冊第二個 MCP。
來源：https://github.com/laytonluo/AUTOCAD_MCP_BIG5（目前只有 fix_autocad_mcp_big5.ps1，沒有 README）
前置：我已完成清單 09（AutoCAD MCP）。
1. 先找出我電腦上 autocad-mcp 的資料夾位置（預設在 C:\BIMCourse\mcp 底下）。找不到的話，請我先完成清單 09，不要在這裡重新安裝。
2. 在 C:\BIMCourse\mcp 底下 git clone 上面的來源倉庫（資料夾不存在先問我）。
3. 先完整閱讀 fix_autocad_mcp_big5.ps1，用白話告訴我它會修改哪些檔案（src\autocad_mcp\backends\file_ipc.py、src\autocad_mcp\client.py）與清除哪些快取資料夾，等我同意後才執行。
4. 修改前先備份：把上面兩個檔案各複製一份成 .bak。
5. 執行腳本，並明確指定 -RepoPath 為 autocad-mcp 的實際資料夾（不要使用腳本內的預設路徑）。
6. 驗證修正真的套用（腳本即使沒有套用到，也可能印出成功訊息，所以請自己檢查）：
   a. client.py 內的 json.dumps 有 ensure_ascii=False。
   b. file_ipc.py 內有 _redecode_cjk，而且有地方「呼叫」它（不是只有定義）。
   若 b 沒有被呼叫，代表腳本與目前的 autocad-mcp 版本不相容：請如實告訴我，不要宣稱完成，並提醒我把結果回報老師。需要時可從 .bak 還原。
7. 請我完全結束 Claude（桌面版要連系統匣一起結束）後重新開啟。MCP 已在清單 09 註冊過，不需要再註冊。
8. AutoCAD 的 MCP 是用 LISP 啟動：請我開啟 AutoCAD 並開一張含中文文字的圖，引導我載入 autocad-mcp 的 lisp-code\mcp_dispatch.lsp（命令列輸入 (load "完整路徑/lisp-code/mcp_dispatch.lsp")，路徑用斜線，請你寫好完整指令給我複製；也可用 APPLOAD）。
9. 測試：在 AutoCAD 圈選一個中文 TEXT，請你取得它的 ID 並解析內容。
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
