(defun c:c1()
(setq p1 (getpoint "\npick tam duong tron"))
(setq LST (list 5 10 15 20 25 30))
(foreach a LST
(command "circle" p1 a)
)
)