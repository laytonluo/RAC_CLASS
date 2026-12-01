# 06 Python：安裝 Prompt

- 對應清單項目：06 Python
- 官方／來源：https://www.python.org/downloads/
- 完成條件：終端機輸入 python --version 顯示版本號

## 使用方式

1. 開啟 Claude Code（桌面版的 Code 分頁，或終端機輸入 `claude`）
2. 複製下面整段 Prompt，貼上並送出
3. Claude 每次要執行指令前都會詢問，請看過內容再同意
4. 完成後，對照上面的「完成條件」自行確認

## Prompt

```text
請幫我安裝 Python 3.13 或 3.14。
1. 先執行 python --version 檢查（也試 py --version）。已是 3.13 或 3.14 就回報版本，不用重裝。
2. 未安裝時優先使用 winget（例如 winget install --id Python.Python.3.13 -e）。winget 不能用的話，引導我到 https://www.python.org/downloads/ 下載，安裝時務必勾選「Add python.exe to PATH」。
3. 重新開啟終端機後，再執行 python --version 確認。
4. 若輸入 python 卻開啟 Microsoft Store，請告訴我，並教我到「設定 > 應用程式 > 進階應用程式設定 > 應用程式執行別名」關閉 python 的別名。
完成條件：python --version 顯示 3.13 或 3.14。

共通規則：
- 我的作業系統是 Windows，課程資料夾是 C:\BIMCourse（不存在的話，先問我，我同意後再建立）。
- 每個會改動系統的指令，執行前先用一句話說明要做什麼。
- 只從官方來源下載（上面指定的網址或 winget），不要使用其他網站。
- 完成後用「完成條件」驗證，並回報：安裝前狀態、做了什麼、驗證結果。失敗時說明原因與下一步，不要假裝成功。
```

## 遇到問題

- 把錯誤訊息完整複製（或截圖）貼給 Claude，請它「依錯誤訊息排除，並說明原因」
- 仍無法解決，請到本倉庫的 Issues 回報，並附上軟體版本與錯誤訊息
