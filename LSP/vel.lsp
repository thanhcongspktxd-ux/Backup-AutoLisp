;color: mau sac cua doan thang
;p1: diem bat dau
;p2: diem ket thuc
(defun vel (p1 p2 color / p1 p2 line) 
  (command "line" p1 p2 "")
  (setq line (entlast))
  (command "change" line "" "p" "c" color "")
)
;lenh chinh
(defun c:veline () 
  (setq p1 (getpoint "\npick diem thu 1"))
  (setq p2 (getpoint p1 "\npick diem thu 2"))
  (setq p3 (polar p1 (* pi 0.5) 5 ))
  (setq p4 (polar p2 (* pi 0.5) 5 ))
  (vel p1 p2 1) ;ve line thu 1
  (vel p3 p4 2) ;ve line thu
)