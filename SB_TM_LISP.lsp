;----------------------------------------------
;----------------SB_QUICK TOOL----------------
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
;----------Turn on/off layer for every plans
  ;3-S.1.North Florida
    (defun c:FNDS ()
      (command "layon")
      (setq layers-to-turn-off '("S-Anno-Lint" "S-Anno-Lint-9'-4 PH" 
                                 "S-Anno-Lint-10' PH" "S-Anno-Lint-Loft"
                                 "S-Anno-North-Carolina" "S-Anno-South-Carolina" 
                                 "S-Bearing-Loft" "S-Curb" "S-Fndn-Anno-Dims_SFL" 
                                 "S-Ftg Loft" "S-Grid" "S-GRID-Iden" "Defpoints"
                                 "S-Header" "S-Header-Loft" "S-Lntl" "S-Lntl-Column-Loft" 
                                 "S-Trus-Anno" "S-Trus-Anno-Loft" "S-Trus-Anno_CCD" "S-Trus-Anno_INT" "S-Trus-Anno_NFL"
                                 "S-Trus-Anno_SFL" "S-Trus-Patt" "S-Wall-Patt" "S_Fill-Cell_SFL"
                                 "S_Fill-Cell_141" "S-Fndn-Anno-Dims_141"))
      (vlax-for layer (vla-get-layers (vla-get-activedocument (vlax-get-acad-object)))
        (if 
          (member (vla-get-name layer) layers-to-turn-off)
          (vla-put-LayerOn layer :vlax-false)
        )
      )
    )
  ;4-S.2.North Florida
    (defun c:LIS ()
      (command "layon")
      (setq layers-to-turn-off '("S-Anno-Lint-Loft"
                                 "E-Flor-Symb" "S-Anno-South-Carolina" 
                                 "S-Bearing-Loft" "S-Curb" "S-Fndn-Anno" "S-Fndn-Anno-Dims" "S-Fndn-Anno-Dims-CCD" 
                                 "S-Fndn-Anno-Dims-INT" "S-Fndn-Anno-Dims_NFL" "S-Fndn-Anno-Dims_SFL" 
                                 "S-Ftg" "S-Ftg Loft" "S-Grid" "S-GRID-Iden" "Defpoints"
                                 "S-Header-Loft" "S-Lntl-Column-Loft" "S-Plumbing" "S-Rebr" 
                                 "S-Saw-Cuts" "S-Slab-Recessed" "S-Trus-Anno" "S-Trus-Anno-Loft" "S-Trus-Anno_CCD" 
                                 "S-Trus-Anno_INT" "S-Trus-Anno_NFL"
                                 "S-Trus-Anno_SFL" "S-Trus-Patt" "S-Wall-Patt" "S_Fill-Cell_SFL"
                                 "S_Fill-Cell_141" "S-Fndn-Anno-Dims_141"
                                 "S-Fndn-Anno-Dims_170"))
      (vlax-for layer (vla-get-layers (vla-get-activedocument (vlax-get-acad-object)))
        (if 
          (member (vla-get-name layer) layers-to-turn-off)
          (vla-put-LayerOn layer :vlax-false)
        )
      )
    )
  ;5-S.3.North Florida
    (defun c:ROS ()
      (command "layon")
      (setq layers-to-turn-off '("S-Anno-Lint" "S-Anno-Lint-9'-4 PH" "S-Anno-Lint-10' PH" "S-Anno-Lint-Loft"
                                 "E-Flor-Symb" "S-Anno-North-Carolina" "S-Anno-South-Carolina" "S-Bearing-Loft" 
                                 "S-Curb" "S-Fndn-Anno" "S-Fndn-Anno-Dims" "S-Fndn-Anno-Dims-CCD" 
                                 "S-Fndn-Anno-Dims-INT" "S-Fndn-Anno-Dims_NFL" "S-Fndn-Anno-Dims_SFL" "S-Ftg" 
                                 "S-Ftg Loft" "S-Grid" "S-GRID-Iden" "Defpoints"
                                 "S-Lntl-Column-Loft" "S-Plumbing" "S-Saw-Cuts" "S-Slab-Recessed" "S-Trus-Anno_SFL" 
                                 "S-Wall-Patt" "S_Fill-Cell" "S_Fill-Cell_NFL" "S_Fill-Cell_SFL"
                                 "S_Fill-Cell_141" "S-Fndn-Anno-Dims_141"
                                 "S_Fill-Cell_170" "S-Fndn-Anno-Dims_170"))           
      (vlax-for layer (vla-get-layers (vla-get-activedocument (vlax-get-acad-object)))
        (if 
          (member (vla-get-name layer) layers-to-turn-off)
          (vla-put-LayerOn layer :vlax-false)
        )
      )
    )

  ;6-S.1.South Florida
    (defun c:FNDSS ()
      (command "layon")
      (setq layers-to-turn-off '("S-Anno-Lint" "S-Anno-Lint-9'-4 PH" "S-Anno-Lint-10' PH" "S-Anno-Lint-Loft"
                                 "S-Anno-North-Carolina" "S-Anno-South-Carolina" "S-Bearing-Loft" "S-Curb" 
                                 "S-Fndn-Anno-Dims_NFL" "S-Ftg Loft" "S-Grid" "S-GRID-Iden" "Defpoints"
                                 "S-Header" "S-Header-Loft" "S-Lntl" "S-Lntl-Column-Loft" 
                                 "S-Trus-Anno" "S-Trus-Anno-Loft" "S-Trus-Anno_CCD" "S-Trus-Anno_INT" "S-Trus-Anno_NFL"
                                 "S-Trus-Anno_SFL" "S-Trus-Patt" "S-Wall-Patt" "S_Fill-Cell_NFL"
                                 "S_Fill-Cell_170" "S-Fndn-Anno-Dims_170"))
      (vlax-for layer (vla-get-layers (vla-get-activedocument (vlax-get-acad-object)))
        (if 
          (member (vla-get-name layer) layers-to-turn-off)
          (vla-put-LayerOn layer :vlax-false)
        )
      )
    )
  ;7-S.2.South Florida
    (defun c:LISS ()
      (command "layon")
      (setq layers-to-turn-off '("S-Anno-Lint-Loft"
                                 "E-Flor-Symb" "S-Anno-South-Carolina" "S-Bearing-Loft" 
                                 "S-Curb" "S-Fndn-Anno" "S-Fndn-Anno-Dims" "Defpoints"
                                 "S-Fndn-Anno-Dims-CCD" "S-Fndn-Anno-Dims-INT" "S-Fndn-Anno-Dims_NFL" 
                                 "S-Fndn-Anno-Dims_SFL" "S-Ftg" "S-Ftg Loft" "S-Grid" "S-GRID-Iden"
                                 "S-Header-Loft" "S-Lntl-Column-Loft" "S-Plumbing" "S-Rebr" "S-Saw-Cuts" 
                                 "S-Slab-Recessed" "S-Trus-Anno" "S-Trus-Anno-Loft" "S-Trus-Anno_CCD" 
                                 "S-Trus-Anno_INT" "S-Trus-Anno_NFL" "S-Trus-Anno_SFL" "S-Trus-Patt" "S-Wall-Patt" "S_Fill-Cell_NFL"
                                 "S_Fill-Cell_170" "S-Fndn-Anno-Dims_170"
                                 "S-Fndn-Anno-Dims_141"))
      (vlax-for layer (vla-get-layers (vla-get-activedocument (vlax-get-acad-object)))
        (if 
          (member (vla-get-name layer) layers-to-turn-off)
          (vla-put-LayerOn layer :vlax-false)
        )
      )
    )
  ;8-S.3.South Florida
    (defun c:ROSS ()
      (command "layon")
      (setq layers-to-turn-off '("S-Anno-Lint" "S-Anno-Lint-9'-4 PH" "S-Anno-Lint-10' PH" "S-Anno-Lint-Loft"
                                 "E-Flor-Symb" "S-Anno-North-Carolina" "S-Anno-South-Carolina" "S-Bearing-Loft" 
                                 "S-Curb" "S-Fndn-Anno" "S-Fndn-Anno-Dims" "S-Fndn-Anno-Dims-CCD" 
                                 "S-Fndn-Anno-Dims-INT" "S-Fndn-Anno-Dims_NFL" "S-Fndn-Anno-Dims_SFL" "S-Ftg" 
                                 "S-Ftg Loft" "S-Grid" "S-GRID-Iden" "Defpoints"
                                 "S-Lntl-Column-Loft" "S-Plumbing" "S-Saw-Cuts" "S-Slab-Recessed" "S-Trus-Anno_NFL" 
                                 "S-Wall-Patt" "S_Fill-Cell" "S_Fill-Cell_NFL" "S_Fill-Cell_SFL"
                                 "S_Fill-Cell_170" "S-Fndn-Anno-Dims_170"
                                 "S_Fill-Cell_141" "S-Fndn-Anno-Dims_141"))
      (vlax-for layer (vla-get-layers (vla-get-activedocument (vlax-get-acad-object)))
        (if 
          (member (vla-get-name layer) layers-to-turn-off)
          (vla-put-LayerOn layer :vlax-false)
        )
      )
    )
  ;9-1A-Slab Penetration
