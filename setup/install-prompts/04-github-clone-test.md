# 04 GitHub 帳號：安裝 Prompt

- 對應清單項目：04 GitHub 帳號
- 官方／來源：https://github.com
- 完成條件：能登入，並成功 clone 一個測試專案

## 使用方式

1. 開啟 Claude Code（桌面版的 Code 分頁，或終端機輸入 `claude`）
2. 複製下面整段 Prompt，貼上並送出
3. Claude 每次要執行指令前都會詢問，請看過內容再同意
4. 完成後，對照上面的「完成條件」自行確認

## Prompt

```text
請幫我測試 GitHub 與 Git 能否正常使用。
1. 確認 git --version 可用；不可用的話，請先告訴我要先完成清單 03（Git）。
2. 在 C:\BIMCourse 底下執行：git clone https://github.com/laytonluo/RAC_CLASS
3. clone 完成後，列出 RAC_CLASS 資料夾的內容，確認有 README.md。
4. 教我用瀏覽器登入 github.com 確認帳號可用。不要要求我把密碼或權杖貼給你。
完成條件：成功 clone 一個專案，且我能登入 github.com。

共通規則：
- 我的作業系統是 Windows，課程資料夾是 C:\BIMCourse（不存在的話，先問我，我同意後再建立）。
- 每個會改動系統的指令，執行前先用一句話說明要做什麼。
- 只從官方來源下載（上面指定的網址或 winget），不要使用其他網站。
- 完成後用「完成條件」驗證，並回報：安裝前狀態、做了什麼、驗證結果。失敗時說明原因與下一步，不要假裝成功。
```

## 遇到問題

- 把錯誤訊息完整複製（或截圖）貼給 Claude，請它「依錯誤訊息排除，並說明原因」
- 仍無法解決，請到本倉庫的 Issues 回報，並附上軟體版本與錯誤訊息
