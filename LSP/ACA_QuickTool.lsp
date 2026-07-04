;----------------------------------------------
;----------------ACA_QUICK TOOL----------------
;----------------------------------------------
  ;1-SENDTOBACK
    (defun c:SENDTOBACK ()
    (setq ss (ssget))
    (command "draworder" ss "" "B")
    (princ)
    )  
  ;2-BRINGTOFRONT
    (defun c:BRINGTOFRONT ()
    (setq ss (ssget))
    (command "draworder" ss "" "F")
    (princ)
    )
  ;3-PLANMS
    (defun c:PLANMS ()
      (command "layon")
      (setq layers-to-turn-off '("P-Anno-Dims" "P-Anno-Note" "Defpoints" "0" "Lot-Specific" "E-Wall-Powr" "E-Lite-Wall" "E-Lite-Clng" "E-Elec-Standard-Centerline" "E-Elec-Standard" "E-Elec-HMT" "E-Elec" "E-Elec-Optional" "E-Anno-Space" "E-Anno-Note" "A-Area-Spce" "BOM-Corners-Tees"))
      (vlax-for layer (vla-get-layers (vla-get-activedocument (vlax-get-acad-object)))
        (if 
          (member (vla-get-name layer) layers-to-turn-off)
          (vla-put-LayerOn layer :vlax-false)
        )
      )
    )
  ;4-ELECMS
    (defun c:ELECMS ()
      (command "layon")
      (setq layers-to-turn-off '("P-Anno-Dims" "P-Anno-Note" "S-Structurals" "Masterset" "0" "S-Cols-Nplt" "S-Beam-Nplt" "Lot-Specific" "G-Anno-Nplt" "E-Elec-HMT" "A-Wall-Nplt" "A-Sect-Iden" 
                                "A-Glaz-Nplt" "A-Flor-Line" "A-Door-Nplt" "A-Detl-Callout" "A-Area-Spce" "A-Anno-Note" "S-Anno-Note" "S-Dim" "A-Anno-Dims" "A-Anno-Dims-Int" "BOM-Corners-Tees"))
      (vlax-for layer (vla-get-layers (vla-get-activedocument (vlax-get-acad-object)))
        (if 
          (member (vla-get-name layer) layers-to-turn-off)
          (vla-put-LayerOn layer :vlax-false)
        )
      )
    )
  ;5-HMTMS
    (defun c:HMTMS ()
      (command "layon")
      (setq layers-to-turn-off '("P-Anno-Dims" "P-Anno-Note" "Defpoints" "Masterset" "0" "S-Cols-Nplt" "S-Beam-Nplt" "Lot-Specific" "G-Anno-Nplt" "A-Wall-Nplt" "A-Sect-Iden" 
                                "A-Glaz-Nplt" "A-Flor-Line" "A-Door-Nplt" "A-Detl-Callout" "A-Area-Spce" "A-Anno-Note" "A-Anno-Dims" "BOM-Corners-Tees"
                                "E-Elec-Standard" "E-Elec" "E-Anno-Space" "E-Anno-Note" "E-Elec-Standard-Centerline" "E-Wall-Powr" "E-Lite-Clng"))
      (vlax-for layer (vla-get-layers (vla-get-activedocument (vlax-get-acad-object)))
        (if 
          (member (vla-get-name layer) layers-to-turn-off)
          (vla-put-LayerOn layer :vlax-false)
        )
      )
    )
  ;6-PLANLS
    (defun c:PLANLS ()
      (command "layon")
      (setq layers-to-turn-off '("P-Anno-Dims" "P-Anno-Note" "Defpoints" "Masterset" "0" "E-Wall-Powr" "E-Lite-Wall" "E-Lite-Clng" "E-Elec-Standard-Centerline" "E-Elec-Standard" "E-Elec-HMT" "E-Elec" "E-Elec-Optional" "E-Anno-Space" "E-Anno-Note" "A-Area-Spce" "BOM-Corners-Tees"))
      (vlax-for layer (vla-get-layers (vla-get-activedocument (vlax-get-acad-object)))
        (if 
          (member (vla-get-name layer) layers-to-turn-off)
          (vla-put-LayerOn layer :vlax-false)
        )
      )
    )
  ;7-PLANPEN
    (defun c:PLANPEN ()
      (command "layon")
      (setq layers-to-turn-off '("Masterset" "Lot-Specific" "E-Wall-Powr" "E-Lite-Wall" "E-Lite-Clng" "E-Elec-Swch" "E-Elec-Standard-Centerline" "E-Elec-Standard" "E-Elec-Optional" "E-Elec-HMT" "E-Elec" "E-Anno-Note" "A-Sect-Iden" "A-Flor-Line" "A-Area-Spce" "A-Anno-Note" "A-Anno-Dims"))
      (vlax-for layer (vla-get-layers (vla-get-activedocument (vlax-get-acad-object)))
        (if 
          (member (vla-get-name layer) layers-to-turn-off)
          (vla-put-LayerOn layer :vlax-false)
        )
      )
    )
  ;8-XLHORIZONTAL
    (defun c:XLHORIZONTAL ()
      (command "osmode" "16383" "")
      (command "xline" "h")
    )
  ;9-XLVERTICAL
    (defun c:XLVERTICAL ()
      (command "osmode" "16383" "")
      (command "xline" "v")
    )
  ;10-XLMIDHORIZONTAL
    (defun c:XLMIDHORIZONTAL ()
      (command "osmode" "16383" "")
      (command "xline" "h" "m2p")
    )
  ;11-XLMIDVERTICAL
    (defun c:XLMIDVERTICAL ()
      (command "osmode" "16383" "")
      (command "xline" "v" "m2p")
    )
  ;12-XLDEL
    (defun c:XLDEL ()
      (setq ss (ssget "X" (list(cons 0 "XLINE"))))
      (COMMAND "erase" ss "")
    )
  ;13-REFRESHXREF
    (defun c:REFRESHXREF ()
      (command "-xref" "r" "*" "")
    )
  ;14-REFRESH2DELEV
    (defun c:REFRESH2DELEV ()
      (setq ss (ssget(list(cons 0 "AEC_2D_SECTION"))))
      (command "2DSECTIONRESULTREFRESH" ss "")
    )
  ;15-REFRESHALL2DELEV
    (defun c:REFRESHALL2DELEV()
      (setq ss (ssget "x" (list(cons 0 "AEC_2D_SECTION"))))
      (command "2DSECTIONRESULTREFRESH" ss "")
    )
  ;16-SPLITVIEW
    (defun c:SPLITVIEW ()
      (command "-vports" "si")
      (command "-view" "o" "t")
      (command "ucs" "w")
      (command "-vports" "2" "v")
      (command "cvport" "2")
      (command "-view" "sw" "")
    )
  ;17-TOGGLEVIEW
    (defun c:TOGGLEVIEW ()
      (command "-vports" "t")
    )
  ;18-VS2DWIREFRAME
    (defun c:VS2DWIREFRAME ()
      (command "vscurrent" "2")
    )
  ;19-VSREALISTIC
    (defun c:VSREALISTIC ()
      (command "vscurrent" "r")
    )
  ;20-VSCONCEPTUAL
    (defun c:VSCONCEPTUAL ()
      (command "vscurrent" "c")
    )
  ;21-PLCONVERT
    (defun c:PLCONVERT ()
      (setq ss (ssget))
      (command "pedit" ss "s" "")
      (command "splinedit" ss "")
    )
  ;22-AUTODIMUPDATE
    (defun c:AUTODIMUPDATE ()
      (setq ss1 (ssget "_X" '((2 . "AutoDimPoint"))))
      (command "chprop" ss1 "" "LA" "A-Anno-AutoDims" "" "")
      (command "-breplace" ss1 "" "n" "AutoDim_Wall_F" "")
      (setq ss2 (ssget "_X" '((2 . "AutoDimOpeningPoint"))))
      (command "chprop" ss2 "" "LA" "A-Anno-AutoDims" "" "")
      (command "-breplace" ss2 "" "n" "AutoDim_Opg_F" "")
    )
  ;23-RELINKOLDTITTLEBLOCK
    (defun c:RELINKOLDTITTLEBLOCK()
      (command "-xref" "p" "X-Titleblock" "P:/BBS/Khov/Support/Templates/Titleblocks/Old TB w. fields/X-Titleblock.dwg")
    )

(defun c:CONVERTTEXTTOMTEXT ( / ss i ename)
  (setq ss (ssget '((0 . "TEXT"))))
  (if ss
    (progn
      (setq i 0)
      (while (< i (sslength ss))
        (setq ename (ssname ss i))
        (command "TXT2MTXT" ename "")
        (setq i (1+ i))
      )
    )
  )
  (princ)
)
 

    (defun c:PLLL ()
    (setq ss (ssget))
    (command "pedit" ss "s" "")
    (command "splinedit" ss "")
    )


(defun c:BF() ; BLOCK REPLACE
  (setq ss1 (ssget '((0 . "INSERT")(8 . "Junk")))) ; Select ElevBlocks
  (setq ss2 (ssget '((0 . "INSERT")(8 . "Junk")))) ; Select ElevBlocks
  (command "-breplace" ss1 "" "p" ss2 "")
)


(defun c:ArangeElev()
;Arrange Elevation Blocks
(setq ss (ssget "x" '((0 . "wipeout"))))
(command "_.draworder" ss "" "b") ; Đặt thứ tự vẽ về phía dưới
(command "hatchtoback")
;Block to back
(setq ss1 (ssget "X" '((0 . "INSERT")(8 . "Junk")))) ; Select ElevBlocks
(command "draworder" ss1 "" "b")
;Regen all
(command "regenall")
)




(defun c:SetHatchOriginToBlock ( / ss i ent entData hatchName BrickHatch otherHatch datumpt blockBasePoint newOrigin )
  (setq ss (ssget))
  (setq pt (getpoint "\nSelect point for brick: "))
  (setq hatchName "AR-BRSTD")
  (setq BrickHatch (ssadd))
  (setq otherHatch (ssadd))
  (setq datumpt nil)
  (if ss
    (progn
      (setq i 0)
      (while (< i (sslength ss))
        (setq ent (ssname ss i))
        (setq entData (entget ent))
        (cond
          ((and (= (cdr (assoc 0 entData)) "HATCH")
                (= (cdr (assoc 2 entData)) hatchName))
           (ssadd ent BrickHatch)
          )
          ((and (= (cdr (assoc 0 entData)) "HATCH")
                (/= (cdr (assoc 2 entData)) hatchName))
           (ssadd ent otherHatch)
          )
          ((and (= (cdr (assoc 0 entData)) "INSERT")
                (= (cdr (assoc 8 entData)) "lspc-OptionDatum"))
           (setq datumpt ent)
          )
        )
        (setq i (1+ i))
      )
      (if datumpt
        (progn
          (setq blockBasePoint (cdr (assoc 10 (entget datumpt))))
          (setq newOrigin (list (car blockBasePoint) (cadr blockBasePoint)))
          (if (> (sslength otherHatch) 0)
            (progn
              (setq i 0)
              (while (< i (sslength otherHatch))
                (setq ent (ssname otherHatch i))
                (command "_.HATCHEDIT" ent "O" "s" newOrigin "")
                (setq i (1+ i))
              )
              (princ "\nHatch origin updated.")
            )
            (princ "\nNo hatch found to update.")
          )
        )
        (princ "\nNo block with layer 'lspc-OptionDatum' found.")
      )
      (if pt
        (progn
          (setq i 0)
          (while (< i (sslength BrickHatch))
            (setq ent (ssname BrickHatch i))
            (command "_.HATCHEDIT" ent "O" "s" pt "")
            (setq i (1+ i))
          )
          (princ "\nHatch origin set to selected point.")
        )
      )
    )
    (princ "\nNo objects selected.")
  )
  (princ)
)




  ;FIND SOURCE
    (defun c:FINDSOURCE()
      (setq ss (ssget))
      (command "LSPCFINDSOURCEOBJECT" ss "")
    )
 



(defun mtt-fn (dx dy al / ss i ent ed lp lpt te td np)
 (if (setq ss (ssget '((0 . "MTEXT,LEADER"))))
   (progn
     (setq i 0)
     (while (< i (sslength ss))
       (setq ent (ssname ss i)
             ed (entget ent))
       (cond
         ((= (cdr (assoc 0 ed)) "LEADER")
          (setq lp (vl-remove-if-not '(lambda (x) (= (car x) 10)) ed))
          (if (>= (length lp) 2) (setq lpt (cdr (nth 1 lp)))))
         ((= (cdr (assoc 0 ed)) "MTEXT")
          (setq te ent td ed))
       )
       (setq i (1+ i))
     )
     (if (and lpt te)
       (progn
         (setq td (subst (cons 71 al) (assoc 71 td) td) ; 1: Bottom-Left, 3: Bottom-Right
               np (list (+ (car lpt) dx) (+ (cadr lpt) dy) (caddr lpt))
               td (subst (cons 10 np) (assoc 10 td) td))
         (entmod td) (entupd te)
       )
     )
   )
 )
 (princ)
)

(defun c:f1 () (mtt-fn 0 6.5 1))
(defun c:f2 () (mtt-fn 0 14 1))
(defun c:f3 () (mtt-fn 0 6.5 3))
(defun c:f4 () (mtt-fn 0 14 3))



;-------------CÔNG----------------------
(defun c:FT ()
  ;; cho người dùng quét bằng chuột, lọc theo 2 layer
  (setq ss (ssget '((-4 . "<OR") (8 . "A-Elev-Anno") (8 . "A-Anno-Dim") (-4 . "OR>"))))
  (if ss
    (sssetfirst nil ss) ; đặt thành đối tượng đã chọn
  )
  (princ)
)


;-------------


(defun c:mh (/ ss entht sl i dt dtht)
 (princ "\nMerge Hatch - free lisp from CADViet.com")
 (setq
   ss (ssget '((0 . "HATCH")))
   sl (if ss
 (sslength ss)
 0
      )
   i  0
   l  0
 )
 (repeat sl
   (setq
     entht (ssname ss i)
     dtht  (getbdata entht)
     dt    (append dt dtht)
     l	    (+ l (cdr (assoc 91 (entget entht))))
     i	    (1+ i)
   )
 )
 (setq	ent  (ssname ss 0)
ss   (ssdel ent ss)
tt   (entget ent)
duoi (member (assoc 75 tt) tt)
dau  (reverse (member (assoc 91 tt) (reverse tt)))
tt   (append dau dt duoi)
tt   (subst (cons 91 l) (assoc 91 tt) tt)
 )
 (entmod tt)
 (command ".erase" ss "")
 (princ)
)
(defun getbdata	(ent)
 (setq	tt (entget ent)
tt (cdr (member (assoc 75 tt) (reverse tt)))
tt (cdr (member (assoc 91 tt) (reverse tt)))
 )
)
(princ "\nMerge Hatch is loaded, please type MH to start!")
(princ)

;-------------
(defun c:DTB ( / sel ent oldname newname)
  ;; Ask user to select a block reference
  (setq sel (entsel "\nSelect a block to rename: "))
  (if sel
    (progn
      ;; Get the entity name and its data
      (setq ent (entget (car sel)))
      ;; Get the block name from the selected block reference
      (setq oldname (cdr (assoc 2 ent)))

      ;; Ask user for a new name
      (setq newname (getstring T (strcat "\nEnter new name for block \"" oldname "\": ")))

      ;; Check if new name already exists
      (if (tblsearch "block" newname)
        (progn
          (princ (strcat "\nBlock name \"" newname "\" already exists."))
        )
        (progn
          ;; Rename the block definition
          (command "_.RENAME" "_BLOCK" oldname newname)
          (princ (strcat "\nBlock \"" oldname "\" renamed to \"" newname "\" successfully."))
        )
      )
    )
    (princ "\nNo block selected.")
  )
  (princ)
)


(defun c:ZORDER_WIPE2 ( / ssHatch ssWipe ssOther)
  (princ "\n>>> Đang sắp xếp lại thứ tự: Hatch → Wipeout → Text/Leader/Dim/Line...")

  ;; B1: HATCH → xuống dưới cùng
  (setq ssHatch (ssget "_X" '((0 . "HATCH"))))
  (if ssHatch
    (command "_.DRAWORDER" ssHatch "" "B")
  )

  ;; B2: WIPEOUT → tạm đưa lên trước HATCH
  (setq ssWipe (ssget "_X" '((0 . "WIPEOUT"))))
  (if ssWipe
    (command "_.DRAWORDER" ssWipe "" "F")
  )

  ;; B3: Các đối tượng còn lại (ngoại trừ HATCH và WIPEOUT)
  (setq ssOther (ssget "_X" '((-4 . "<NOT") (0 . "HATCH,WIPEOUT") (-4 . "NOT>"))))
  (if ssOther
    (progn
      (command "_.DRAWORDER" ssOther "" "F") ; Đưa lên trên hết
      (if ssWipe
        (command "_.DRAWORDER" ssWipe "" "B") ; Đưa WIPEOUT lùi 1 lớp sau TEXT/LINE
      )
    )
  )

  (princ "\n✅ Đã sắp xếp đúng thứ tự hiển thị.")
  (princ)
)


(defun c:C4 ( / ent obj basept layers i newobj)
  ;; Command C4: Copy MText into 4 layers
  (setq layers '("A-Anno-Note" "E-Anno-Note" "E-Elec-HMT" "P-Anno-Note"))

  (setq ent (entsel "\nSelect MText to copy: "))
  (if (and ent (setq obj (vlax-ename->vla-object (car ent))))
    (progn
      (setq basept (vlax-get obj 'InsertionPoint))
      (setq i 0)
      (foreach lay layers
        (if (not (tblsearch "LAYER" lay))
          (command "_.LAYER" "M" lay ""))
        (setq newobj (vla-copy obj))
        (vla-put-Layer newobj lay)
        (vla-move newobj
                  (vlax-3d-point basept)
                  (vlax-3d-point (list (+ (car basept) (* 2.0 i)) (cadr basept) (caddr basept))))
        (setq i (1+ i))
      )
      (princ "\nMText has been copied to 4 different layers successfully.")
    )
    (princ "\nInvalid selection. Please select an MText object.")
  )
  (princ)
)

(defun c:C1 ( / ss cnt obj firstObj inspt txt newObj)
  ;; Command C1: Replace 4 MTexts (on 4 layers) with 1 on A-Area-Spce-Iden
  (setq ss (ssget '((0 . "MTEXT"))))
  (if (not ss)
    (princ "\nNo MText objects selected.")
    (progn
      (setq cnt (sslength ss))
      (if (/= cnt 4)
        (princ "\nPlease select exactly 4 MText objects.")
        (progn
          ;; Get the first MText as reference
          (setq firstObj (vlax-ename->vla-object (ssname ss 0)))
          (setq txt (vla-get-TextString firstObj))
          (setq inspt (vlax-get firstObj 'InsertionPoint))

          ;; Delete all selected MTexts
          (repeat cnt
            (setq obj (vlax-ename->vla-object (ssname ss (setq cnt (1- cnt)))))
            (vla-delete obj)
          )

          ;; Create new single MText
          (setq newObj
            (vla-AddMText
              (vla-get-ModelSpace
                (vla-get-ActiveDocument (vlax-get-acad-object)))
              (vlax-3d-point inspt)
              0.0
              txt))

          ;; Ensure the target layer exists
          (if (not (tblsearch "LAYER" "A-Area-Spce-Iden"))
            (command "_.LAYER" "M" "A-Area-Spce-Iden" ""))

          ;; Move new MText to that layer
          (vla-put-Layer newObj "A-Area-Spce-Iden")

          ;; Set text height to 7
          (vla-put-Height newObj 7.0)

          (princ "\n4 MTexts have been merged into 1 on layer A-Area-Spce-Iden with height = 7.")
        )
      )
    )
  )
  (princ)
)