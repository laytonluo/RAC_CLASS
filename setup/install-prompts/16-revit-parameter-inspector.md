# 16 RevitParameterInspector：安裝 Prompt

- 對應清單項目：16 RevitParameterInspector
- 官方／來源：https://github.com/laytonluo/RevitParameterInspector
- 完成條件：Revit 增益集分頁出現RevitParameterInspector

## 使用方式

1. 開啟 Claude Code（桌面版的 Code 分頁，或終端機輸入 `claude`）
2. 複製下面整段 Prompt，貼上並送出
3. Claude 每次要執行指令前都會詢問，請看過內容再同意
4. 完成後，對照上面的「完成條件」自行確認

## Prompt

```text
請幫我安裝 RevitParameterInspector 到我使用的 Revit 版本。
來源：https://github.com/laytonluo/RevitParameterInspector
前置：我已安裝 Revit，並完成清單 03（Git）。
1. 先問我：Revit 的年份。並請我先關閉 Revit。
2. 在 C:\BIMCourse 底下 git clone 上面的倉庫（資料夾不存在先問我）。
3. 先完整閱讀該倉庫的 README，依其安裝方式操作。只有 README 要求建置時才進行建置，需要的工具請先告訴我。
4. 把 .addin 與 DLL 安裝到 %AppData%\Autodesk\Revit\Addins\<我的 Revit 年份>，放入前先告訴我要放哪些檔案，並對 DLL 執行 Unblock-File。
5. 請我開啟 Revit。第一次載入時若跳出安全性對話框，請引導我選擇「永遠載入（Always Load）」。
完成條件：Revit 增益集分頁出現 RevitParameterInspector。

共通規則：
- 我的作業系統是 Windows，課程資料夾是 C:\BIMCourse（不存在的話，先問我，我同意後再建立）。
- 每個會改動系統的指令，執行前先用一句話說明要做什麼。
- 只從官方來源下載（上面指定的網址或 winget），不要使用其他網站。
- 完成後用「完成條件」驗證，並回報：安裝前狀態、做了什麼、驗證結果。失敗時說明原因與下一步，不要假裝成功。
```

## 遇到問題

- 把錯誤訊息完整複製（或截圖）貼給 Claude，請它「依錯誤訊息排除，並說明原因」
- 仍無法解決，請到本倉庫的 Issues 回報，並附上軟體版本與錯誤訊息
