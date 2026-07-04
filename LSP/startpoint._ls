(defun c:startpoint()
  (setq LINE (entsel "\nCHON DUONG THANG\n"))
  (setq ENAME (car LINE))
  (setq RECORD (entget ENAME))
  (setq STARTPOINT (car(cdr(assoc 10 RECORD))))
  (alert (strcat "gia tri toa do diem X la: " (rtos STARTPOINT))))
  