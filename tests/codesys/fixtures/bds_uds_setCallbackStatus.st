FUNCTION bds_uds_setCallbackStatus
VAR_INPUT
    status : USINT;
END_VAR

(* --- Implementation --- *)
UdsInputs.callbackStatus := status;
