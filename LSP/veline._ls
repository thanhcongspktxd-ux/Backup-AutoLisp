(defun c:veline()
  (setq point_1 (getpoint "pick diem thu nhat"))
  (setq point_2 (getpoint "pick diem thu hai"))
  (command "LINE" point_1 point_2 "")
)
	   