(defun c:FT ()
(setq ss (ssget '((0 . "TEXT"))))
  (sssetfirst nil ss)
)