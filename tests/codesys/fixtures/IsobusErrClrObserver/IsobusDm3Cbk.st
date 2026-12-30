METHOD IsobusDm3Cbk
VAR_INPUT
    instanceNum_u8 : USINT;
END_VAR

(* --- Implementation --- *)
dm3Count := dm3Count + 1;
lastInstance := instanceNum_u8;
