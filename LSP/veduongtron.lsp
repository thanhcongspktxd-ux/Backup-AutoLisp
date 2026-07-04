(defun c:veduongtron()
  (setq osm (getvar "osmode"))
  (setq pt1 (getpoint "\nPick tam duong tron")) ;toa do diem tam duong tron
  (setq radius (getreal "\nban kinh duong tron")) ;ban kinh
  (setq pt2 (polar pt1 0 (+ 5 radius)))
  (setq pt3 (polar pt1 (/ pi 2) (+ 5 radius)))
  (setq pt4 (polar pt1 pi (+ 5 radius)))
  (setq pt5 (polar pt1(/ pi -2) (+ 5 radius)))
  (setvar "osmode"16384)
  (command "circle" pt1 radius)
  (command "line" pt2 pt4 "")
  (command "line" pt3 pt5 "")
  (setvar "osmode" osm)
 
  )
  
		