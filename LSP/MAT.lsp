(defun c:MAT()
  (setq text_1 (entsel)) ;chon text 1
  (setq record_text_1 (entget (car text_1)))
  (setq text_1_contents (assoc 1 record_text_1))

  (setq text_2 (entsel)) ;chon text 1
  (setq record_text_2 (entget (car text_2)))
  (setq text_2_contents (assoc 1 record_text_2))
  (entmod (subst text_1_contents text_2_contents record_text_2))
  (princ))