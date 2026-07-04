(defun c:5L () 
  (setq p1 (getpoint "Pick diem thu 1"))
  (setq p2 (getpoint p1 "\nPick diem thu 2"))
  (command "line" p1 p2 "")
  (repeat 4 
    (setq p1 (list (car p1) (+ (cadr p1) 10)))
    (setq p2 (list (car p2) (+ (cadr p2) 10)))
    (command "line" p1 p2 "")
    (princ)
  )
)
  