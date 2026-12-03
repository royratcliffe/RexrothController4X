(* --- Interface --- *)
/// Reads the current security access level for a diagnostic instance.
///
/// The underlying BDS API reports the level last established by
/// bds_sec_setLevel or bds_sec_evalRespKey. It is available only in trusted
/// partitions; see the BODAS FFI concept.
///
/// Returns TRUE when the BDS call succeeds, otherwise FALSE. On failure,
/// actLevel_pe must not be used as a newly retrieved level. The wrapper does
/// not expose the BDS error code.
///
/// See the BODAS RC18-12/27-18/40 library manual, section 5.2.1.2,
/// bds_sec_getLevel.
FUNCTION sec_getLevel : BOOL
VAR_INPUT
	/// Security instance; defaults to the first application instance.
	diagInst_e : bds_diag_inst_te := bds_diag_inst_te.BDS_SEC_ASW_INST_NAME_1_E;
END_VAR
VAR_OUTPUT
	/// Current access level on success (BDS levels 0 through 20).
	actLevel_pe : USINT;
END_VAR

(* --- Implementation --- *)
sec_getLevel := bds_sec_getLevel(diagInst_e, ADR(actLevel_pe)) = BDS_SEC_ERR_NO_ERROR_DU16;
