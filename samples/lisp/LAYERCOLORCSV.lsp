(defun c:LAYERCOLORCSV (/ docName dwgPath csvPath fp lay layName color)

  ;; 目前 DWG 名稱與路徑
  (setq docName (getvar "DWGNAME"))
  (setq dwgPath (getvar "DWGPREFIX"))

  ;; CSV 輸出位置：與 DWG 同資料夾
  ;; 例如 Test.dwg -> Test_LayerColor.csv
  (setq csvPath
    (strcat
      dwgPath
      (vl-filename-base docName)
      "_LayerColor.csv"
    )
  )

  ;; 開啟 CSV
  (setq fp (open csvPath "w"))

  (if fp
    (progn

      ;; 第一行：檔案名稱
      (write-line
        (strcat "File," docName)
        fp
      )

      ;; CSV 標題
      (write-line "Layer,Color" fp)

      ;; 取得 Layer Table 第一筆
      (setq lay (tblnext "LAYER" T))

      ;; 逐一讀取 Layer
      (while lay

        ;; Layer Name
        (setq layName (cdr (assoc 2 lay)))

        ;; ACI Color
        ;; DXF Group Code 62
        (setq color (abs (cdr (assoc 62 lay))))

        ;; 寫入 CSV
        (write-line
          (strcat
            "\""
            layName
            "\","
            (itoa color)
          )
          fp
        )

        ;; 下一個 Layer
        (setq lay (tblnext "LAYER"))
      )

      ;; 關閉檔案
      (close fp)

      (princ
        (strcat
          "\nLayer/Color CSV 已匯出："
          csvPath
        )
      )
    )

    (princ "\n無法建立 CSV 檔案。")
  )

  (princ)
)