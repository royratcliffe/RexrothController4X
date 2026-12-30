FUNCTION bds_uds_GetActiveDid : USINT
VAR_INPUT
    activeDid_pu16 : POINTER TO UINT;
END_VAR

(* --- Implementation --- *)
IF UdsInputs.didAvailable THEN
    activeDid_pu16^ := UdsInputs.activeDid;
    bds_uds_GetActiveDid := 0;
ELSE
    bds_uds_GetActiveDid := 1;
END_IF
