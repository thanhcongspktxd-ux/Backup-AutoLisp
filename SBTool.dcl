//--------------------------------------------------------
// SB QUICK TOOL v2.0
//--------------------------------------------------------

sbtool : dialog
{
    label = "SB QUICK TOOL";

    : column
    {
        //--------------------------------------------------
        // Top
        //--------------------------------------------------

        : row
        {
            : text
            {
                label = "Category:";
                width = 10;
            }

            : popup_list
            {
                key = "cat";
                width = 30;
                fixed_width = true;
            }

            : text
            {
                key = "total";
                label = "Total : 38 Commands";
                width = 22;
            }
        }

        spacer;

        //--------------------------------------------------
        // Center
        //--------------------------------------------------

        : row
        {

            //--------------------------------------------------
            // Command List
            //--------------------------------------------------

            : boxed_column
            {
                label = "Commands";
                width = 30;

                : list_box
                {
                    key = "cmds";
                    width = 28;
                    height = 18;
                    fixed_width = true;
                    allow_accept = true;
                }
            }

            //--------------------------------------------------
            // Description
            //--------------------------------------------------

            : boxed_column
            {
                label = "Description";
                width = 38;

                : text
                {
                    key = "title";
                    label = "";
                    width = 34;
                }

                spacer;

                : text
                {
                    key = "desc1";
                    label = "";
                    width = 34;
                }

                : text
                {
                    key = "desc2";
                    label = "";
                    width = 34;
                }

                : text
                {
                    key = "desc3";
                    label = "";
                    width = 34;
                }

                spacer;

                : text
                {
                    key = "shortcut";
                    label = "";
                    width = 34;
                }

                : text
                {
                    key = "category";
                    label = "";
                    width = 34;
                }
            }
        }

        spacer;

        //--------------------------------------------------
        // Bottom
        //--------------------------------------------------

        : row
        {
            alignment = centered;

            : button
            {
                key = "run";
                label = "Run";
                width = 14;
                is_default = true;
            }

            : button
            {
                key = "cancel";
                label = "Close";
                width = 14;
                is_cancel = true;
            }
        }
    }
}