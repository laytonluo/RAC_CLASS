# 課前準備清單

請在開課前依序完成下列項目，並確認每一項的「完成條件」。
有「Prompt」連結的項目，可以把 Prompt 貼到 Claude Code，讓 Claude 協助安裝。

- 試算表版本：[checklist.xlsx](checklist.xlsx)、[checklist.csv](checklist.csv)
- 安裝 Prompt 總覽：[install-prompts/](install-prompts/README.md)
- 要裝哪些 Python、.NET、VS Code 套件：[environment-guide.md](environment-guide.md)
- MCP 啟動方式與連線測試：[mcp-test.md](mcp-test.md)
- 安裝完成後，請執行 [環境檢查 Prompt](install-prompts/00-env-check.md)，它會列出完成狀態，並產生回報給老師的文字

| 流水號 | 項目 | 安裝說明 | 完成條件 | 連結 | 安裝 Prompt |
| --- | --- | --- | --- | --- | --- |
| 01 | Claude 帳號 | 需 Pro 版本以上，至 claude.ai 註冊並訂閱(或guest pass期限內) | 點選帳號顯示 Pro（或 Max） | [claude.ai](https://claude.ai/) | — |
| 02 | Claude Code 程式 | CLI或 DESKTOP都可以，課程以DESKTOP為主，安裝後登入同一個 Claude 帳號 | 終端機或桌面APP輸入 claude 能啟動，且能正常回覆 | — | — |
| 03 | Git | 至官網下載或告訴CLAUDE要安裝GIT 會給CLI指令，安裝時全部用預設選項 | 終端機輸入 git --version 顯示版本號 | [git-scm.com](https://git-scm.com) | [Prompt](install-prompts/03-git.md) |
| 04 | GitHub 帳號 | 至 github.com 註冊 | 能登入，並成功 clone 一個測試專案 | [github.com](https://github.com) | [Prompt](install-prompts/04-github-clone-test.md) |
| 05 | Node.js | 下載 LTS 版安裝 | 終端機輸入 node -v 顯示版本號 | [nodejs.org/zh-tw/download](https://nodejs.org/zh-tw/download) | [Prompt](install-prompts/05-nodejs.md) |
| 06 | Python | 下載 3.13或3.14 版安裝，安裝時勾選加入 PATH | 終端機輸入 python --version 顯示版本號 | [www.python.org/downloads](https://www.python.org/downloads/) | [Prompt](install-prompts/06-python.md) |
| 07 | AutoCAD | 版本從2022-2026(2022-2024支援.NET Framework 4.8，2025-2026支援.NET8，2027支援.NET10) | 具有Autodesk 授權 | — | — |
| 08 | Revit | 版本從2022-2026(2022-2024支援.NET Framework 4.8，2025-2026支援.NET8，2027支援.NET10) | 具有Autodesk 授權 | — | — |
| 09 | AutoCAD MCP | 用 git clone 下載，再把倉庫附的安裝 Prompt 貼給 Claude Code 協助設定。 | 在 Claude 輸入「列出目前圖面的所有圖層」能得到回覆；並依 mcp-test.md 的 AutoCAD 測試 Prompt，回報目前開啟的圖檔名稱與 AutoCAD 版本 | [github.com/puran-water/autocad-mcp](https://github.com/puran-water/autocad-mcp) | [Prompt](install-prompts/09-autocad-mcp.md) |
| 10 | AutoCAD MCP支援BIG5 | 用 git clone 下載修正腳本，套用在清單 09 安裝的 autocad-mcp 上（不是另外註冊的 MCP），再依安裝 Prompt 驗證。 | 圈選中文TEXT ID 請AI解析中文成功 | [github.com/laytonluo/AUTOCAD_MCP_BIG5](https://github.com/laytonluo/AUTOCAD_MCP_BIG5) | [Prompt](install-prompts/10-autocad-mcp-big5.md) |
| 11 | Revit MCP 外掛（Revit 端） | 到 Releases 下載與 Revit 年份相符的 ZIP (2020～2026)，解壓縮到 %AppData%\Autodesk\Revit\Addins\版本年份 | 重開 Revit 無錯誤對話框；Revit MCP Plugin 面板出現 Revit MCP Switch 與 Settings 按鈕，按 Switch 開啟服務 | [github.com/mcp-servers-for-revit/mcp-servers-for-revit](https://github.com/mcp-servers-for-revit/mcp-servers-for-revit) | [Prompt](install-prompts/11-revit-mcp-plugin.md) |
| 12 | Revit MCP Server（Claude 端） | npm 套件 mcp-server-for-revit，註冊到 Claude 設定檔即可，不需 clone | 依 mcp-test.md 的 Revit 測試 Prompt，Claude 能回報目前開啟的專案名稱與 Revit 版本 | — | [Prompt](install-prompts/12-revit-mcp-server.md) |
| 16 | RevitParameterInspector | git clone 到路徑中，透過CLAUDE協助安裝到使用的REVIT版本中 | Revit 增益集分頁出現RevitParameterInspector | [github.com/laytonluo/RevitParameterInspector](https://github.com/laytonluo/RevitParameterInspector) | [Prompt](install-prompts/16-revit-parameter-inspector.md) |
| 17 | PyRevit | 至 pyRevit 官方 GitHub 的 Releases 頁下載安裝檔安裝 | 重開 Revit，功能區出現 pyRevit 分頁 | [github.com/pyrevitlabs/pyRevit](https://github.com/pyrevitlabs/pyRevit) | [Prompt](install-prompts/17-pyrevit.md) |
| 18 | RevitLookup | 至其 GitHub 的 Releases 頁下載安裝 | Revit 增益集分頁出現 RevitLookup | [github.com/lookup-foundation/RevitLookup](https://github.com/lookup-foundation/RevitLookup) | [Prompt](install-prompts/18-revitlookup.md) |
| 19 | Visual Studio Code | 至官網下載安裝 | 可啟動Visual Studio Code | [code.visualstudio.com/download](https://code.visualstudio.com/download) | [Prompt](install-prompts/19-vscode.md) |
| 20 | netDxf | 用 git clone 下載，透過 CLAUDE 協助建置；或在自己的 C# 專案用 NuGet 加入（dotnet add package netDxf）。注意：netDxf 讀寫的是 DXF 檔，DWG 需先另存成 DXF | dotnet build 成功完成，沒有錯誤 | [github.com/haplokuon/netdxf](https://github.com/haplokuon/netdxf) | [Prompt](install-prompts/20-netdxf.md) |
| 21 | AutoCAD SDK（ObjectARX，選用，僅 C++） | 選用：只有要寫 C++（ObjectARX）時才需要，用 Claude 開發 C# 增益集不需要。至 Autodesk 官方頁面閱讀並接受授權後，下載自解壓縮檔，解壓縮到沒有中文與空白的路徑（建議 C:\BIMCourse\sdk\ObjectARX_年份） | 解壓縮後的資料夾內有 inc 與 docs 子資料夾 | [aps.autodesk.com/developer/overview/objectarx-autocad-sdk](https://aps.autodesk.com/developer/overview/objectarx-autocad-sdk) | [Prompt](install-prompts/21-autocad-sdk.md) |
| 22 | Revit SDK（建議，Revit API 開發者） | 建議（要做 Revit API 開發者）：內含 API 說明文件與官方範例，可讓 Claude 查閱。安裝 Revit 時可在「工具與公用程式」選裝，或到 Autodesk 官方頁面下載與 Revit 年份相符的 SDK | SDK 資料夾內有 Samples 資料夾與 API 說明文件 | [aps.autodesk.com/developer/overview/revit](https://aps.autodesk.com/developer/overview/revit) | [Prompt](install-prompts/22-revit-sdk.md) |
| 23 | C# 建置環境（.NET SDK，AI 代為編譯用） | 學員不自己編譯，但 Claude 要在你的電腦上編譯增益集，所以需要 .NET SDK。依 AutoCAD／Revit 年份：2022-2024 用 net48、2025-2026 用 .NET 8、2027 用 .NET 10，只裝需要的版本 | dotnet --list-sdks 顯示符合軟體年份的 SDK，且測試專案 dotnet build 成功 | [dotnet.microsoft.com/download](https://dotnet.microsoft.com/download) | [Prompt](install-prompts/23-dotnet-build.md) |
| 24 | 環境檢查與回報給老師 | 全部安裝完成後，在 Claude Desktop 的 Code 分頁貼上環境檢查 Prompt。Claude 會逐項檢查並列出狀態，最後產生回報文字 | 取得狀態表與「回報給老師」文字，並以 Email 寄給講師 | [github.com/laytonluo/RAC_CLASS/tree/main/setup](https://github.com/laytonluo/RAC_CLASS/tree/main/setup) | [Prompt](install-prompts/00-env-check.md) |

## 建議順序

1. 帳號與基礎工具：01 到 06、19
2. 設計軟體：07、08
3. MCP 連線：09 到 12（AutoCAD MCP 與 Revit MCP）。完成後依 [mcp-test.md](mcp-test.md) 啟動並測試（Revit 用增益集按鈕、AutoCAD 用 LISP）
4. 工具：16 到 18、20（13 到 15 的範例專案、LISP 範例、Skill 範例暫不列入，改於課堂提供）
5. 用 Claude 開發 C# 增益集：23（C# 建置環境，必要）、22（Revit SDK，建議）
6. 選用：21（ObjectARX，只有寫 C++ 才需要）
7. 全部完成後：24（環境檢查與回報）

## 完成後

請執行 [環境檢查 Prompt](install-prompts/00-env-check.md)，把產生的「回報給老師」文字，依主辦單位的通知送出（也可附上「完成條件」的截圖）。
一日班沒有隔天補裝環境的機會，建議開課前一週完成。
