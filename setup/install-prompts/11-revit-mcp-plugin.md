# 11 Revit MCP 外掛（Revit 端）：安裝 Prompt

- 對應清單項目：11 Revit MCP 外掛（Revit 端）
- 官方／來源：https://github.com/mcp-servers-for-revit/revit-mcp-plugin
- 完成條件：重開 Revit 無錯誤對話框，功能區出現 Revit MCP Switch 按鈕，且顯示 On

## 使用方式

1. 開啟 Claude Code（桌面版的 Code 分頁，或終端機輸入 `claude`）
2. 複製下面整段 Prompt，貼上並送出
3. Claude 每次要執行指令前都會詢問，請看過內容再同意
4. 完成後，對照上面的「完成條件」自行確認

## Prompt

```text
請幫我安裝 Revit MCP 外掛（Revit 端）。
來源：https://github.com/mcp-servers-for-revit/revit-mcp-plugin
前置：我已安裝 Revit。
1. 先問我：Revit 的年份。並請我先關閉 Revit。
2. 閱讀該倉庫的 README 與 Releases 頁面，找出與我的 Revit 年份相符的安裝檔或壓縮檔，把檔案名稱給我確認後再下載。
3. 依 README 安裝：使用安裝程式，或把 .addin 與 DLL 放入 %AppData%\Autodesk\Revit\Addins\<我的 Revit 年份>。放入前先告訴我要放哪些檔案。
4. 對放入的 DLL 與 .addin 執行 Unblock-File 解除封鎖，並列出最後資料夾內的檔案給我看。
5. 請我開啟 Revit。第一次載入時 Revit 可能跳出安全性對話框，請引導我選擇「永遠載入（Always Load）」。
6. 引導我確認功能區「增益集」分頁出現「Revit MCP Plugin」群組與「Revit MCP Switch」按鈕，且沒有錯誤對話框。
7. 提醒我：Revit MCP 是用這個按鈕啟動。滑鼠停在按鈕上，顯示「MCP Server: On、Listening on port 8080」代表已啟動；如果不是 On，點一下按鈕開啟（再點一次會停止）。圖片說明見 https://github.com/laytonluo/RAC_CLASS/blob/main/setup/mcp-test.md。
完成條件：重開 Revit 無錯誤對話框，功能區出現 Revit MCP Switch 按鈕，且顯示 On。

共通規則：
- 我的作業系統是 Windows，課程資料夾是 C:\BIMCourse（不存在的話，先問我，我同意後再建立）。
- 每個會改動系統的指令，執行前先用一句話說明要做什麼。
- 只從官方來源下載（上面指定的網址或 winget），不要使用其他網站。
- 完成後用「完成條件」驗證，並回報：安裝前狀態、做了什麼、驗證結果。失敗時說明原因與下一步，不要假裝成功。
```

## 遇到問題

- 把錯誤訊息完整複製（或截圖）貼給 Claude，請它「依錯誤訊息排除，並說明原因」
- 仍無法解決，請到本倉庫的 Issues 回報，並附上軟體版本與錯誤訊息
