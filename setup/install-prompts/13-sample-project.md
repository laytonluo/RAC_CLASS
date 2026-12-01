# 13 範例專案：安裝 Prompt

- 對應清單項目：13 範例專案
- 官方／來源：https://github.com/laytonluo/revit-mcp-create-plan-views
- 完成條件：資料夾內有 DWG、RVT、LISP、DLL、Skill 子資料夾

## 使用方式

1. 開啟 Claude Code（桌面版的 Code 分頁，或終端機輸入 `claude`）
2. 複製下面整段 Prompt，貼上並送出
3. Claude 每次要執行指令前都會詢問，請看過內容再同意
4. 完成後，對照上面的「完成條件」自行確認

## Prompt

```text
請幫我下載課程範例專案。
來源：https://github.com/laytonluo/revit-mcp-create-plan-views
1. 確認 git --version 可用；不可用的話請先告訴我要先完成清單 03（Git）。
2. 確認目標路徑不含中文與空白。預設放在 C:\BIMCourse（不存在先問我）。
3. 執行 git clone，把專案放到 C:\BIMCourse 底下。
4. 完成後列出專案資料夾的第一層內容與子資料夾，並告訴我是否有 DWG、RVT、LISP、DLL、Skill 等資料夾；沒有的就如實告訴我，不要假設。
完成條件：成功 clone，資料夾位於沒有中文與空白的路徑。

共通規則：
- 我的作業系統是 Windows，課程資料夾是 C:\BIMCourse（不存在的話，先問我，我同意後再建立）。
- 每個會改動系統的指令，執行前先用一句話說明要做什麼。
- 只從官方來源下載（上面指定的網址或 winget），不要使用其他網站。
- 完成後用「完成條件」驗證，並回報：安裝前狀態、做了什麼、驗證結果。失敗時說明原因與下一步，不要假裝成功。
```

## 遇到問題

- 把錯誤訊息完整複製（或截圖）貼給 Claude，請它「依錯誤訊息排除，並說明原因」
- 仍無法解決，請到本倉庫的 Issues 回報，並附上軟體版本與錯誤訊息
