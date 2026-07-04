BlockManager : dialog {
  label = "Block Manager";

  : list_box {
    key = "block_list";
    width = 40;
    height = 20;
  }

  : button {
    key = "edit_btn";
    label = "Edit Block";
    is_default = true;
  }

  : button {
    key = "cancel";
    label = "Close";
    is_cancel = true;
  }
}