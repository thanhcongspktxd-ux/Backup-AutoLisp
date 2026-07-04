(defun c:vd1 () 
  (setq lst1 (list 1 2 3 4 5))
  (setq lstnew (mapcar '1+ lst1))
)

(defun dtron (R) 
  (command "circle" (list 0 0) R)
)

(defun c:vd2 () 
  (setq lst2 (list 5 10 15 20 25))
  (mapcar 'dtron lst2)
)

(defun c:vd3 ()
(setq lst3 (list 5 10 15 20 25))
  (setq lst3new (mapcar '(lambda (x)
                           (+ x 5))
                  lst3)))
