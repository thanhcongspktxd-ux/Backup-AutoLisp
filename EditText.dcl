edittext : dialog {
    label = "Edit Text";

    : boxed_column {
        label = "Text Content";

        spacer;

        : edit_box {
            key = "txt";
            width = 80;
            edit_width = 80;
        }

        spacer;
    }

    spacer;

    ok_cancel;
}