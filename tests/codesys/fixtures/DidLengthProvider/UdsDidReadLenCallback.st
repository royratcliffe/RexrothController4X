METHOD UdsDidReadLenCallback : BOOL
VAR_INPUT
    activeDid_u16 : UINT;
END_VAR
VAR_OUTPUT
    dataLen_u16 : UINT;
END_VAR

(* --- Implementation --- *)
calls := calls + 1;
UdsDidReadLenCallback := activeDid_u16 = acceptedDid;
IF UdsDidReadLenCallback THEN
    dataLen_u16 := length;
END_IF
