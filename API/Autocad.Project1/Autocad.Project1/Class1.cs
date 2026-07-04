using Autodesk.AutoCAD.ApplicationServices;
using Autodesk.AutoCAD.DatabaseServices;
using Autodesk.AutoCAD.EditorInput;
using Autodesk.AutoCAD.Geometry;
using Autodesk.AutoCAD.PlottingServices;
using Autodesk.AutoCAD.Runtime;
using System;
using System.Collections.Generic;

namespace Autocad.Project1
{
    public class Commands
    {
        [CommandMethod("VPALIGN")]
        public void SetSheet()
        {
            var doc = Application.DocumentManager.MdiActiveDocument;
            var ed = doc.Editor;
            var db = doc.Database;

            var lm = LayoutManager.Current;
            string currentLayout = lm.CurrentLayout;

            // ============================
            // ✅ 1. QUÉT VÙNG CỘT A (LAYOUT)
            // ============================
            ed.WriteMessage("\n👉 Select window for column A");

            var p1 = ed.GetPoint("\nPick corner 1: ");
            if (p1.Status != PromptStatus.OK) return;

            var p2 = ed.GetCorner("\nPick corner 2: ", p1.Value);
            if (p2.Status != PromptStatus.OK) return;

            var selRes = ed.SelectWindow(p1.Value, p2.Value);
            if (selRes.Status != PromptStatus.OK) return;

            HashSet<ObjectId> vpIds = new HashSet<ObjectId>();

            foreach (SelectedObject so in selRes.Value)
            {
                if (so != null)
                    vpIds.Add(so.ObjectId);
            }

            // ============================
            // 🔥 2. ZOOM WINDOW TRƯỚC KHI QUA MODEL
            // ============================
            ed.Command("_.ZOOM", "_W", p1.Value, p2.Value);

            // ============================
            // 🔥 3. QUA MODEL SPACE
            // ============================
            lm.CurrentLayout = "Model";

            // ============================
            // 🔥 4. ZOOM EXTEND MODEL
            // ============================
            ed.Command("_.ZOOM", "_E");

            // ============================
            // ✅ 5. PICK A, B
            // ============================
            var pARes = ed.GetPoint("\nPick point A (column A): ");
            if (pARes.Status != PromptStatus.OK) return;
            Point3d pA = pARes.Value;

            var pBRes = ed.GetPoint("\nPick point B (column B): ");
            if (pBRes.Status != PromptStatus.OK) return;
            Point3d pB = pBRes.Value;

            // ============================
            // 🔥 6. QUAY LẠI LAYOUT + ZOOM EXTEND
            // ============================
            lm.CurrentLayout = currentLayout;
            ed.Command("_.ZOOM", "_E");

            // ============================
            // ✅ 7. MOVE VIEWPORT
            // ============================
            using (var tr = db.TransactionManager.StartTransaction())
            {
                ObjectId layoutId = lm.GetLayoutId(currentLayout);
                var layout = (Layout)tr.GetObject(layoutId, OpenMode.ForRead);
                var btr = (BlockTableRecord)tr.GetObject(layout.BlockTableRecordId, OpenMode.ForRead);

                int count = 0;

                foreach (ObjectId id in btr)
                {
                    var vp = tr.GetObject(id, OpenMode.ForWrite) as Viewport;
                    if (vp == null || vp.Number == 1) continue;

                    if (!vpIds.Contains(vp.ObjectId)) continue;

                    Matrix3d wcs2dcs =
                        Matrix3d.PlaneToWorld(vp.ViewDirection) *
                        Matrix3d.Displacement(vp.ViewTarget - Point3d.Origin);

                    wcs2dcs = wcs2dcs.Inverse();

                    Point3d pA_dcs = pA.TransformBy(wcs2dcs);
                    Point3d pB_dcs = pB.TransformBy(wcs2dcs);

                    double deltaX = pB_dcs.X - pA_dcs.X;

                    vp.ViewCenter = new Point2d(
                        vp.ViewCenter.X + deltaX,
                        vp.ViewCenter.Y
                    );

                    count++;
                }

                tr.Commit();
                ed.WriteMessage($"\n✅ Moved {count} viewport(s)");
            }
        }


        [CommandMethod("VPOBJECT")]
        public void JumpToObjectInViewport()
        {
            var doc = Application.DocumentManager.MdiActiveDocument;
            var ed = doc.Editor;
            var db = doc.Database;

            // ============================
            // ✅ 1. PICK ĐIỂM (TRONG LAYOUT)
            // ============================
            var pRes = ed.GetPoint("\nClick inside viewport: ");
            if (pRes.Status != PromptStatus.OK) return;

            Point3d pickPt = pRes.Value;

            ObjectId foundVpId = ObjectId.Null;

            using (var tr = db.TransactionManager.StartTransaction())
            {
                var bt = (BlockTable)tr.GetObject(db.BlockTableId, OpenMode.ForRead);
                var btr = (BlockTableRecord)tr.GetObject(
                    bt[BlockTableRecord.PaperSpace],
                    OpenMode.ForRead
                );

                // ============================
                // 🔥 2. TÌM VIEWPORT CHỨA ĐIỂM
                // ============================
                foreach (ObjectId id in btr)
                {
                    var vp = tr.GetObject(id, OpenMode.ForRead) as Viewport;
                    if (vp == null || vp.Number == 1) continue;

                    // bounding box
                    Extents3d ext = vp.GeometricExtents;

                    if (pickPt.X >= ext.MinPoint.X && pickPt.X <= ext.MaxPoint.X &&
                        pickPt.Y >= ext.MinPoint.Y && pickPt.Y <= ext.MaxPoint.Y)
                    {
                        foundVpId = id;
                        break;
                    }
                }

                if (foundVpId == ObjectId.Null)
                {
                    ed.WriteMessage("\n❌ No viewport found at this point");
                    return;
                }

                tr.Commit();
            }

            // ============================
            // 🔥 3. VÀO ĐÚNG VIEWPORT
            // ============================
            ed.Command("_.MSPACE");

            // ============================
            // ✅ 4. PICK POINT (MODEL SPACE THẬT)
            // ============================
            var pModel = ed.GetPoint("\nPick object inside viewport: ");
            if (pModel.Status != PromptStatus.OK) return;

            Point3d ptWcs = pModel.Value;

            // ============================
            // 🚀 5. NHẢY VỀ MODEL + ZOOM
            // ============================
            LayoutManager.Current.CurrentLayout = "Model";

            ed.Command("_.ZOOM", "_C", ptWcs, 100);

            ed.WriteMessage($"\n📍 Jumped to: X={ptWcs.X}, Y={ptWcs.Y}");
        }
        [CommandMethod("CLEANUP")]
        
        }
    }
}