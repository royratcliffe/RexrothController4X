(* --- Interface --- *)
METHOD FB_Init : BOOL
VAR_INPUT
	bInitRetains : BOOL;
	bInCopyCode  : BOOL;
END_VAR

(* --- Implementation --- *)
(* Register CAN RX callbacks for all CAN channels. *)
FB_Init := registerCallback(THIS^);
