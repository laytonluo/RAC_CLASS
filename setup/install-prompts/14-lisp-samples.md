# 14 LISP 範例：安裝 Prompt

- 對應清單項目：14 LISP 範例
- 官方／來源：https://github.com/laytonluo/RAC_CLASS
- 完成條件：載入無錯誤，指令列顯示載入訊息

## 使用方式

1. 開啟 Claude Code（桌面版的 Code 分頁，或終端機輸入 `claude`）
2. 複製下面整段 Prompt，貼上並送出
3. Claude 每次要執行指令前都會詢問，請看過內容再同意
4. 完成後，對照上面的「完成條件」自行確認

## Prompt

```text
請幫我取得並載入課程的 LISP 範例。
來源：https://github.com/laytonluo/RAC_CLASS（範例在 samples/lisp 資料夾）
1. 確認 C:\BIMCourse\RAC_CLASS 是否已存在。存在就執行 git pull；不存在就 git clone。
2. 列出 samples\lisp 資料夾內的 .lsp 檔案與完整路徑，並用一句話說明各檔的指令用途（可參考該資料夾的 README.md）。
3. 一步一步教我在 AutoCAD 用 APPLOAD 載入這些檔案，並說明如何加入「啟動套件（Startup Suite）」讓它們自動載入。
4. 教我在 AutoCAD 指令列輸入 CADID、LAYERCOLORCSV、SELHAND 測試。
完成條件：載入無錯誤，指令列顯示載入訊息，且能呼叫執行指令。

共通規則：
- 我的作業系統是 Windows，課程資料夾是 C:\BIMCourse（不存在的話，先問我，我同意後再建立）。
- 每個會改動系統的指令，執行前先用一句話說明要做什麼。
- 只從官方來源下載（上面指定的網址或 winget），不要使用其他網站。
- 完成後用「完成條件」驗證，並回報：安裝前狀態、做了什麼、驗證結果。失敗時說明原因與下一步，不要假裝成功。
```

## 遇到問題

- 把錯誤訊息完整複製（或截圖）貼給 Claude，請它「依錯誤訊息排除，並說明原因」
- 仍無法解決，請到本倉庫的 Issues 回報，並附上軟體版本與錯誤訊息
