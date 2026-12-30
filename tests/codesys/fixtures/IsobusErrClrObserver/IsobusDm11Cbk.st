METHOD IsobusDm11Cbk
VAR_INPUT
    instanceNum_u8 : USINT;
END_VAR

(* --- Implementation --- *)
dm11Count := dm11Count + 1;
lastInstance := instanceNum_u8;
