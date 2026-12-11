(* --- Interface --- *)
{attribute 'qualified_only'}
{attribute 'conditionalshow'}
{attribute 'conditionalshow' := 'DevMode'}
VAR_GLOBAL CONSTANT
	SUB_SERVICE_START_DU8  : BYTE := 1;
	SUB_SERVICE_STOP_DU8   : BYTE := 2;
	SUB_SERVICE_RESULT_DU8 : BYTE := 3;
END_VAR
