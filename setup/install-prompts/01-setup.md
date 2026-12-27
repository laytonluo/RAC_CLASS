# 01 課前環境安裝

- 用途：檢查並安裝課前環境。由課程講義的「完整版」Prompt 呼叫
- 只想檢查、回報老師，請改用 [00-env-check.md](00-env-check.md) (只檢查、不安裝)
- 適用：Revit 2020～2026；AutoCAD 或其他支援的 CAD

## 步驟

0. 先分開詢問，一次一題，不要和其他軟體清單混在一起 (能自動偵測到的先偵測，再請我確認)：
   1. 使用的 CAD：AutoCAD 完整版／AutoCAD LT／中望 CAD／其他 (浩辰、BricsCAD)
   2. CAD 年份
   3. Revit 年份
1. 用唯讀指令 (例如 `git --version`、`node -v`、`python --version`、`dotnet --list-sdks`、`winget list`) 確認哪些項目已完成，已完成的跳過。
2. 依序安裝缺少的基礎工具：Git (v2.5x 以上)、Node.js (LTS)、Python (3.13 或 3.14，安裝時勾選加入 PATH)、netDxf (讀寫 DXF；DWG 需先轉成 DXF，安裝方式見 [20-netdxf.md](20-netdxf.md))。
3. .NET 依 Revit／AutoCAD 年份安裝：2024 以前安裝 .NET SDK 與 .NET Framework 4.8 Developer Pack；2025～2026 安裝 .NET 8 SDK；兩個軟體年份落在不同區間時兩種都裝。
4. 安裝 Revit MCP (見下方)。
5. 依第 0 步選擇的 CAD 安裝一種 CAD MCP (見下方)：AutoCAD → ①；中望 → ③ 或 ②；浩辰、BricsCAD → ②。
6. 輸出摘要：已跳過、已完成、仍需我手動處理的項目。

## MCP 安裝步驟

下面每一段是一項安裝工作的步驟。第 0 步已經問過的版本不用重問。

### Revit MCP (所有人都裝)

```text
請幫我安裝 Revit MCP。
來源：https://github.com/mcp-servers-for-revit/mcp-servers-for-revit

1. 先問我 Revit 年份，並請我先關閉 Revit。
2. 到 Releases 找出符合年份的 ZIP (例如 ...-Revit2026.zip)，檔名給我確認後再下載。
3. 解壓縮到 %AppData%\Autodesk\Revit\Addins\<年份>\，放入前先列出檔案，放入後解除封鎖。若裡面已有舊版 revit-mcp 外掛，先告訴我，不要直接覆蓋。
4. 註冊到 %APPDATA%\Claude\claude_desktop_config.json：先備份，保留其他項目，加入 mcp-server-for-revit (command 用 cmd，args 用 ["/c","npx","-y","mcp-server-for-revit"])；舊的 revit-mcp 項目先問我要不要移除。寫入後顯示內容給我確認。
5. 請我開啟 Revit (出現安全性詢問選「永遠載入」)，在 Revit MCP Plugin 面板按 Settings，勾選要用的指令後存檔，再按 Revit MCP Switch 開啟服務。
6. 請我完全結束 Claude (含系統匣) 後重開，再回報目前專案名稱與 Revit 版本。
```

### CAD MCP ①：AutoCAD (上課使用)

```text
請幫我安裝 AutoCAD MCP。
來源：https://github.com/puran-water/autocad-mcp

1. 先問我：AutoCAD 完整版或 LT、年份 (LT 需 2024 以上)。
2. clone 到 C:\BIMCourse\mcp\autocad-mcp，並切到課堂使用的版本：git checkout 95476a3
3. 依該版本的 README 安裝相依套件 (沒有 uv 時用 winget install astral-sh.uv)。
4. 註冊到 %APPDATA%\Claude\claude_desktop_config.json：先備份，保留其他項目，依 README 加入 autocad-mcp，寫入後顯示內容給我確認。
5. 中文支援：依 https://github.com/laytonluo/AUTOCAD_MCP_BIG5 套用修正。
6. 請我開啟 AutoCAD 與圖檔，給我完整的 (load ".../lisp-code/mcp_dispatch.lsp") 指令，貼到指令列。
7. 請我完全結束 Claude (含系統匣) 後重開，再回報目前圖檔名稱並列出所有圖層。
```

### CAD MCP ②：multiCAD-mcp (浩辰、BricsCAD，或中望使用者)

```text
請幫我安裝 multiCAD-mcp。
來源：https://github.com/AnCode666/multiCAD-mcp
支援 AutoCAD 2018+、中望 2020+、浩辰 2020+、BricsCAD 21+。

1. 先問我用哪一套 CAD 與年份，版本不支援就停下來。
2. clone 到 C:\BIMCourse\mcp\multiCAD-mcp。沒有 uv 時用 winget install astral-sh.uv。
3. 依 README 執行 uv sync --dev，並安裝 pywin32。
4. 打開 src\config.json，把 output.allow_arbitrary_paths 設為 false (不讓工具存到任意路徑)。
5. 註冊到 %APPDATA%\Claude\claude_desktop_config.json：先備份，保留其他項目，加入 multiCAD (command 用 .venv\Scripts\python.exe 的完整路徑，args 用 src\server.py 的完整路徑)，寫入後顯示內容給我確認。
6. 請我開啟 CAD 與一張測試圖。
7. 請我完全結束 Claude (含系統匣) 後重開，再回報連線狀態與圖層清單。
```

### CAD MCP ③：中望 CAD MCP (中望 CAD 標準版)

```text
請幫我安裝中望 CAD MCP。
來源：https://github.com/qwtao321/zwcad-standard-mcp
只適用中望 CAD 標準版 (不含機械版功能)。

1. 先問我中望 CAD 版本。
2. clone 到 C:\BIMCourse\mcp\zwcad-standard-mcp。
3. 依 README 建立 .venv 並安裝 (pip install -e .)。
4. 註冊到 %APPDATA%\Claude\claude_desktop_config.json：先備份，保留其他項目，加入 zwcad-standard (command 用 .venv\Scripts\python.exe 的完整路徑，args 用 ["-m","zwcad_standard_mcp.server"]，env 設 ZWCAD_MCP_PROG_ID=ZWCAD.Application)，寫入後顯示內容給我確認。
5. 請我開啟中望 CAD 並開一張測試圖。
6. 請我完全結束 Claude (含系統匣) 後重開，執行 diagnose_cad 並回報目前圖檔。
7. 提醒我：寫入工具預設只預覽，確認後才真正執行。
```

## 共通規則

- 只從本文件指定的網址與 winget 下載；找不到或失敗時如實回報，不要猜網址。
- 覆蓋既有設定、刪除資料、重新開機之前一定要先詢問。
- 其他指令是否逐一詢問，依呼叫本文件的 Prompt。
- 修改 `claude_desktop_config.json` 前先備份，並保留其他項目。
