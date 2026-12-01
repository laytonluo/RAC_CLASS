# LISP 範例

三支 AutoLISP 小工具，用於課程中示範 APPLOAD 載入與 CAD 圖元查詢。授權見倉庫根目錄的 [LICENSE](../../LICENSE)（MIT）。

| 檔案 | 指令 | 功能 |
| --- | --- | --- |
| `CADID.lsp` | `CADID` | 選取多個物件，顯示每個物件的類型與處理碼（Handle），相同類型合併成一行，並複製到 Windows 剪貼簿。LINE 顯示為「線」，其餘沿用 DXF 類型名稱 |
| `LAYERCOLORCSV.lsp` | `LAYERCOLORCSV` | 把目前 DWG 的所有圖層名稱與 ACI 顏色號碼匯出成 CSV，存在 DWG 同資料夾，檔名為「圖檔名_LayerColor.csv」，第一行為圖檔名稱 |
| `SELHAND.lsp` | `SELHAND` | 輸入 Handle 清單（可用空格、逗號、句點、分號、`|` 或 Tab 分隔），選取對應的物件，找不到的 Handle 會列出 |

## 載入方式

1. 在 AutoCAD 輸入 `APPLOAD`
2. 選取 `.lsp` 檔案，按「載入」
3. 要每次自動載入，在 APPLOAD 視窗的「啟動套件」按「內容」，把檔案加入
4. 載入成功後，在指令列輸入上表的指令即可使用

## 使用提醒

- `LAYERCOLORCSV` 會把 CSV 存在 DWG 所在的資料夾，請先儲存圖檔
- `CADID` 透過 Windows 的 ActiveX 寫入剪貼簿，僅適用於 Windows 版 AutoCAD
- 檔案以 UTF-8 儲存，指令列訊息為繁體中文。若中文顯示成亂碼，請確認 AutoCAD 版本與編碼設定
- 這些是示範用的小工具，請先在範例圖檔上測試，再用在正式圖面
