(* --- Interface --- *)
(*
================================================================================
Function Block Method : CallbackFanout.FB_Init

Purpose:
    Registers the library's CAN receive trampoline functions with BDS.

Application:
    Called by the runtime when the CallbackFanout instance is initialised.

Operation:
    1. Registers the CAN 1 receive trampoline with BDS.
    2. Repeats registration for the CAN 2, CAN 3 and CAN 4 trampolines.

Inputs:
    bInitRetains - Runtime indication that retained data is being initialised
    bInCopyCode  - Runtime indication that the instance is being copied

Outputs:
    None

InOut:
    None

Return Value:
    BOOL - Not assigned by the current implementation

Assumptions:
    - BDS callback registration is available when the function block is
      initialised.

Limitations:
    - Registration results are overwritten for each channel and are not
      propagated as the method result.
    - The runtime inputs are not used by the implementation.

Dependencies:
    - BDS CAN callback registration API
    - Trampoline_bdsCan1RxCallback through FUN_Trampoline_bdsCan4RxCallback

Example:

    The runtime invokes FB_Init during function block initialisation.

Revision History:
    ----------------------------------------------------------------------------
    Date         Version  Author           Description
    ----------------------------------------------------------------------------
    N/A          N/A      N/A              Refer to version control history
    ----------------------------------------------------------------------------

SPDX-License-Identifier: MIT
================================================================================
*)
{attribute 'analysis' := '-19'}
METHOD FB_Init : BOOL
VAR_INPUT
	bInitRetains : BOOL;
	bInCopyCode  : BOOL;
END_VAR
VAR
	err_u16 : UINT;
END_VAR

(* --- Implementation --- *)
err_u16 := bds_uds_registerRoutineF000Callback(ADR(Trampoline_bdsUdsRoutineF000Callback));
err_u16 := bds_can_registerRxCallback(bds_can_Chnl_te.BDS_CAN_1_D, ADR(Trampoline_bdsCan1RxCallback));
err_u16 := bds_can_registerRxCallback(bds_can_Chnl_te.BDS_CAN_2_D, ADR(Trampoline_bdsCan2RxCallback));
err_u16 := bds_can_registerRxCallback(bds_can_Chnl_te.BDS_CAN_3_D, ADR(Trampoline_bdsCan3RxCallback));
err_u16 := bds_can_registerRxCallback(bds_can_Chnl_te.BDS_CAN_4_D, ADR(Trampoline_bdsCan4RxCallback));
