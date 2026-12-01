;; CADID.lsp
;; 選取多個物件，顯示每個物件的類型與處理碼(Handle)，相同類型的處理碼合併同一行
;; 用法：在命令列輸入 CADID，選取物件後按 Enter

;; 類型名稱對照表：LINE 顯示為「線」，其餘類型沿用原始 DXF 類型名稱(如 TEXT)
(defun CADID-TypeName (etype)
  (cond
    ((= etype "LINE") "線")
    (t etype)
  )
)

;; 將處理碼清單合併成 "h1, h2, h3" 字串
(defun CADID-JoinList (lst / s)
  (setq s (car lst))
  (foreach h (cdr lst)
    (setq s (strcat s ", " h))
  )
  s
)

;; 將文字寫入 Windows 剪貼簿(透過隱藏的 htmlfile ActiveX 物件)
;; 注意：此處不可 release htmlfile 物件，否則寫入剪貼簿的內容會立刻失效
(defun CADID-SetClipboard (str / htmlfile)
  (vl-load-com)
  (setq htmlfile (vlax-create-object "htmlfile"))
  (vlax-invoke-method
    (vlax-get-property (vlax-get-property htmlfile 'parentWindow) 'clipboardData)
    'setData "Text" str
  )
  (princ)
)

(defun c:CADID (/ ss n i ent edata etype handle types pos clipstr)
  (setq ss (ssget))
  (if ss
    (progn
      (setq types nil)
      (setq n (sslength ss))
      (setq i 0)
      (while (< i n)
        (setq ent (ssname ss i))
        (setq edata (entget ent))
        (setq etype (CADID-TypeName (cdr (assoc 0 edata))))
        (setq handle (cdr (assoc 5 edata)))
        (setq pos (assoc etype types))
        (if pos
          (setq types (subst (cons etype (append (cdr pos) (list handle))) pos types))
          (setq types (append types (list (cons etype (list handle)))))
        )
        (setq i (1+ i))
      )
      (setq clipstr "")
      (foreach pair types
        (setq clipstr (strcat clipstr (car pair) ", " (CADID-JoinList (cdr pair)) "\n"))
      )
      (foreach pair types
        (princ (strcat "\n" (car pair) ", " (CADID-JoinList (cdr pair))))
      )
      (CADID-SetClipboard clipstr)
      (princ "\n(已複製到剪貼簿)")
    )
    (princ "\n未選取任何物件")
  )
  (princ)
)

(princ "\nCADID 已載入，輸入 CADID 開始選取物件")
(princ)
