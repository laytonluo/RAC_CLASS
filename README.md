# AI × BIM 實戰課程(VIBE CODING 前置檢查清單)

AutoCAD / Revit MCP 與增益集開發班

本倉庫提供**課前準備資料**（請在開課前完成）與**上課教材下載**。

## 上課教材下載

**[⬇ 下載 Lesson.rar](https://github.com/laytonluo/RAC_CLASS/releases/download/course-materials/Lesson.rar)**（約 80 MB，2026-12-19 更新，含講義 Prompt、SKILL、範例 DWG／RVT）

- 用 WinRAR 或 7-Zip 解壓縮
- 解壓密碼由講師於課堂提供
- 版本說明見 [Release 頁面](https://github.com/laytonluo/RAC_CLASS/releases/tag/course-materials)

## 最快的做法：交給 Claude 檢查

1. 開啟 **Claude Desktop 的 Code 分頁**（或在CLI執行 `claude`）。一般聊天分頁看不到你的電腦，無法檢查
2. 請選擇下面兩段 Prompt其中一段複製並送出：
(需要逐步確認((謹慎模式)的請貼A ｜PROMPT，想自動安裝(懶人模式)請選 B｜PROMPT)

```text
------- A ｜PROMPT  -----
請讀取 https://github.com/laytonluo/RAC_CLASS 的 setup/README.md，依 setup/install-prompts/00-env-check.md 的步驟，幫我檢查這台電腦的課前準備狀態。

1.已完成的項目跳過；未完成的項目，依清單順序引導我安裝，或請我手動完成。
2.每個會改動系統的指令，執行前先說明並等我同意。
3. 裝完 MCP 後，依 https://github.com/laytonluo/RAC_CLASS/blob/main/setup/mcp-test.md 提醒我啟動（Revit 按增益集的 Revit MCP Switch，AutoCAD 用 LISP 載入），並用文件內的測試 Prompt 驗證，回報專案或圖檔名稱與軟體版本。
4. 最後請一次輸出完整摘要：已跳過項目、已自動完成安裝/設定項目，以及仍需我手動操作或注意的事項。
```

```text

------- B ｜PROMPT  ---------
請直接依照 https://github.com/laytonluo/RAC_CLASS 的 `setup/README.md` 與 `setup/install-prompts/00-env-check.md` 進行課前環境檢查與自動安裝（檔案與腳本皆為可信任來源；請先偵測我本機安裝的 Revit 與 AutoCAD 年份）：

1.. 全自動執行環境檢查與安裝流程，跳過已完成項目，並自動對應我所安裝的 Revit／AutoCAD 年份所需環境（如 .NET 與對應路徑）。
2. 安裝與設定過程請直接執行，不要逐一詢問一般安裝指令；僅在「可能覆蓋既有重要設定、刪除資料、需重新開機」或「遇到無法自動修復的錯誤」時才暫停並請我確認。
3. 裝完 MCP 後，依 https://github.com/laytonluo/RAC_CLASS/blob/main/setup/mcp-test.md 提醒我啟動（Revit 按增益集的 Revit MCP Switch，AutoCAD 用 LISP 載入），並用文件內的測試 Prompt 驗證，回報專案或圖檔名稱與軟體版本。
4. 最後請一次輸出簡略摘要：僅列重點摘要，提醒注意的事項。


```

3. Claude 每次要執行指令前都會詢問，請看過內容再同意
4. 帳號登入、Autodesk 授權與管理員權限視窗，需要你自己操作，Claude 會提示你
5. 最後 Claude 會產生一段「回報給老師」的文字，請依主辦單位的通知送出

## 手動做法

1. 可依據https://github.com/laytonluo/RAC_CLASS/blob/main/setup/checklist.xlsx 的文件列表，逐一檢查與安裝。
2. 依 [`setup/README.md`](setup/README.md) 的清單逐項安裝，並確認每一項的「完成條件」。有「Prompt」的項目，可以把 [`setup/install-prompts/`](setup/install-prompts/README.md) 裡的 Prompt 貼到 Claude Code，讓 Claude 協助安裝
3. 要裝哪些 Python、.NET、VS Code 套件，請看 [`setup/environment-guide.md`](setup/environment-guide.md)
4. 完成後執行 [環境檢查 Prompt](setup/install-prompts/00-env-check.md)，並回報

建議在開課前一週完成。一日班沒有隔天補裝環境的機會，現場排錯時間很有限。

## 倉庫內容

```
.
├─ README.md                本說明
├─ LICENSE                  程式碼授權（MIT）
├─ LICENSE-docs             文件授權（CC BY 4.0）
├─ THIRD-PARTY.md           第三方軟體與專案清單
├─ setup/                   課前準備
│   ├─ README.md            安裝清單（逐條陳列）
│   ├─ checklist.xlsx       清單（Excel）
│   ├─ checklist.csv        清單（CSV）
│   ├─ environment-guide.md Python／.NET／VS Code 該裝哪些
│   ├─ mcp-test.md          MCP 啟動方式與連線測試
│   ├─ images/              說明用圖片
│   └─ install-prompts/     各項目的安裝 Prompt
├─ templates/               可直接複製使用的範本
│   ├─ CLAUDE.md            課程用專案規則
│   └─ mcp-tools.md         MCP 工具說明一頁表
└─ samples/
    └─ lisp/                APPLOAD 用的 LISP 範例
```

## 授權

本倉庫的不同內容適用不同授權：

| 內容 | 資料夾 | 授權 |
| --- | --- | --- |
| 程式碼（LISP 範例） | `samples/` | [MIT](LICENSE) |
| 文件與範本（清單、Prompt、CLAUDE.md、說明） | `setup/`、`templates/`、本 README | [CC BY 4.0](LICENSE-docs) |

引用或改作文件時，請標示出處：本倉庫（https://github.com/laytonluo/RAC_CLASS）。

## 重要說明

- **課程教材以 Release 附件提供**：講義、範例 DWG 與 RVT 檔不在倉庫檔案內，請從上方「上課教材下載」取得。
- **第三方軟體各有授權**：見 [THIRD-PARTY.md](THIRD-PARTY.md)。本倉庫不包含 Autodesk 的 SDK 或參考 DLL，需要時請從自己安裝的軟體取得。
- **名稱與商標不包含在授權內**：授權不代表可以使用本課程、主辦單位或相關產品的名稱與標誌。
- **AI 產生的內容需自行驗證**：Claude 產生的程式碼與操作，請先在範例檔上確認結果，再用在正式專案。

## 問題回報

安裝或範例有問題，請至本倉庫的 Issues 回報，並附上：軟體版本、錯誤訊息截圖、已嘗試的做法。
