;ham thay doi noi dung text

(defun c:1 (/ ss i ename record newlst oldlst) ;obj :ename
  (setq obj (car(entsel "Select object")))
  (redraw obj 3)
  (setq ss (ssget '((0 . "text"))))
  (setq i 0)
  (repeat (sslength ss)
    (setq ename (ssname ss i))
    (setq record (entget ename))
    (setq newlst (assoc 1 (entget obj)))
    (setq oldlst (assoc 1 record))
    (entmod (subst newlst oldlst record))
    (setq i (+ 1 i))
    )
  (redraw obj 4)
  (PRINC)
  )