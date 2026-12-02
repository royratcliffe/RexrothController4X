(* --- Interface --- *)
METHOD RegisterCanRxCallback : BOOL
VAR_INPUT
	itf : I_BdsCanRxCallback;
END_VAR

(* --- Implementation --- *)
RegisterCanRxCallback := registeredInterfaces.RegisterInterface(itf);
