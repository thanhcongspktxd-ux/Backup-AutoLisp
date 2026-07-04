sbtool : dialog
{
    label = "SB QUICK TOOL";

    : column
    {
        : popup_list
        {
            key = "cat";
            label = "Category:";
            width = 30;
        }

        : list_box
        {
            key = "cmds";
            width = 60;
            height = 20;
        }

        spacer;

        : row
        {
            : button
            {
                key = "run";
                label = "Run";
                is_default = true;
            }

            : button
            {
                key = "cancel";
                label = "Close";
                is_cancel = true;
            }
        }
    }
}