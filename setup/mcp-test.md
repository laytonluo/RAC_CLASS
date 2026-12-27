# MCP 啟動與連線測試

安裝完清單 09 到 12 之後，請依這份文件**啟動** MCP，再用測試 Prompt **確認連線**。
兩個軟體的啟動方式不同：Revit 用增益集裡的按鈕，AutoCAD 用 LISP。

## 一、先啟動 MCP

### Revit：按下功能區的 Revit MCP Switch

1. 開啟 Revit，並開啟一個專案
2. 到功能區「增益集」分頁，找到「Revit MCP Plugin」群組的「Revit MCP Switch」按鈕
3. 滑鼠停在按鈕上：顯示「MCP Server: On、Listening on port 8080」，代表已啟動
4. 如果不是 On，點一下按鈕開啟（再點一次會停止）

![Revit MCP Switch 按鈕，顯示 MCP Server: On，Listening on port 8080](images/revit-mcp-switch.png)

### AutoCAD：載入 LISP 啟動

1. 開啟 AutoCAD，並開啟要操作的圖面
2. 在命令列輸入下面這行，載入 autocad-mcp 的 `mcp_dispatch.lsp`（路徑換成你電腦上的實際位置，用斜線）：

```text
(load "C:/BIMCourse/mcp/autocad-mcp/lisp-code/mcp_dispatch.lsp")
```

3. 也可以用 `APPLOAD` 指令選取同一個檔案載入
4. 依該專案 README，這個檔案是「每個圖面」各載入一次，所以新開的圖面要再載入
5. 不確定完整路徑時，可以請 Claude 依你的資料夾位置，寫好這行指令給你複製

## 二、測試 Prompt

請在 **Claude Desktop 的 Code 分頁**（或 Claude Code）貼上。這兩段只做查詢，不會修改模型或圖面。

### Revit 測試

```text
請回報目前 Revit 開啟的專案文件名稱、Revit 版本，以及目前作用中視圖的名稱與 ViewType。只做查詢，不要修改模型。
```

成功的樣子：Claude 呼叫 Revit MCP (mcp-server-for-revit) 的工具，回報專案名稱、Revit 版本與作用中視圖。

![Revit 測試結果範例：回報文件名稱、Revit 版本與作用中視圖](images/mcp-test-result-revit.png)

### AutoCAD 測試

```text
請回報目前 AutoCAD 開啟的圖檔名稱與 AutoCAD 版本。只做查詢，不要修改圖面。如果現成工具查不到，可以用 execute_lisp 唯讀查詢系統變數 DWGNAME 與 ACADVER。
```

成功的樣子：Claude 呼叫 autocad-mcp 的工具，回報目前圖檔名稱與 AutoCAD 版本。

## 三、沒有成功時

| 狀況 | 先檢查 |
| --- | --- |
| Claude 說沒有 Revit 或 AutoCAD 的工具 | MCP 設定寫好後，要完全結束 Claude（桌面版連系統匣）再重開 |
| Revit 查不到專案 | 功能區的 Revit MCP Switch 是否為 On；Revit 是否已開啟專案 |
| AutoCAD 沒有回應 | 這個圖面是否已載入 `mcp_dispatch.lsp`；是否切換過圖面而沒有再載入 |
| 還是不行 | 把完整錯誤訊息貼給 Claude，請它依錯誤訊息排除並說明原因 |

## 四、回報

測試結果（專案或圖檔名稱、軟體版本）請依主辦單位的通知回報。
截圖或貼文字之前，請先遮蔽完整檔案路徑，避免洩漏你的個人資料夾名稱。
