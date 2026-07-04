(defun c:tentuoi()
 (setq ten (strcase (getstring "\nNhap ten cua ban") nil))
 (setq namsinh (getint "\nNhap nam sinh cua ban"))
 (setq namhienhanh (atoi (substr (rtos (getvar "cdate") 2 0) 1 4)))
 (setq tuoi ( - namhienhanh namsinh))
 (setq sokitu (strlen ten))
 (alert
   (strcat"\nTen cua ban la " ten
	  "\nTuoi cua ban la " (rtos tuoi 2 0) " tuoi"
       	"\nTen cua ban dai " (rtos sokitu 2 0) " ki tu")))