(defun c:SPE ()
  (command "layon")

  (setq layers-to-turn-off
    '(
      "TEXT"
      "Non_9000_Series_Elec"
      "ELEC"

      ;; ===== E =====
      "E-Flor-Symb"
      "E-Anno-Rnam"
      "E-Anno-Opt-Circ"
      "E-Anno-Opt"
      "E-Anno-Note"
      "E-Anno-Dims"
      "E-Anno-Circuit"

      ;; ===== DIM =====
      "DIMEN"

      ;; ===== A =====
      "A-Wall-Blow"
      "A-Wall-Abov"
      "A-Flor-Case-Tops"
      "A-Flor-Case-Ovhd"
      "A-Existing"
      "A-Door"

      ;; ===== A ANNO =====
      "A-Anno-Rnam"
      "A-Anno-Nplt"
      "A-Anno-Note-Exist"
      "A-Anno-Note"
      "A-Anno-Dims-Exist"
      "A-Anno-Dims"
    )
  )

  (vlax-for layer
    (vla-get-layers (vla-get-activedocument (vlax-get-acad-object)))
    (if (member (strcase (vla-get-name layer))
                (mapcar 'strcase layers-to-turn-off))
      (vla-put-LayerOn layer :vlax-false)
    )
  )
  (princ)
)


 ;10-2A1-Floor plan Notes
(defun c:FLN ()
  (command "layon")

  (setq layers-to-turn-off
    '(
      ;; ===== P =====
      "P-Anno-Notes"
      "P-Anno-Dims"

      ;; ===== ELECTRICAL =====
      "Non_9000_Series_Elec"
      "ELEC"
      "E-Flor-Symb"
      "E-Anno-Rnam"
      "E-Anno-Opt-Circ"
      "E-Anno-Opt"
      "E-Anno-Note"
      "E-Anno-Dims"
      "E-Anno-Circuit"

      ;; ===== OTHER =====
      "DRSWIND"
      "DIMEN_PENETRATIONS"
      "DIMEN"

      ;; ===== ARCH ANNO =====
      "A-Anno-Nplt"
      "A-Anno-Note-Exist"
      "A-Anno-Dims-Exist"
      "A-Anno-Dims"
    )
  )

  (vlax-for layer
    (vla-get-layers (vla-get-activedocument (vlax-get-acad-object)))
    (if (member (strcase (vla-get-name layer))
                (mapcar 'strcase layers-to-turn-off))
      (vla-put-LayerOn layer :vlax-false)
    )
  )
  (princ)
)

;11-2A2-Floor plan Dimensions
(defun c:FLD ()
  (command "layon")

  (setq layers-to-turn-off
    '(
      ;; ===== ELECTRICAL =====
      "Non_9000_Series_Elec"
      "ELEC"
      "E-Flor-Symb"
      "E-Anno-Rnam"
      "E-Anno-Opt-Circ"
      "E-Anno-Opt"
      "E-Anno-Note"
      "E-Anno-Dims"
      "E-Anno-Circuit"

      ;; ===== PLUMBING =====
      "P-Anno-Notes"
      "P-Anno-Dims"

      ;; ===== OTHER =====
      "DRSWIND"

      ;; ===== ARCH NOTE =====
      "A-Anno-Rnam"
      "A-Anno-Note"
      "A-Anno-Note-Exist"
    )
  )

  (vlax-for layer
    (vla-get-layers (vla-get-activedocument (vlax-get-acad-object)))
    (if (member (strcase (vla-get-name layer))
                (mapcar 'strcase layers-to-turn-off))
      (vla-put-LayerOn layer :vlax-false)
    )
  )
  (princ)
)

;12-4A-Floor Electrical plan
(defun c:FLE ()
  (command "layon")

  (setq layers-to-turn-off
    '(
      ;; ===== PLUMBING =====
      "P-Anno-Notes"
      "P-Anno-Dims"

      ;; ===== DIMENSION =====
      "DIMEN"

      ;; ===== ARCH NOTES =====
      "A-Anno-Rnam"
      "A-Anno-Note"
      "A-Anno-Note-Exist"
      "A-Anno-Dims"
      "A-Anno-Dims-Exist"
    )
  )

  (vlax-for layer
    (vla-get-layers (vla-get-activedocument (vlax-get-acad-object)))
    (if (member (strcase (vla-get-name layer))
                (mapcar 'strcase layers-to-turn-off))
      (vla-put-LayerOn layer :vlax-false)
    )
  )
  (princ)
)


;=========LENNAR PROJECT===========;
;9-1A-Slab Penetration
(defun c:SPELN ()
  (command "layon")

  (setq layers-to-turn-off
    '(

"E-Anno-Rnam"
"E-Anno-Note"
"E-Anno-Dims"
"E-Anno-Circuit"
"E-Flor-Symb"
"A-Flor-Strs-Rise"
"A-Flor-Strs"
"A-Flor-Case-Tops"
"A-Flor-Case-Ovhd"
"A-Flor-Case"
"A-Flor-Appl"
"A-Area"
"A-Anno-Rnam"
"A-Anno-Note"
"A-Anno-Dims"

    )
  )

  (vlax-for layer
    (vla-get-layers (vla-get-activedocument (vlax-get-acad-object)))
    (if (member (strcase (vla-get-name layer))
                (mapcar 'strcase layers-to-turn-off))
      (vla-put-LayerOn layer :vlax-false)
    )
  )
  (princ)
)


 ;10-2A1-Floor plan Notes/Dims
(defun c:FLNLN ()
  (command "layon")

  (setq layers-to-turn-off
    '(

"S-Slab"
"P-Anno-Notes"
"P-Anno-Dims"
"E-Anno-Rnam"
"E-Anno-Opt-Circ"
"E-Anno-Opt"
"E-Anno-Note"
"E-Anno-Dims"
"E-Anno-Circuit"
"E-Flor-Symb"
"D-Line-Patt"
"D-Line-Mlite"
"D-Line-Med"
"D-Line-Lite"
"D-Line-Heavy"
"D-Line-Fine"
"D-Anno-Ttlb"
"D-Anno-Note"
"D-Anno-Dims"
"A-Area"

    )
  )

  (vlax-for layer
    (vla-get-layers (vla-get-activedocument (vlax-get-acad-object)))
    (if (member (strcase (vla-get-name layer))
                (mapcar 'strcase layers-to-turn-off))
      (vla-put-LayerOn layer :vlax-false)
    )
  )
  (princ)
)

;11-2A2-Floor Electrical plans
(defun c:FLELN ()
  (command "layon")

  (setq layers-to-turn-off
    '(
"S-Slab"
"P-Anno-Notes"
"P-Anno-Dims"
"D-Line-Patt"
"D-Line-Mlite"
"D-Line-Med"
"D-Line-Lite"
"D-Line-Heavy"
"D-Line-Fine"
"D-Anno-Ttlb"
"D-Anno-Note"
"D-Anno-Dims"
"A-Wall-Abov"
"A-Area"
"A-Anno-Rnam"
"A-Anno-Nplt"
"A-Anno-Note"
"A-Anno-Dims"
"EAE_Option_Cut_Line"
    )
  )

  (vlax-for layer
    (vla-get-layers (vla-get-activedocument (vlax-get-acad-object)))
    (if (member (strcase (vla-get-name layer))
                (mapcar 'strcase layers-to-turn-off))
      (vla-put-LayerOn layer :vlax-false)
    )
  )
  (princ)
)
;======================================;


(vl-load-com)

(defun c:EB (/ doc)

  (setq doc (vla-get-ActiveDocument (vlax-get-acad-object)))

  ;; Kiểm tra có đang ở RefEdit không
  (if (= (getvar "REFEDITNAME") "")

    ;; ===== CHƯA EDIT BLOCK → VÀO EDIT =====
    (progn
      (command "_.REFEDIT")
    )

    ;; ===== ĐANG EDIT → SAVE & CLOSE =====
    (progn
      (command "_.REFCLOSE" "_Save")
    )
  )

  (princ)
)





;-------------Selection Test----------------------
(defun c:FT ()
  ;; cho người dùng quét bằng chuột, lọc theo 2 layer
  (setq ss (ssget '((-4 . "<OR") (8 . "A-Elev-Anno") (8 . "A-Anno-Dim") (-4 . "OR>"))))
  (if ss
    (sssetfirst nil ss) ; đặt thành đối tượng đã chọn
  )
  (princ)
)



;------Reblock for mirror------
(defun c:RB ( / ent obj blkName ss basePt newName n )

  (vl-load-com)

  ;; Select block
  (setq ent (car (entsel "\nSelect block to mirror rebuild: ")))

  (if (and ent (= (cdr (assoc 0 (entget ent))) "INSERT"))
    (progn

      ;; Get old block name
      (setq obj (vlax-ename->vla-object ent))
      (setq blkName (vla-get-EffectiveName obj))

      ;; Explode
      (command "_.explode" ent)

      (princ "\nSelect all exploded objects...")
      (setq ss (ssget))

      (if ss
        (progn
          ;; Select basepoint
          (setq basePt (getpoint "\nSelect basepoint: "))

          ;; Create new unique block name
          (setq newName (strcat blkName "_MIRROR"))
          (setq n 1)
          (while (tblsearch "BLOCK" newName)
            (setq newName (strcat blkName "_MIRROR" (itoa n)))
            (setq n (1+ n))
          )

          ;; Create block definition
          (command "_.-block" newName basePt ss "")

          ;; Insert new block
          (command "_.insert" newName basePt 1 1 0)

          (princ (strcat "\nCreated block: " newName))
        )
        (princ "\nNo objects selected.")
      )

    )
    (princ "\nSelected object is not a block.")
  )

  (princ)
)



(defun c:RN ( / ent obj oldName newName )

  (vl-load-com)

  ;; Select block
  (setq ent (car (entsel "\nSelect block to rename: ")))

  (if ent
    (progn
      (setq obj (vlax-ename->vla-object ent))

      ;; Check if selected object is a block reference
      (if (= (vla-get-ObjectName obj) "AcDbBlockReference")
        (progn
          (setq oldName (vla-get-Name obj))
          (setq newName (getstring T (strcat "\nEnter new name for block [" oldName "]: ")))

          (if (/= newName "")
            (command "_.RENAME" "_BLOCK" oldName newName)
          )
        )
        (princ "\nSelected object is not a block.")
      )
    )
  )

  (princ)
)


(defun c:DWFA ( / layouts lay filePath )

  (vl-load-com)

  ;; Lấy danh sách layout
  (setq layouts (layoutlist))

  ;; Folder lưu file
  (setq filePath (getvar "DWGPREFIX"))

  (foreach lay layouts
    (command "-layout" "set" lay)

    (command "-plot"
             "y"
             ""
             "DWF6 ePlot.pc3"
             ""
             ""
             ""
             ""
             ""
             ""
             ""
             ""
             (strcat filePath lay ".dwf")
             "n"
             "y"
    )
  )

  (princ "\nDone Export All Layouts to DWF!")
)



(defun c:SB ( / ss i ent ed blk rec newSS )

  (vl-load-com)

  (prompt "\nWindow select blocks (excluding Xrefs)...")

  (setq ss (ssget))
  
  (if ss
    (progn
      (setq newSS (ssadd))
      (setq i 0)

      (while (< i (sslength ss))
        (setq ent (ssname ss i))
        (setq ed (entget ent))

        (if (= (cdr (assoc 0 ed)) "INSERT")
          (progn
            (setq blk (cdr (assoc 2 ed)))
            (setq rec (tblsearch "BLOCK" blk))

            ;; check if NOT an Xref
            (if (= 0 (logand 4 (cdr (assoc 70 rec))))
              (ssadd ent newSS)
            )
          )
        )

        (setq i (1+ i))
      )

      (sssetfirst nil newSS)

      (prompt (strcat "\nSelected "
                      (itoa (sslength newSS))
                      " blocks (excluding Xrefs)."))
    )
  )

  (princ)
)



;=========LISP ĐỔI BASEPOINT CỦA BLOCK===========

(defun c:BP  nil (LM:changeblockbasepoint nil))
(defun c:BR  nil (LM:changeblockbasepoint t))

(defun LM:changeblockbasepoint ( flg / *error* bln cmd ent lck mat nbp vec osm )

    ;; Save current OSNAP
    (setq osm (getvar 'osmode))

    (defun *error* ( msg )
        (setvar 'osmode osm)
        (foreach lay lck (vla-put-lock lay :vlax-true))
        (if (= 'int (type cmd)) (setvar 'cmdecho cmd))
        (LM:endundo (LM:acdoc))
        (if (not (wcmatch (strcase msg t) "*break,*cancel*,*exit*"))
            (princ (strcat "\nError: " msg))
        )
        (princ)
    )

    (while
        (progn (setvar 'errno 0) (setq ent (car (entsel "\nSelect Block: ")))
            (cond
                ((= 7 (getvar 'errno))
                    (princ "\nMissed, try again.")
                )
                ((= 'ename (type ent))
                    (if (/= "INSERT" (cdr (assoc 0 (entget ent))))
                        (princ "\nSelected object is not a block.")
                    )
                )
            )
        )
    )

    (if (and (= 'ename (type ent)) (setq nbp (getpoint "\nSpecify New Base Point: ")))
        (progn
            (setq mat (car (revrefgeom ent))
                  vec (mxv mat (mapcar '- (trans nbp 1 0) (trans (cdr (assoc 10 (entget ent))) ent 0)))
                  bln (LM:blockname (vlax-ename->vla-object ent))
            )

            (LM:startundo (LM:acdoc))

            (vlax-for lay (vla-get-layers (LM:acdoc))
                (if (= :vlax-true (vla-get-lock lay))
                    (progn
                        (vla-put-lock lay :vlax-false)
                        (setq lck (cons lay lck))
                    )
                )
            )

            (vlax-for obj (vla-item (vla-get-blocks (LM:acdoc)) bln)
                (vlax-invoke obj 'move vec '(0.0 0.0 0.0))
            )

            (if flg
                (vlax-for blk (vla-get-blocks (LM:acdoc))
                    (if (= :vlax-false (vla-get-isxref blk))
                        (vlax-for obj blk
                            (if
                                (and
                                    (= "AcDbBlockReference" (vla-get-objectname obj))
                                    (= bln (LM:blockname obj))
                                    (vlax-write-enabled-p obj)
                                )
                                (vlax-invoke obj 'move '(0.0 0.0 0.0)
                                    (mxv (car (refgeom (vlax-vla-object->ename obj))) vec))
                            )
                        )
                    )
                )
            )

            (if (= 1 (cdr (assoc 66 (entget ent))))
                (progn
                    (setq cmd (getvar 'cmdecho))
                    (setvar 'cmdecho 0)
                    (vl-cmdf "_.attsync" "_N" bln)
                    (setvar 'cmdecho cmd)
                )
            )

            (foreach lay lck (vla-put-lock lay :vlax-true))

            (vla-regen (LM:acdoc) acallviewports)

            (LM:endundo (LM:acdoc))
        )
    )

    ;; Restore OSNAP
    (setvar 'osmode osm)

    (princ)
)

;; ===============================
;; Các hàm phụ giữ nguyên từ Lee Mac
;; ===============================

(defun refgeom ( ent / ang enx mat ocs )
    (setq enx (entget ent)
          ang (cdr (assoc 050 enx))
          ocs (cdr (assoc 210 enx))
    )
    (list
        (setq mat
            (mxm
                (mapcar '(lambda ( v ) (trans v 0 ocs t))
                   '((1.0 0.0 0.0)(0.0 1.0 0.0)(0.0 0.0 1.0)))
                (mxm
                    (list
                        (list (cos ang) (- (sin ang)) 0.0)
                        (list (sin ang) (cos ang) 0.0)
                       '(0.0 0.0 1.0))
                    (list
                        (list (cdr (assoc 41 enx)) 0.0 0.0)
                        (list 0.0 (cdr (assoc 42 enx)) 0.0)
                        (list 0.0 0.0 (cdr (assoc 43 enx))))))
        )
        (mapcar '- (trans (cdr (assoc 10 enx)) ocs 0)
            (mxv mat (cdr (assoc 10 (tblsearch "block" (cdr (assoc 2 enx)))))))
    )
)

(defun revrefgeom ( ent / ang enx mat ocs )
    (setq enx (entget ent)
          ang (cdr (assoc 050 enx))
          ocs (cdr (assoc 210 enx)))
    (list
        (setq mat
            (mxm
                (list
                    (list (/ 1.0 (cdr (assoc 41 enx))) 0.0 0.0)
                    (list 0.0 (/ 1.0 (cdr (assoc 42 enx))) 0.0)
                    (list 0.0 0.0 (/ 1.0 (cdr (assoc 43 enx)))))
                (mxm
                    (list
                        (list (cos ang) (sin ang) 0.0)
                        (list (- (sin ang)) (cos ang) 0.0)
                       '(0.0 0.0 1.0))
                    (mapcar '(lambda ( v ) (trans v ocs 0 t))
                        '((1.0 0.0 0.0)(0.0 1.0 0.0)(0.0 0.0 1.0))))))
        (mapcar '- (cdr (assoc 10 (tblsearch "block" (cdr (assoc 2 enx)))))
            (mxv mat (trans (cdr (assoc 10 enx)) ocs 0)))
    )
)

(defun mxv ( m v )
    (mapcar '(lambda ( r ) (apply '+ (mapcar '* r v))) m)
)

(defun mxm ( m n )
    ((lambda ( a ) (mapcar '(lambda ( r ) (mxv a r)) m)) (trp n))
)

(defun trp ( m )
    (apply 'mapcar (cons 'list m))
)

(defun LM:blockname ( obj )
    (if (vlax-property-available-p obj 'effectivename)
        (vla-get-effectivename obj)
        (vla-get-name obj))
)

(defun LM:startundo ( doc )
    (LM:endundo doc)
    (vla-startundomark doc)
)

(defun LM:endundo ( doc )
    (while (= 8 (logand 8 (getvar 'undoctl)))
        (vla-endundomark doc))
)

(defun LM:acdoc nil
    (vla-get-activedocument (vlax-get-acad-object))
)

(vl-load-com)
(princ)


(defun c:TA ( / ss i ent obj opt)

  (vl-load-com)

  ;; Chọn đối tượng
  (setq ss (ssget '((0 . "MTEXT,TEXT,MULTILEADER"))))

  (if ss
    (progn
      ;; Chọn kiểu căn
      (initget "L C R")
      (setq opt (getkword "\nAlignment [L=Left / C=Center / R=Right]: "))

      (setq i 0)
      (while (< i (sslength ss))

        (setq ent (ssname ss i))
        (setq obj (vlax-ename->vla-object ent))

        (cond
          ;; ===== LEFT =====
          ((= opt "L")
           (cond
             ((= (vla-get-objectname obj) "AcDbMText")
              (vla-put-AttachmentPoint obj 1))
             ((= (vla-get-objectname obj) "AcDbText")
              (vla-put-Alignment obj 0))
             ((= (vla-get-objectname obj) "AcDbMLeader")
              (vla-put-TextAlignmentType obj 0))
           )
          )

          ;; ===== CENTER =====
          ((= opt "C")
           (cond
             ((= (vla-get-objectname obj) "AcDbMText")
              (vla-put-AttachmentPoint obj 2))
             ((= (vla-get-objectname obj) "AcDbText")
              (vla-put-Alignment obj 1))
             ((= (vla-get-objectname obj) "AcDbMLeader")
              (vla-put-TextAlignmentType obj 1))
           )
          )

          ;; ===== RIGHT =====
          ((= opt "R")
           (cond
             ((= (vla-get-objectname obj) "AcDbMText")
              (vla-put-AttachmentPoint obj 3))
             ((= (vla-get-objectname obj) "AcDbText")
              (vla-put-Alignment obj 2))
             ((= (vla-get-objectname obj) "AcDbMLeader")
              (vla-put-TextAlignmentType obj 2))
           )
          )
        )

        (setq i (1+ i))
      )
    )
  )

  (princ)
)





;========================================================
; BRR = Change Base Point Multiple Blocks
; Multi version của tool BR Lee Mac
; KHÔNG chọn XREF
;========================================================

(vl-load-com)

(defun c:BRR (/ *error* ss ss2 i ent obj nbp osm)

    ;; Save current OSNAP
    (setq osm (getvar 'osmode))

    (defun *error* (msg)

        ;; Restore OSNAP
        (setvar 'osmode osm)

        (if (not (wcmatch (strcase msg t) "*break,*cancel*,*exit*"))
            (princ (strcat "\nError: " msg))
        )

        (princ)
    )

    ;; Chọn tất cả INSERT
    (if
        (and
            (setq ss (ssget '((0 . "INSERT"))))

            (setq nbp
                (getpoint "\nSpecify New Base Point: ")
            )
        )

        (progn

            ;; Tạo selectionset mới không chứa XREF
            (setq ss2 (ssadd))

            (setq i 0)

            (repeat (sslength ss)

                (setq ent (ssname ss i))

                (setq obj
                    (vlax-ename->vla-object ent)
                )

                ;; Chỉ lấy block thường
                ;; bỏ qua external references
                (if
                    (= :vlax-false
                        (vla-get-isxref
                            (vla-item
                                (vla-get-blocks (LM:acdoc))
                                (LM:blockname obj)
                            )
                        )
                    )

                    (ssadd ent ss2)
                )

                (setq i (1+ i))
            )

            ;; Nếu có block hợp lệ
            (if (> (sslength ss2) 0)

                (progn

                    (setq i 0)

                    (repeat (sslength ss2)

                        (setq ent (ssname ss2 i))

                        ;; Đổi basepoint
                        (LM:ChangeBlockBasePointSingle ent nbp)

                        (setq i (1+ i))
                    )

                    (princ
                        (strcat
                            "\nUpdated "
                            (itoa (sslength ss2))
                            " block(s)."
                        )
                    )
                )

                (princ "\nNo valid blocks selected.")
            )
        )
    )

    ;; Restore OSNAP
    (setvar 'osmode osm)

    (princ)
)

;========================================================
; Change BasePoint Single Block
;========================================================

(defun LM:ChangeBlockBasePointSingle (ent nbp / bln cmd lck mat vec)

    ;; Matrix + Vector
    (setq mat (car (revrefgeom ent))

          vec
          (mxv mat
                (mapcar '-
                    (trans nbp 1 0)
                    (trans
                        (cdr (assoc 10 (entget ent)))
                        ent
                        0
                    )
                )
          )

          ;; Block name
          bln
          (LM:blockname
                (vlax-ename->vla-object ent)
          )
    )

    ;; Undo Start
    (LM:startundo (LM:acdoc))

    ;; Unlock locked layers
    (vlax-for lay (vla-get-layers (LM:acdoc))

        (if (= :vlax-true (vla-get-lock lay))

            (progn
                (vla-put-lock lay :vlax-false)
                (setq lck (cons lay lck))
            )
        )
    )

    ;; Move objects inside block definition
    (vlax-for obj
        (vla-item
            (vla-get-blocks (LM:acdoc))
            bln
        )

        (vlax-invoke obj 'move vec '(0.0 0.0 0.0))
    )

    ;; Move all block references
    (vlax-for blk (vla-get-blocks (LM:acdoc))

        (if (= :vlax-false (vla-get-isxref blk))

            (vlax-for obj blk

                (if
                    (and
                        (= "AcDbBlockReference"
                           (vla-get-objectname obj)
                        )

                        (= bln
                           (LM:blockname obj)
                        )

                        (vlax-write-enabled-p obj)
                    )

                    (vlax-invoke obj 'move
                        '(0.0 0.0 0.0)

                        (mxv
                            (car
                                (refgeom
                                    (vlax-vla-object->ename obj)
                                )
                            )
                            vec
                        )
                    )
                )
            )
        )
    )

    ;; Sync Attribute
    (if (= 1 (cdr (assoc 66 (entget ent))))

        (progn

            (setq cmd (getvar 'cmdecho))

            (setvar 'cmdecho 0)

            (vl-cmdf "_.attsync" "_N" bln)

            (setvar 'cmdecho cmd)
        )
    )

    ;; Relock layers
    (foreach lay lck
        (vla-put-lock lay :vlax-true)
    )

    ;; Regen
    (vla-regen (LM:acdoc) acallviewports)

    ;; Undo End
    (LM:endundo (LM:acdoc))
)

;========================================================
; Lee Mac Functions
;========================================================

(defun refgeom ( ent / ang enx mat ocs )

    (setq enx (entget ent)
          ang (cdr (assoc 050 enx))
          ocs (cdr (assoc 210 enx))
    )

    (list
        (setq mat
            (mxm
                (mapcar
                    '(lambda (v)
                        (trans v 0 ocs t)
                    )
                    '(
                        (1.0 0.0 0.0)
                        (0.0 1.0 0.0)
                        (0.0 0.0 1.0)
                     )
                )

                (mxm
                    (list
                        (list (cos ang) (- (sin ang)) 0.0)
                        (list (sin ang) (cos ang) 0.0)
                        '(0.0 0.0 1.0)
                    )

                    (list
                        (list (cdr (assoc 41 enx)) 0.0 0.0)
                        (list 0.0 (cdr (assoc 42 enx)) 0.0)
                        (list 0.0 0.0 (cdr (assoc 43 enx)))
                    )
                )
            )
        )

        (mapcar '-
            (trans (cdr (assoc 10 enx)) ocs 0)

            (mxv
                mat
                (cdr
                    (assoc 10
                        (tblsearch
                            "block"
                            (cdr (assoc 2 enx))
                        )
                    )
                )
            )
        )
    )
)

(defun revrefgeom ( ent / ang enx mat ocs )

    (setq enx (entget ent)
          ang (cdr (assoc 050 enx))
          ocs (cdr (assoc 210 enx))
    )

    (list
        (setq mat
            (mxm

                (list
                    (list (/ 1.0 (cdr (assoc 41 enx))) 0.0 0.0)
                    (list 0.0 (/ 1.0 (cdr (assoc 42 enx))) 0.0)
                    (list 0.0 0.0 (/ 1.0 (cdr (assoc 43 enx))))
                )

                (mxm
                    (list
                        (list (cos ang) (sin ang) 0.0)
                        (list (- (sin ang)) (cos ang) 0.0)
                        '(0.0 0.0 1.0)
                    )

                    (mapcar
                        '(lambda (v)
                            (trans v ocs 0 t)
                        )

                        '(
                            (1.0 0.0 0.0)
                            (0.0 1.0 0.0)
                            (0.0 0.0 1.0)
                         )
                    )
                )
            )
        )

        (mapcar '-
            (cdr
                (assoc 10
                    (tblsearch
                        "block"
                        (cdr (assoc 2 enx))
                    )
                )
            )

            (mxv
                mat
                (trans (cdr (assoc 10 enx)) ocs 0)
            )
        )
    )
)

(defun mxv (m v)
    (mapcar
        '(lambda (r)
            (apply '+ (mapcar '* r v))
        )
        m
    )
)

(defun mxm (m n)
    ((lambda (a)
        (mapcar
            '(lambda (r)
                (mxv a r)
            )
            m
        )
     )
     (trp n)
    )
)

(defun trp (m)
    (apply 'mapcar (cons 'list m))
)

(defun LM:blockname (obj)

    (if (vlax-property-available-p obj 'effectivename)
        (vla-get-effectivename obj)
        (vla-get-name obj)
    )
)

(defun LM:startundo (doc)

    (LM:endundo doc)

    (vla-startundomark doc)
)

(defun LM:endundo (doc)

    (while (= 8 (logand 8 (getvar 'undoctl)))
        (vla-endundomark doc)
    )
)

(defun LM:acdoc nil
    (vla-get-activedocument
        (vlax-get-acad-object)
    )
)

(princ)









(defun c:TA (/ ss i ent obj txt mode code)

 (vl-load-com)

 (setq ss (ssget '((0 . "MTEXT,MULTILEADER"))))

 (initget "Left Center Right Justified Distributed")
 (setq mode (getkword "\nParagraph Alignment [Left/Center/Right/Justified/Distributed]: "))

 (setq code
  (cond
   ((= mode "Left") "ql")
   ((= mode "Center") "qc")
   ((= mode "Right") "qr")
   ((= mode "Justified") "qj")
   ((= mode "Distributed") "qd")
  )
 )

 (setq i 0)

 (while (< i (sslength ss))

  (setq ent (ssname ss i))
  (setq obj (vlax-ename->vla-object ent))

  ;; lấy text
  (setq txt (vla-get-TextString obj))

  ;; xóa paragraph cũ
  (setq txt (vl-string-subst "" "\\pxql;" txt))
  (setq txt (vl-string-subst "" "\\pxqc;" txt))
  (setq txt (vl-string-subst "" "\\pxqr;" txt))
  (setq txt (vl-string-subst "" "\\pxqj;" txt))
  (setq txt (vl-string-subst "" "\\pxqd;" txt))

  ;; thêm paragraph mới
  (setq txt (strcat "\\px" code ";" txt))

  ;; gán lại
  (vla-put-TextString obj txt)

  (setq i (1+ i))
 )

 (princ)
)


(defun c:BG ( / ss i ent obj )
  (vl-load-com)

  (if (setq ss (ssget '((0 . "MTEXT"))))
    (progn
      (setq i 0)
      (repeat (sslength ss)
        (setq ent (ssname ss i))
        (setq obj (vlax-ename->vla-object ent))

        (if (= (vla-get-BackgroundFill obj) :vlax-true)
          (vla-put-BackgroundFill obj :vlax-false)
          (vla-put-BackgroundFill obj :vlax-true)
        )

        (setq i (1+ i))
      )
    )
  )
  (princ)
)



(defun c:ZE ()
  (command "_.ZOOM" "_E")
  (princ)
)



(defun c:ZEA (/ layouts old)
  (setq old (getvar "CTAB"))

  (setvar "CMDECHO" 0)
  (setvar "REGENMODE" 0)
  (setvar "LAYOUTREGENCTL" 2)

  (setq layouts (layoutlist))

  (foreach lay layouts
    (setvar "CTAB" lay)
    (command "_.ZOOM" "_E")
  )

  (setvar "CTAB" old)

  (setvar "REGENMODE" 1)
  (command "REGEN")
  (princ)
)



(defun c:QS ( / mode ent obj lay typ col blk ss )

  (initget "L T C B")
  (setq mode (getkword "\nQS Mode [L=Layer / T=Type / C=Color / B=Block]: "))

  (setq ent (car (entsel "\nSelect sample object: ")))

  (if ent
    (progn
      (setq obj (entget ent))

      (cond

        ;; ================= LAYER =================
        ((= mode "L")
          (setq lay (cdr (assoc 8 obj)))
          (setq ss (ssget "X" (list (cons 8 lay))))
        )

        ;; ================= TYPE (SMART TEXT) =================
        ((= mode "T")
          (setq typ (cdr (assoc 0 obj)))

          (if (member typ '("TEXT" "MTEXT" "MULTILEADER"))
            ;; If clicking on text → select all 3 text types
            (setq ss (ssget "X" '((0 . "TEXT,MTEXT,MULTILEADER"))))

            ;; If not text → select by normal type
            (setq ss (ssget "X" (list (cons 0 typ))))
          )
        )

        ;; ================= COLOR =================
        ((= mode "C")
          (setq col (cdr (assoc 62 obj)))
          (if (null col) (setq col 256)) ;; ByLayer
          (setq ss (ssget "X" (list (cons 62 col))))
        )

        ;; ================= BLOCK =================
        ((= mode "B")
          (if (= (cdr (assoc 0 obj)) "INSERT")
            (progn
              (setq blk (cdr (assoc 2 obj)))
              (setq ss (ssget "X" (list (cons 2 blk))))
            )
            (prompt "\nObject is not a Block!")
          )
        )
      )

      ;; ===== SELECT =====
      (if ss
        (progn
          (sssetfirst nil ss)
          (prompt (strcat "\nSelected " (itoa (sslength ss)) " objects."))
        )
        (prompt "\nNo objects found.")
      )
    )
    (prompt "\nNo object selected.")
  )

  (princ)
)



(defun c:HB (/ ss ss-final i ent bname btr-data bit-70)
  (vl-load-com)
  (princ "\nLệnh HB: Quét chọn vùng để ẩn Block (Không chọn Xref)...")

  ;; 1. Quét chọn các thực thể INSERT (Block/Xref)
  (if (setq ss (ssget '((0 . "INSERT"))))
    (progn
      (setq ss-final (ssadd)
            i 0)
      
      ;; 2. Vòng lặp lọc: Chỉ giữ lại Block Reference (bỏ Xref)
      (repeat (sslength ss)
        (setq ent (ssname ss i)
              bname (cdr (assoc 2 (entget ent))) ; Tên Block
              btr-data (tblsearch "BLOCK" bname) ; Tìm trong bảng định nghĩa Block
              bit-70 (cdr (assoc 70 btr-data))   ; Lấy mã bit 70
        )

        ;; Giải thích mã Bit 70:
        ;; Bit 4 (giá trị 4): Là External Reference (Xref)
        ;; Bit 5 (giá trị 8): Là Xref Overlaid
        ;; Nếu (bit 70 AND 4) hoặc (bit 70 AND 8) khác 0 thì đó là Xref
        (if (and btr-data
                 (= (logand bit-70 4) 0) ; Không phải Xref
                 (= (logand bit-70 8) 0) ; Không phải Xref Overlay
            )
          (ssadd ent ss-final)
        )
        (setq i (1+ i))
      )

      ;; 3. Thực hiện Select Similar và Hide
      (if (> (sslength ss-final) 0)
        (progn
          (sssetfirst nil ss-final) ; Chọn các block đã lọc
          (command "_.SELECTSIMILAR") ; Tìm các block cùng tên toàn bản vẽ
          (command "_.HIDEOBJECTS")   ; Ẩn tất cả
          (princ (strcat "\nĐã ẩn " (itoa (sslength ss-final)) " loại block và các bản sao của chúng."))
        )
        (princ "\nKhông tìm thấy Block hợp lệ (Vùng chọn chỉ có Xref hoặc đối tượng khác).")
      )
    )
    (princ "\nKhông có gì được chọn.")
  )
  (princ)
)



(defun c:BE (/ ent obj name doneNames)

  (vl-load-com)

  (setq doneNames '())

  (while
    (setq ent
      (car
        (entsel "\nSelect reference: ")
      )
    )

    (if ent
      (progn

        (setq obj (vlax-ename->vla-object ent))

        ;; chỉ cho block
        (if (= (vla-get-ObjectName obj) "AcDbBlockReference")

          (progn

            ;; lấy effective name
            (setq name (vla-get-EffectiveName obj))

            ;; tránh xử lý trùng tên
            (if (not (member (strcase name) doneNames))

              (progn

                (setq doneNames
                  (cons (strcase name) doneNames)
                )

                ;; =========================
                ;; REFEDIT
                ;; =========================
                (command "_.REFEDIT" ent)

                ;; wait
                (while (> (getvar 'CMDACTIVE) 0)
                  (command pause)
                )

                ;; =========================
                ;; SAVE + CLOSE
                ;; =========================
                (command "_.REFCLOSE" "_Save")

                ;; wait
                (while (> (getvar 'CMDACTIVE) 0)
                  (command pause)
                )

                (princ
                  (strcat
                    "\nSaved: "
                    name
                  )
                )
              )

              (princ
                (strcat
                  "\nAlready processed: "
                  name
                )
              )
            )
          )

          (princ "\nObject is not a block.")
        )
      )
    )
  )

  (princ "\nDone.")
  (princ)
)





;; =========================================================
;; BM = BLOCK MASTER
;; Hybrid Workflow:
;;
;; [H] = Hide Similar Blocks
;; [E] = Refedit + Save
;; [M] = Call .NET MMI
;;
;; =========================================================

(vl-load-com)

(defun BM:GetEffectiveName (obj)
  (vlax-get-property obj 'EffectiveName)
)

(defun BM:IsXref (blkName / data flag)
  (setq data (tblsearch "BLOCK" blkName))

  (if data
    (progn
      (setq flag (cdr (assoc 70 data)))

      (or
        (/= (logand flag 4) 0)
        (/= (logand flag 8) 0)
      )
    )
    nil
  )
)

(defun BM:GetFilteredBlocks (ss / i ent obj name result skipList)

  ;; =====================================
  ;; BLOCK BỎ QUA
  ;; =====================================

  (setq skipList
    '(
      "FAE ELEVATION ROOF PITCH"
    )
  )

  (setq result '())
  (setq i 0)

  (repeat (sslength ss)

    (setq ent (ssname ss i))
    (setq obj (vlax-ename->vla-object ent))

    ;; chỉ block reference
    (if (= (vla-get-ObjectName obj) "AcDbBlockReference")

      (progn

        (setq name
          (strcase
            (BM:GetEffectiveName obj)
          )
        )

        ;; bỏ xref
        (if (not (BM:IsXref name))

          (progn

            ;; bỏ blacklist
            (if (not (member name skipList))

              (setq result
                (cons ent result)
              )
            )
          )
        )
      )
    )

    (setq i (1+ i))
  )

  result
)

;; =========================================================
;; HIDE ENGINE
;; =========================================================

(defun BM:HideBlocks (lst / ss)

  (setq ss (ssadd))

  (foreach ent lst
    (ssadd ent ss)
  )

  (if (> (sslength ss) 0)

    (progn

      (sssetfirst nil ss)

      (command "_.SELECTSIMILAR")

      (command "_.HIDEOBJECTS")

      (princ
        "\nBlocks hidden."
      )
    )
  )
)

;; =========================================================
;; REFEDIT ENGINE
;; =========================================================

(defun BM:EditBlocks (lst / ent obj name doneNames ss)

  (setq doneNames '())

  (foreach ent lst

    (if (and ent (entget ent))

      (progn

        (setq obj
          (vlax-ename->vla-object ent)
        )

        ;; chỉ block
        (if (= (vla-get-ObjectName obj) "AcDbBlockReference")

          (progn

            ;; tên block
            (setq name
              (strcase
                (BM:GetEffectiveName obj)
              )
            )

            ;; tránh trùng
            (if (not (member name doneNames))

              (progn

                (setq doneNames
                  (cons name doneNames)
                )

                (princ
                  (strcat "\nEditing: " name)
                )

                ;; tạo selection set
                (setq ss (ssadd ent))

                ;; preselect object
                (sssetfirst nil ss)

                ;; gọi REFEDIT
                (command "_.REFEDIT")

                ;; chờ edit xong
                (while (> (getvar 'CMDACTIVE) 0)
                  (command pause)
                )

                ;; save
                (command "_.REFCLOSE" "_Save")

                ;; clear selection
                (sssetfirst nil nil)

                (princ
                  (strcat "\nSaved: " name)
                )
              )
            )
          )
        )
      )
    )
  )

  (princ)
)

;; =========================================================
;; MAIN COMMAND
;; =========================================================

(defun c:BM (/ ss lst mode)

  (princ
    "\n[BM] Select objects..."
  )

  ;; =====================================
  ;; SELECT OBJECTS
  ;; =====================================

  (if
    (setq ss (ssget))

    (progn

      ;; =================================
      ;; FILTER ENGINE
      ;; =================================

      (setq lst
        (BM:GetFilteredBlocks ss)
      )

      (if lst

        (progn

          ;; =============================
          ;; MODE
          ;; =============================

          (initget "H E M")

          (setq mode
            (getkword
              "\nChoose Mode [H=Hide / E=Edit / M=Mirror] : "
            )
          )

          ;; =============================
          ;; HIDE
          ;; =============================

          (cond

            ((= mode "H")
              (BM:HideBlocks lst)
            )

            ;; ===========================
            ;; EDIT
            ;; ===========================

            ((= mode "E")
              (BM:EditBlocks lst)
            )

            ;; ===========================
            ;; MIRROR (.NET)
            ;; ===========================

            ((= mode "M")

              ;; set selection first
              (setq ss (ssadd))

              (foreach ent lst
                (ssadd ent ss)
              )

              (sssetfirst nil ss)

              ;; CALL .NET COMMAND
              (command "MMI")
            )
          )
        )

        (princ
          "\nNo valid blocks found."
        )
      )
    )
  )

  (princ)
)




(vl-load-com)

;; =============================
;; GET XREF FROM SELECTION
;; =============================
(defun PF-Get-Xref-From-Selection (doc ss / i ent obj blk keepList name)
  (setq keepList '())

  (if ss
    (progn
      (setq i 0)
      (while (< i (sslength ss))
        (setq ent (ssname ss i))
        (setq obj (vlax-ename->vla-object ent))

        (if (= (vla-get-ObjectName obj) "AcDbBlockReference")
          (progn
            (setq blk (vla-item (vla-get-Blocks doc) (vla-get-Name obj)))

            (if (= (vla-get-IsXRef blk) :vlax-true)
              (progn
                (setq name (strcase (vla-get-Name blk)))
                (if (not (member name keepList))
                  (setq keepList (cons name keepList))
                )
              )
            )
          )
        )

        (setq i (1+ i))
      )
    )
  )

  keepList
)

;; =============================
;; DETACH XREF KHÔNG ĐƯỢC CHỌN
;; =============================
(defun PF-Detach-Unselected-Xrefs (doc keepList / blk name)
  (vlax-for blk (vla-get-Blocks doc)

    (if (= (vla-get-IsXRef blk) :vlax-true)
      (progn
        (setq name (strcase (vla-get-Name blk)))

        (if (not (member name keepList))
          (progn
            (princ (strcat "\nDetach: " name))
            (command "-xref" "detach" name)
          )
        )
      )
    )
  )
)

;; =============================
;; XOA BLOCK THUONG (GIU XREF)
;; =============================
(defun PF-Delete-Normal-Blocks (doc / ent blk)
  (vlax-for ent (vla-get-ModelSpace doc)

    (if (= (vla-get-ObjectName ent) "AcDbBlockReference")
      (progn
        (setq blk (vla-item (vla-get-Blocks doc) (vla-get-Name ent)))

        (if (= (vla-get-IsXRef blk) :vlax-false)
          (vl-catch-all-apply '(lambda () (vla-delete ent)))
        )
      )
    )
  )
)

;; =============================
;; GIU: XREF + TEXT + MTEXT + ROTATED DIM + POLYLINE
;; =============================
(defun PF-Keep-Only-Core-Objects (doc / ent objType)
  (vlax-for ent (vla-get-ModelSpace doc)

    (setq objType (vla-get-ObjectName ent))

    (if (not
          (or
            ;; TEXT
            (= objType "AcDbText")
            (= objType "AcDbMText")

            ;; ROTATED DIM
            (= objType "AcDbRotatedDimension")

            ;; POLYLINE (ALL TYPES)
            (= objType "AcDbPolyline")
            (= objType "AcDb2dPolyline")
            (= objType "AcDb3dPolyline")

            ;; XREF
            (and
              (= objType "AcDbBlockReference")
              (= (vla-get-IsXRef
                   (vla-item (vla-get-Blocks doc)
                             (vla-get-Name ent)))
                 :vlax-true)
            )
          )
        )
      (vl-catch-all-apply '(lambda () (vla-delete ent)))
    )
  )
)

;; =============================
;; MAIN COMMAND
;; =============================
(defun c:PF ( / ss d mm dd yy date_str filename path newname fullpath 
                all_layouts doc all_in_model ssDel keepXrefs )

  ;; ===== DATE =====
  (setq d (rtos (getvar "CDATE") 2 6))
  (setq yy (substr d 3 2))
  (setq mm (substr d 5 2))
  (setq dd (substr d 7 2))
  (setq date_str (strcat mm dd yy))

  (setq path (getvar "DWGPREFIX"))
  (setq filename (vl-filename-base (getvar "DWGNAME")))
  (setq newname (strcat filename "_PF_" date_str ".dwg"))
  (setq fullpath (strcat path newname))

  (princ "\nChon vung can giu...")

  (if (setq ss (ssget))

    (progn

      ;; SAVE
      (command ".saveas" "" fullpath)

      (setq doc (vla-get-ActiveDocument (vlax-get-acad-object)))

      ;; XREF GIU
      (setq keepXrefs (PF-Get-Xref-From-Selection doc ss))

      ;; XOA NGOAI VUNG
      (setq all_in_model (ssget "_X" '((410 . "Model"))))
      (command ".select" ss "")
      (command ".erase" all_in_model "R" ss "")

      ;; XOA TEXT DAC BIET
      (setq ssDel
        (ssget "_X"
          '(
            (-4 . "<AND")
            (8 . "*TEXT*,*ANNO-NOTE*")
            (-4 . "<NOT")
            (8 . "A-Anno-Note-Exist")
            (-4 . "NOT>")
            (-4 . "AND>")
           )
        )
      )
      (if ssDel (command ".erase" ssDel ""))

      ;; LAYOUT
      (setvar "CTAB" "Model")
      (foreach lay (layoutlist)
        (if (/= (strcase lay) "PF")
          (vl-catch-all-apply '(lambda () (command ".layout" "delete" lay)))
        )
      )

      ;; XOA BLOCK
      (princ "\nXoa block thuong...")
      (PF-Delete-Normal-Blocks doc)

      ;; DETACH XREF
      (princ "\nLoc Xref...")
      (PF-Detach-Unselected-Xrefs doc keepXrefs)

      ;; GIU CORE
      (princ "\nDon sach giu Text + Dim...")
      (PF-Keep-Only-Core-Objects doc)

      ;; PURGE
      (repeat 3 (command "-purge" "A" "*" "N"))

      (command ".save")

      (princ (strcat "\nFile: " fullpath))
    )

    (princ "\nBan chua chon gi.")
  )

  (princ)
)


(defun c:PBS ( )
  (command "QSAVE")
  (command "PUBLISH")
  (princ)
)




(defun c:BINDALL ( / doc xrefNames hasXref )

    (vl-load-com)

    ;; =====================================================
    ;; Lấy document hiện tại
    ;; =====================================================

    (setq doc
        (vla-get-ActiveDocument
            (vlax-get-acad-object)
        )
    )

    ;; =====================================================
    ;; Loop tới khi không còn Xref
    ;; =====================================================

    (setq hasXref T)

    (while hasXref

        ;; Reset
        (setq hasXref nil)
        (setq xrefNames '())

        ;; =================================================
        ;; Quét toàn bộ Xref còn tồn tại
        ;; =================================================

        (vlax-for blk
            (vla-get-Blocks doc)

            ;; Nếu là Xref
            (if (= :vlax-true (vla-get-IsXRef blk))

                (progn

                    ;; Đánh dấu còn Xref
                    (setq hasXref T)

                    ;; Lưu tên Xref
                    (setq xrefNames
                        (cons
                            (vla-get-Name blk)
                            xrefNames
                        )
                    )
                )
            )
        )

        ;; =================================================
        ;; Nếu còn Xref thì xử lý
        ;; =================================================

        (if hasXref

            (progn

                (princ
                    (strcat
                        "\nProcessing "
                        (itoa (length xrefNames))
                        " Xrefs..."
                    )
                )

                ;; -----------------------------------------
                ;; Unload
                ;; -----------------------------------------

                (foreach xr xrefNames

                    (command
                        "-XREF"
                        "U"
                        xr
                    )
                )

                ;; -----------------------------------------
                ;; Reload
                ;; -----------------------------------------

                (foreach xr xrefNames

                    (command
                        "-XREF"
                        "R"
                        xr
                    )
                )

                ;; -----------------------------------------
                ;; Bind
                ;; -----------------------------------------

                (foreach xr xrefNames

                    (command
                        "-XREF"
                        "B"
                        xr
                        "I"
                    )
                )

                ;; Refresh
                (command "REGEN")
            )
        )
    )

    ;; =====================================================
    ;; Hoàn tất
    ;; =====================================================

    (princ
        "\nDone: No more Xrefs found."
    )

    (princ)
)

;========================================================
;========================================================
(defun c:ET (/ pick en obj objName oldText newText dcl_id doc)

  (vl-load-com)

  (setq pick (nentsel "\nSelect Text/MText/MLeader: "))

  (if pick
    (progn
      (setq en (car pick))
      (setq obj (vlax-ename->vla-object en))
      (setq objName (vla-get-ObjectName obj))

      (if
        (member objName
          '("AcDbText"
            "AcDbMText"
            "AcDbMLeader"
          )
        )

        (progn

          ;;====================================
          ;; Get current text content
          ;;====================================

          (cond

            ((= objName "AcDbText")
             (setq oldText
               (vla-get-TextString obj)
             )
            )

            ((= objName "AcDbMText")
             (setq oldText
               (vla-get-TextString obj)
             )
            )

            ((= objName "AcDbMLeader")

             (if (= (vla-get-ContentType obj) 2)

               (setq oldText
                 (vla-get-TextString obj)
               )

               (progn
                 (alert
                   "This MLeader contains a block, not text."
                 )
                 (exit)
               )
             )
            )
          )

          ;;====================================
          ;; Open DCL dialog
          ;;====================================

          (setq dcl_id
            (load_dialog
              (findfile "EditText.dcl")
            )
          )

          (if (< dcl_id 0)
            (progn
              (alert "Cannot find EditText.dcl.")
              (exit)
            )
          )

          (if
            (not
              (new_dialog
                "edittext"
                dcl_id
              )
            )
            (progn
              (unload_dialog dcl_id)
              (exit)
            )
          )

          ;; Display current text
          (set_tile "txt" oldText)

          ;; OK button
          (action_tile
            "accept"
            "(setq newText (get_tile \"txt\"))(done_dialog 1)"
          )

          ;; Cancel button
          (action_tile
            "cancel"
            "(done_dialog 0)"
          )

          (start_dialog)
          (unload_dialog dcl_id)

          ;;====================================
          ;; Update text content
          ;;====================================

          (if newText
            (progn

              (cond

                ((= objName "AcDbText")
                 (vla-put-TextString obj newText)
                )

                ((= objName "AcDbMText")
                 (vla-put-TextString obj newText)
                )

                ((= objName "AcDbMLeader")
                 (vla-put-TextString obj newText)
                )
              )

              ;; Regenerate drawing to update block references
              (setq doc
                (vla-get-ActiveDocument
                  (vlax-get-acad-object)
                )
              )

              (vla-Regen
                doc
                acAllViewports
              )
            )
          )
        )

        (alert
          "The selected object is not Text, MText, or MLeader."
        )
      )
    )
  )

  (princ)
)
;========================================================

;========================================================
; SB TOOL MANAGER
; Compatible: AutoCAD 2020 - 2026
;========================================================

(vl-load-com)

(setq *SB_Tools*
'(

;;========================================================
;; LAYER
;;========================================================

("Layer" "FNDS" "ENG S.1 North Florida => N1"
"Switch current layer to ENG S.1 for Foundation Plan drafting.")

("Layer" "LIS" "ENG S.2 North Florida => N2"
"Switch current layer to ENG S.2 for Lintel Plan drafting.")

("Layer" "ROS" "ENG S.3 North Florida => N3"
"Switch current layer to ENG S.3 for Roof Plan drafting.")

("Layer" "FNDSS" "ENG S.1 South Florida => S1"
"Switch current layer to ENG S.1 South Florida for Foundation Plan drafting.")

("Layer" "LISS" "ENG S.2 South Florida => S2"
"Switch current layer to ENG S.2 South Florida for Lintel Plan drafting.")

("Layer" "ROSS" "ENG S.3 South Florida => S3"
"Switch current layer to ENG S.3 South Florida for Roof Plan drafting.")

("Layer" "SPE" "TM Slab Penetration => W1"
"Switch current layer to TM Slab Penetration for slab penetration details.")

("Layer" "FLN" "TM Floor Notes => W2"
"Switch current layer to TM Floor Notes for floor annotations.")

("Layer" "FLD" "TM Floor Dimensions => W3"
"Switch current layer to TM Floor Dimensions for dimensioning.")

("Layer" "FLE" "TM Floor Electrical => W4"
"Switch current layer to TM Floor Electrical for electrical layout.")

("Layer" "SPELN" "Lennar Slab Penetration => R1"
"Switch current layer to Lennar Slab Penetration.")

("Layer" "FLNLN" "Lennar Floor Notes => R2"
"Switch current layer to Lennar Floor Notes.")

("Layer" "FLELN" "Lennar Electrical => R3"
"Switch current layer to Lennar Electrical.")



;;========================================================
;; BLOCK
;;========================================================

("Block" "EB" "Edit Block"
"Open Block Editor to modify the selected block definition.")

("Block" "RN" "Rename Block"
"Rename an existing block definition while keeping all references.")

("Block" "SB" "Select Blocks"
"Select every block reference that has the same block name.")

("Block" "BR" "Change Base Point"
"Change the insertion point of one selected block.")

("Block" "BRR" "Change Base Point Multiple"
"Change insertion points for multiple selected block definitions.")

("Block" "HB" "Hide Blocks"
"Temporarily hide selected block references from the drawing.")



;;========================================================
;; TEXT
;;========================================================

("Text" "TA" "Text Align"
"Align multiple Text or MText objects to a common position.")

("Text" "ET" "Edit Text"
"Quickly edit the contents of Text and MText objects.")

("Text" "BG" "Background Mask"
"Create or remove Background Mask for selected text objects.")



;;========================================================
;; DIMENSION
;;========================================================

("Dimension" "SD" "Split Dimension"
"Split one linear dimension into two connected dimensions.")

("Dimension" "MD" "Merge Dimension"
"Merge multiple adjacent dimensions into one dimension.")



;;========================================================
;; ZOOM
;;========================================================

("Zoom" "ZE" "Zoom Extents"
"Zoom to display all visible objects in the current space.")

("Zoom" "ZEA" "Zoom Extents All"
"Zoom Extents for Model Space and every Layout.")



;;========================================================
;; OTHER
;;========================================================

("Other" "QS" "Quick Select"
"Launch Quick Select to filter drawing objects by properties.")

("Other" "BINDALL" "Bind All Xrefs"
"Automatically bind every attached Xref into the current drawing.")

("Other" "PF" "Export Product Fit"
"Export the selected Product Fit layout into a clean DWG file.")

("Other" "PBS" "Save + Publish"
"Save the drawing and publish all layouts automatically.")

("Other" "FT" "Filter Text"
"Search, filter and locate Text or MText objects by content.")

("Other" "SENDTOBACK" "Send To Back"
"Move selected objects behind all other overlapping objects.")

("Other" "BRINGTOFRONT" "Bring To Front"
"Move selected objects above all overlapping objects.")
))

(setq *SB_Filtered* nil)

;========================================================
; Update Description
;========================================================

(defun SB:UpdateDescription (item)

    (set_tile "title" (caddr item))

    (set_tile "desc1" (cadddr item))
    (set_tile "desc2" "")
    (set_tile "desc3" "")

    (set_tile
        "shortcut"
        (strcat "Shortcut : " (cadr item))
    )

    (set_tile
        "category"
        (strcat "Category : " (car item))
    )

    (set_tile
        "total"
        (strcat
            "Total : "
            (itoa (length *SB_Tools*))
            " Commands"
        )
    )
)
;========================================================
; Load Category
;========================================================

(defun SB:LoadCategory ()

  (start_list "cat")

  (add_list "All")
  (add_list "Layer")
  (add_list "Block")
  (add_list "Text")
  (add_list "Dimension")
  (add_list "Zoom")
  (add_list "Other")

  (end_list)
)

;========================================================
; Load Commands
;========================================================

(defun SB:LoadCommands (cat / item)

  (setq *SB_Filtered* nil)

  (start_list "cmds")

  (foreach item *SB_Tools*

    (if
      (or
        (= cat "All")
        (= (car item) cat)
      )

      (progn

        (add_list
          (strcat
            (cadr item)
            "    "
            (caddr item)
          )
        )

        (setq *SB_Filtered*
              (append
                *SB_Filtered*
                (list item)
              )
        )
      )
    )
  )

  (end_list)

  (if *SB_Filtered*

      (progn

        (set_tile "cmds" "0")

        (SB:UpdateDescription
          (car *SB_Filtered*)
        )

      )

      (SB:UpdateDescription nil)
  )
)
;========================================================
; Run Command
;========================================================

(defun SB:RunCommand (cmd / fn)

  (setq fn
        (read
          (strcat "C:" cmd)
        )
  )

  (if (not (vl-catch-all-error-p
              (vl-catch-all-apply
                'eval
                (list (list fn))
              )
           )
      )
    T
    (alert
      (strcat
        "Command "
        cmd
        " is not loaded."
      )
    )
  )
)
;========================================================
; Main Command
;========================================================

(defun c:SBTOOLS
       (/ dcl_id idx cmd result)

  (setq dcl_id
        (load_dialog "SBTool.dcl"))

  (if (< dcl_id 0)
    (progn
      (alert "Cannot load SBTool.dcl")
      (exit)
    )
  )

  (if
    (= nil (new_dialog "sbtool" dcl_id))
    (progn
      (alert "Cannot create dialog.")
      (unload_dialog dcl_id)
      (exit)
    )
  )

  (SB:LoadCategory)

  (set_tile "cat" "0")

  (SB:LoadCommands "All")


  (setq idx nil)

(action_tile
"cmds"

"(progn

(setq idx (atoi $value))

(if (< idx (length *SB_Filtered*))

    (SB:UpdateDescription

        (nth idx *SB_Filtered*)

    )

)

)"
)

(action_tile
"cat"
"(progn
    (setq idx nil)
    (SB:LoadCommands
        (nth
            (atoi $value)
            '(\"All\" \"Layer\" \"Block\" \"Text\" \"Dimension\" \"Zoom\" \"Other\")
        )
    )
)"
)

  (action_tile
    "run"
    "(done_dialog 1)"
  )

  (action_tile
    "cancel"
    "(done_dialog 0)"
  )

  (setq result
        (start_dialog))

  (unload_dialog dcl_id)

  (if
    (and
      (= result 1)
      idx
      (< idx (length *SB_Filtered*))
    )
    (progn
      (setq cmd
            (cadr
              (nth idx *SB_Filtered*)
            )
      )
      (SB:RunCommand cmd)
    )
  )

  (princ)
)

(princ "\nSBTOOLS Loaded.")
(princ)






(vl-load-com)

(defun SB:GetSpace (/ doc)
  (setq doc
        (vla-get-ActiveDocument
          (vlax-get-acad-object)
        )
  )
  (if (= (getvar "CVPORT") 1)
    (vla-get-PaperSpace doc)
    (vla-get-ModelSpace doc)
  )
)

(defun SB:Project (pt p1 p2 / ang d)
  (setq ang (angle p1 p2))
  (setq d
        (* (distance p1 pt)
           (cos (- (angle p1 pt) ang))
        )
  )
  (polar p1 ang d)
)

(defun SB:Param (pt base ang)
  (* (distance base pt)
     (cos (- (angle base pt) ang))
  )
)

(defun SB:CopyProp (src dst)

  (vla-put-Layer dst (vla-get-Layer src))
  (vla-put-StyleName dst (vla-get-StyleName src))
  (vla-put-Color dst (vla-get-Color src))
  (vla-put-Linetype dst (vla-get-Linetype src))
  (vla-put-LinetypeScale dst (vla-get-LinetypeScale src))

)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; SPLIT DIM
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defun c:SD
       (/ en obj ed typ
          p1 p2 pick sp
          dimline rot
          ms d1 d2)

  (setq en (car (entsel "\nSelect dimension: ")))
  (if (null en) (exit))

  (setq obj (vlax-ename->vla-object en))
  (setq typ (vla-get-ObjectName obj))
  (setq ed (entget en))

  (if
    (not
      (member typ
              '(
                "AcDbAlignedDimension"
                "AcDbRotatedDimension"
               )
      )
    )
    (progn
      (princ "\nUnsupported dimension.")
      (exit)
    )
  )

  (setq p1 (cdr (assoc 13 ed)))
  (setq p2 (cdr (assoc 14 ed)))

  (setq pick
        (getpoint "\nPick split point: ")
  )

  (setq sp
        (SB:Project pick p1 p2)
  )

  (if (< (distance p1 sp) 1e-6)
    (exit)
  )

  (if (< (distance p2 sp) 1e-6)
    (exit)
  )

  (setq dimline (cdr (assoc 10 ed)))
  (setq ms (SB:GetSpace))

  (cond

    ((= typ "AcDbAlignedDimension")

      (setq d1
        (vla-AddDimAligned
          ms
          (vlax-3d-point p1)
          (vlax-3d-point sp)
          (vlax-3d-point dimline)
        )
      )

      (setq d2
        (vla-AddDimAligned
          ms
          (vlax-3d-point sp)
          (vlax-3d-point p2)
          (vlax-3d-point dimline)
        )
      )
    )

    ((= typ "AcDbRotatedDimension")

      (setq rot (cdr (assoc 50 ed)))

      (setq d1
        (vla-AddDimRotated
          ms
          (vlax-3d-point p1)
          (vlax-3d-point sp)
          (vlax-3d-point dimline)
          rot
        )
      )

      (setq d2
        (vla-AddDimRotated
          ms
          (vlax-3d-point sp)
          (vlax-3d-point p2)
          (vlax-3d-point dimline)
          rot
        )
      )
    )
  )

  (SB:CopyProp obj d1)
  (SB:CopyProp obj d2)

  ;; Auto center text
  (vla-Update d1)
  (vla-Update d2)

  (vla-Delete obj)

  (princ "\nDimension split.")
  (princ)
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; MERGE DIM
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defun c:MD
       (/ e1 e2
          o1 o2
          ed1 ed2
          typ
          p11 p12 p21 p22
          ang1 ang2
          vals
          p1 p2
          dimline
          rot
          ms
          dim)

  (setq e1
        (car (entsel "\nSelect first dimension: "))
  )
  (if (null e1) (exit))

  (setq e2
        (car (entsel "\nSelect second dimension: "))
  )
  (if (null e2) (exit))

  (setq o1 (vlax-ename->vla-object e1))
  (setq o2 (vlax-ename->vla-object e2))

  (setq typ (vla-get-ObjectName o1))

  (if
    (/= typ (vla-get-ObjectName o2))
    (progn
      (princ "\nDifferent dimension type.")
      (exit)
    )
  )

  (setq ed1 (entget e1))
  (setq ed2 (entget e2))

  (setq p11 (cdr (assoc 13 ed1)))
  (setq p12 (cdr (assoc 14 ed1)))
  (setq p21 (cdr (assoc 13 ed2)))
  (setq p22 (cdr (assoc 14 ed2)))

  (setq ang1 (angle p11 p12))
  (setq ang2 (angle p21 p22))

  (if
    (not
      (equal ang1 ang2 1e-8)
    )
    (progn
      (princ "\nDimensions are not collinear.")
      (exit)
    )
  )

  (setq vals
        (list
          (list p11 (SB:Param p11 p11 ang1))
          (list p12 (SB:Param p12 p11 ang1))
          (list p21 (SB:Param p21 p11 ang1))
          (list p22 (SB:Param p22 p11 ang1))
        )
  )

  (setq vals
        (vl-sort
          vals
          '(lambda (a b)
             (< (cadr a)
                (cadr b)
             )
           )
        )
  )

  (setq p1 (caar vals))
  (setq p2 (car (nth 3 vals)))

  (setq dimline (cdr (assoc 10 ed1)))

  (setq ms (SB:GetSpace))

  (cond

    ((= typ "AcDbAlignedDimension")

      (setq dim
        (vla-AddDimAligned
          ms
          (vlax-3d-point p1)
          (vlax-3d-point p2)
          (vlax-3d-point dimline)
        )
      )
    )

    ((= typ "AcDbRotatedDimension")

      (setq rot
            (cdr (assoc 50 ed1))
      )

      (setq dim
        (vla-AddDimRotated
          ms
          (vlax-3d-point p1)
          (vlax-3d-point p2)
          (vlax-3d-point dimline)
          rot
        )
      )
    )
  )

  (SB:CopyProp o1 dim)

  (vla-Update dim)

  (vla-Delete o1)
  (vla-Delete o2)

  (princ "\nDimensions merged.")
  (princ)
)

(princ "\nSD = Split Dimension")
(princ "\nMD = Merge Dimension")
(princ)

;======================MERGE HATCH===================;
(defun massoc (key alist / x nlist)
(foreach x alist
(if
(eq key (car x))
(setq nlist (cons x nlist))
)
)
(reverse nlist)
);defun
(defun c:MergeHatch ( / hentinfo ss i ent ent# seedpt# entinfo entinfo2 ent# seedpt# seedpts MergedHatchList)
(while (/= (cdr (assoc 0 hentinfo)) "HATCH")
(setq hentinfo (car (entsel "\nSelect Hatch Pattern to use:")))
(If hentinfo (setq hentinfo (entget hentinfo)) (princ "\nMissed. Try again.")))
(while (not ss) (princ "\nSelect hatch entities to merge:")(setq ss (ssget '((0 . "HATCH")))))
(setq MergedHatchList
(list (cons 0 "HATCH")
(cons 100 "AcDbEntity")
(assoc 8 hentinfo)
(cons 100 "AcDbHatch")
(assoc 10 hentinfo)
(assoc 210 hentinfo)
(assoc 2 hentinfo)
(assoc 70 hentinfo)
(assoc 71 hentinfo)
(cons 91 (sslength ss))
) i -1 seedpt# 0 ent# 0)
(repeat (sslength ss)
(setq n -1
entinfo (entget (ssname ss (setq i (1+ i))))
entinfo2 (member (assoc 92 entinfo) entinfo)
entinfo2 (reverse (cdr (member (assoc 75 entinfo2)(reverse entinfo2))))
ent# (+ ent# (cdr (assoc 91 entinfo)))
seedpt# (+ seedpt# (cdr (assoc 98 entinfo)))
seedpts (append seedpts (vl-remove-if '(lambda (pair)(/= (car pair) 10))(cdr (member (assoc 98 entinfo) entinfo))))
MergedHatchList (append MergedHatchList entinfo2)
)
(entdel (ssname ss i))
)
(setq MergedHatchList (subst (cons 91 ent#)(assoc 91 MergedHatchList) MergedHatchList)
MergedHatchList
(append MergedHatchList
(append
(reverse (cdr (member (assoc 98 hentinfo)(reverse (member (assoc 75 hentinfo) hentinfo)))))
(cons (cons 98 seedpt#) seedpts))))
(if (= (cdr (assoc 70 hentinfo)) 1)(setq MergedHatchList (append MergedHatchList (member (assoc 450 hentinfo) hentinfo))))
(entmake MergedHatchList)
(setq ent (entlast))
(if (= (cdr (assoc 71 hentinfo)) 1)
(mapcar
'(lambda (x / entlist)
(setq entlist (entget (cdr x)))
(entmod (subst (cons 330 ent) (assoc 330 entlist) entlist))
)
(massoc 330 MergedHatchList)
)
)
)
(defun c:MH () (c:MergeHatch))




(defun c:DF (/ ss i ent objtype ssBlock ssLine ssWipe ssHatch)

  (princ "\nSelect objects to reorder: ")

  (if (setq ss (ssget))
    (progn

      ;; Tạo selection set rỗng
      (setq ssBlock (ssadd))
      (setq ssLine  (ssadd))
      (setq ssWipe  (ssadd))
      (setq ssHatch (ssadd))

      ;; Phân loại đối tượng
      (setq i 0)
      (repeat (sslength ss)
        (setq ent (ssname ss i))
        (setq objtype (cdr (assoc 0 (entget ent))))

        (cond
          ((= objtype "INSERT")
            (ssadd ent ssBlock)
          )

          ((or
              (= objtype "LINE")
              (= objtype "LWPOLYLINE")
              (= objtype "POLYLINE")
           )
            (ssadd ent ssLine)
          )

          ((= objtype "WIPEOUT")
            (ssadd ent ssWipe)
          )

          ((= objtype "HATCH")
            (ssadd ent ssHatch)
          )
        )

        (setq i (1+ i))
      )

      ;; Sắp xếp Draw Order
      ;; Hatch xuống dưới cùng
      (if (> (sslength ssHatch) 0)
        (command "_.DRAWORDER" ssHatch "" "_Back")
      )

      ;; Wipeout lên trên Hatch
      (if (> (sslength ssWipe) 0)
        (command "_.DRAWORDER" ssWipe "" "_Front")
      )

      ;; Đưa Hatch xuống sau Wipeout
      (if (and (> (sslength ssHatch) 0)
               (> (sslength ssWipe) 0))
        (command "_.DRAWORDER" ssHatch "" "_Back")
      )

      ;; Line + Polyline lên trên Wipeout
      (if (> (sslength ssLine) 0)
        (command "_.DRAWORDER" ssLine "" "_Front")
      )

      ;; Block lên trên cùng
      (if (> (sslength ssBlock) 0)
        (command "_.DRAWORDER" ssBlock "" "_Front")
      )

      (princ "\nDraw order updated.")
    )
  )

  (princ)
)


