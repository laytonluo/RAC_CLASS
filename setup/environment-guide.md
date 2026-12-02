# 環境判斷：Python、.NET 與 VS Code 該裝哪些

這份文件有兩個用途：學員自己對照，或貼給 Claude 讓它「依我的情況判斷要裝什麼」。
判斷依據是你打算做什麼，不是每個人都要裝全部。

## 先看結論

| 你的情況 | 需要 | 不需要 |
| --- | --- | --- |
| A. 只參加課程：用 MCP、載入講師給的 LISP 與 DLL、用 PyRevit 做 Revit 按鈕 | Python 3.1x 一套（AutoCAD MCP 使用）、Node.js LTS（Revit MCP 使用）、VS Code（選用，編輯腳本） | .NET SDK、Visual Studio、ObjectARX SDK |
| B. 用 Claude 開發 AutoCAD 增益集按鈕（Claude 代為編譯 C#） | 在 A 之外，加上 .NET SDK（清單第 23 項，見下表）。你不用自己寫或編譯，但 Claude 要在你的電腦上編譯 | ObjectARX（C++）SDK，除非要寫 C++ |
| C. 用 Claude 開發 Revit 的 C# 增益集 | 同 B，另需 Revit 的 RevitAPI.dll（來自已安裝的 Revit） | Revit SDK 非必要，但建議安裝，附有範例與說明，可讓 Claude 查閱 |

**Python 是 AutoCAD MCP 需要的，不是 PyRevit 需要的。** 請 AI 產生的 PyRevit 腳本，由 PyRevit 自帶的引擎執行；但課程要用 Prompt 操作 AutoCAD（AutoCAD MCP，Python 專案），所以清單第 06 項的 Python 仍要安裝。

重點：Revit 如果只用 PyRevit，不需要考慮 .NET。PyRevit 自帶 Python 執行引擎，Revit 內執行腳本不使用你另外安裝的 Python（[來源](https://kctang.com.hk/web/node/301)）。另外裝的 Python 是給 AutoCAD MCP 等其他用途，以及 PyRevit 需要額外 pip 套件時使用。

## PyRevit 的 Python 要怎麼理解

- PyRevit 預設用 IronPython 引擎執行腳本。想用 numpy、pandas 這類 C 套件時，腳本第一行寫 `#! python3` 改用 CPython 引擎（[來源](https://pyrevitlabs.notion.site/Create-Your-First-CPython-Command-b8a7718c554645d1a18454c0b363e3c9)）。
- CPython 引擎會依 `PYTHONPATH` 環境變數找模組，所以用 pip 裝的套件可以被找到；Revit 是 64 位元程式，要用 64 位元的 Python（同上）。
- PyRevit 內建的 CPython 版本會隨 PyRevit 版本變動，並不一定等於你系統安裝的版本。要確認時，在終端機執行 `pyrevit env` 查看。
- 因此：只用 PyRevit 時，系統 Python 版本不用和 PyRevit 完全一致，但裝了套件卻找不到時，先檢查引擎與 `PYTHONPATH`。

## 開發 C# 增益集時（情況 B、C；由 Claude 代為編譯）

目標框架依 AutoCAD／Revit 的年份決定：

| AutoCAD／Revit 年份 | 專案目標框架 | 需要安裝 |
| --- | --- | --- |
| 2022 到 2024 | .NET Framework 4.8（`net48`） | .NET Framework 4.8 Developer Pack（目標套件） |
| 2025 到 2026 | .NET 8（`net8.0-windows`） | .NET 8 SDK 或更新版的 SDK |
| 2027 | .NET 10（`net10.0-windows`） | .NET 10 SDK |

- 同時要支援多個年份，就要在專案裡列出多個目標框架，並安裝對應的目標套件與 SDK。
- 新版 SDK 可以編譯舊目標（例如 .NET 10 SDK 可編譯 net8.0）；`net48` 則需要另外有 Developer Pack。
- 專案引用的 DLL 來自已安裝的軟體資料夾：AutoCAD 是 `accoremgd.dll`、`acdbmgd.dll`、`acmgd.dll`；Revit 是 `RevitAPI.dll`、`RevitAPIUI.dll`。引用時把「複製到輸出目錄」設為否。
- 編輯器：net48 專案建議用 Visual Studio（Community 版即可），設定最不容易出錯。VS Code 搭配 C# 擴充套件可以編輯與建置新版 .NET 專案，但 net48 需要額外確認 Developer Pack 與建置工具已安裝。
- 前面三種情況以外的 SDK（ObjectARX、Revit SDK）都是選用，見清單 21、22。

## VS Code 需要什麼套件

| 用途 | 擴充套件 |
| --- | --- |
| 編輯 PyRevit 腳本、MCP 的 Python 程式 | Python（Microsoft） |
| 編輯 Skill、CLAUDE.md、README | 不需要額外套件 |
| 編輯 C# 專案（情況 B、C） | C# 或 C# Dev Kit（Microsoft），並安裝對應的 .NET SDK |

只上課的學員（情況 A）VS Code 本身是選用，擴充套件只需要 Python。

## 讓 Claude 自動辨識（可貼給 Claude）

```text
請依據 https://github.com/laytonluo/RAC_CLASS 的 setup/environment-guide.md，幫我判斷這台電腦需要安裝哪些 Python、.NET 與 VS Code 套件。
規則：只檢查，不安裝；只執行唯讀指令，每個指令執行前先用一句話說明。
1. 先問我：課後是否要自己編譯 AutoCAD 或 Revit 的 C# 增益集？選項：只上課不編譯／要開發 AutoCAD／要開發 Revit／兩者都要。
2. 檢查已安裝的 AutoCAD 與 Revit 年份（查 C:\Program Files\Autodesk 底下的資料夾名稱）。
3. 檢查現況：python --version、node -v、dotnet --list-sdks、dotnet --list-runtimes、code --list-extensions；.NET Framework 4.8 Developer Pack 是否存在（查 C:\Program Files (x86)\Reference Assemblies\Microsoft\Framework\.NETFramework\v4.8）；若有安裝 PyRevit，執行 pyrevit env。
4. 依文件的對照表，列出：我需要的目標框架、缺少的項目、可以不裝的項目。
5. 缺少的項目，指出該用清單的哪一份安裝 Prompt（install-prompts 資料夾），不要自己安裝。
6. 年份、框架對不上文件表格時，請如實告訴我，不要猜。
```
