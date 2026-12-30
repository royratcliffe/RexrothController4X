PROGRAM UdsDidReadLenRegression
VAR CONSTANT
    did : UINT := 16#1234;
    collidingDid : UINT := 16#1335; // Same XOR prefilter, different DID.
    matchingMask : BYTE := 16#20;
    filteredMask : BYTE := 16#01;
    unchanged : UINT := 16#FFFF;
END_VAR
VAR
    filtered : DidLengthProvider;
    declines : DidLengthProvider;
    handles : DidLengthProvider;
    later : DidLengthProvider;
    length : UINT;
    result : UINT;
    callsBefore : UINT;
    testCase : INT := 1;
    firstFailure : INT;
    failure : STRING;
    finished : BOOL;
END_VAR

(* --- Implementation --- *)
IF NOT finished THEN
    length := unchanged;
    CASE testCase OF
        1: // Register in dispatch order.
            filtered(acceptedDid := did, length := 3);
            declines(acceptedDid := collidingDid, length := 5);
            handles(acceptedDid := did, length := 7);
            later(acceptedDid := did, length := 11);
            IF NOT (registerCallback(filtered, filteredMask)
                AND registerCallback(declines, matchingMask)
                AND registerCallback(handles, matchingMask)
                AND registerCallback(later)) THEN
                firstFailure := testCase;
            END_IF;
        2: // Skip the masked provider, fall through a FALSE, then stop on TRUE.
            UdsInputs.didAvailable := TRUE;
            UdsInputs.activeDid := did;
            result := uds_trampolineDidReadLen(ADR(length));
            IF result <> 7 OR length <> 7 OR filtered.calls <> 0 OR declines.calls <> 1
                OR handles.calls <> 1 OR later.calls <> 0 THEN
                firstFailure := testCase;
            END_IF;
        3: // Unregister the handler; the unfiltered registration now handles it.
            IF NOT unregisterCallback(handles, matchingMask) THEN
                firstFailure := testCase;
            ELSE
                result := uds_trampolineDidReadLen(ADR(length));
                IF result <> 11 OR length <> 11 OR handles.calls <> 1 OR later.calls <> 1 THEN
                    firstFailure := testCase;
                END_IF;
            END_IF;
        4: // An unhandled DID returns zero and does not change the BDS length.
            UdsInputs.activeDid := 16#1036;
            result := uds_trampolineDidReadLen(ADR(length));
            IF result <> 0 OR length <> unchanged THEN
                firstFailure := testCase;
            END_IF;
        5: // Failed active-DID lookup must not reach a provider.
            callsBefore := declines.calls + later.calls;
            UdsInputs.activeDid := did;
            UdsInputs.didAvailable := FALSE;
            result := uds_trampolineDidReadLen(ADR(length));
            IF result <> 0 OR length <> unchanged OR callsBefore <> declines.calls + later.calls THEN
                firstFailure := testCase;
            END_IF;
        6: // A null length pointer must not reach a provider either.
            callsBefore := declines.calls + later.calls;
            UdsInputs.didAvailable := TRUE;
            result := uds_trampolineDidReadLen(0);
            IF result <> 0 OR callsBefore <> declines.calls + later.calls THEN
                firstFailure := testCase;
            END_IF;
    END_CASE;
    IF firstFailure <> 0 THEN
        failure := CONCAT('DID read length failed case ', INT_TO_STRING(firstFailure));
        finished := TRUE;
    ELSIF testCase = 6 THEN
        finished := TRUE;
    END_IF;
    testCase := testCase + 1;
END_IF;
