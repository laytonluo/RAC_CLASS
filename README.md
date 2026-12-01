# AI × BIM 實戰課程：課前準備

AutoCAD / Revit MCP 與增益集開發，一日班（09:30–12:30、13:30–16:30）。
本倉庫提供**課前準備資料**，請在開課前完成。課前影片與回報表的連結，將由主辦單位另行公告。

## 開始之前，三個步驟

1. 觀看課前影片
2. 依 [`setup/README.md`](setup/README.md) 的清單逐項安裝，並確認每一項的「完成條件」。有「Prompt」的項目，可以把 [`setup/install-prompts/`](setup/install-prompts/README.md) 裡的 Prompt 貼到 Claude Code，讓 Claude 協助安裝
3. 填寫環境回報表，附上完成條件的截圖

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

- **本倉庫不含課程講義與範例圖檔**：課程講義、範例 DWG 與 RVT 檔，報名後另行提供。
- **第三方軟體各有授權**：見 [THIRD-PARTY.md](THIRD-PARTY.md)。本倉庫不包含 Autodesk 的 SDK 或參考 DLL，需要時請從自己安裝的軟體取得。
- **名稱與商標不包含在授權內**：授權不代表可以使用本課程、主辦單位或相關產品的名稱與標誌。
- **AI 產生的內容需自行驗證**：Claude 產生的程式碼與操作，請先在範例檔上確認結果，再用在正式專案。

## 問題回報

安裝或範例有問題，請至本倉庫的 Issues 回報，並附上：軟體版本、錯誤訊息截圖、已嘗試的做法。
