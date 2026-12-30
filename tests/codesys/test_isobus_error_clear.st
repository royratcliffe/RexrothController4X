// Exercise the controller's error-clear fan-out with the real CANNY registry
// in simulation. Call the fan-out directly, without the BDS trampolines.
PROGRAM IsobusErrorClearRegression
VAR CONSTANT
    // Both masks are non-zero and distinct to check that neither filters
    // ISOBUS delivery. Unregistration must still use the original mask.
    firstMask : BYTE := 16#01;
    secondMask : BYTE := 16#80;
END_VAR
VAR
    // Each observer records separate DM3 and DM11 counts and the last
    // instance number it received, so delivery and forwarding can be checked.
    first : IsobusErrClrObserver;
    second : IsobusErrClrObserver;
    firstRegistered : BOOL;
    secondRegistered : BOOL;
    // The runner polls finished and treats an empty failure string as success.
    failure : STRING;
    finished : BOOL;
END_VAR

(* --- Implementation --- *)
// The simulation schedules this program cyclically, but the test runs once.
IF NOT finished THEN
    firstRegistered := registerCallback(first, firstMask);
    secondRegistered := registerCallback(second, secondMask);
    IF NOT (firstRegistered AND secondRegistered) THEN
        failure := 'Could not register both ISOBUS observers';
    ELSE
        // FALSE selects DM3. Both observers must receive instance 3 exactly
        // once without receiving a DM11 notification.
        isobus_fanOutErrClr(3, FALSE);
        IF first.dm3Count <> 1 OR second.dm3Count <> 1
            OR first.dm11Count <> 0 OR second.dm11Count <> 0
            OR first.lastInstance <> 3 OR second.lastInstance <> 3 THEN
            failure := 'DM3 was not delivered to both observers';
        ELSE
            // TRUE selects DM11. Use a different instance to catch stale
            // forwarding and verify that neither DM3 count changes.
            isobus_fanOutErrClr(9, TRUE);
            IF first.dm11Count <> 1 OR second.dm11Count <> 1
                OR first.dm3Count <> 1 OR second.dm3Count <> 1
                OR first.lastInstance <> 9 OR second.lastInstance <> 9 THEN
                failure := 'DM11 was not delivered to both observers';
            ELSIF unregisterCallback(first, firstMask) THEN
                firstRegistered := FALSE;
                // Leave the second observer registered as a control. It
                // must receive this DM3; the first must retain its old state.
                isobus_fanOutErrClr(5, FALSE);
                IF first.dm3Count <> 1 OR first.lastInstance <> 9
                    OR second.dm3Count <> 2 OR second.lastInstance <> 5 THEN
                    failure := 'DM3 did not respect unregistration';
                END_IF;
            ELSE
                failure := 'Could not unregister the first ISOBUS observer';
            END_IF;
        END_IF;
    END_IF;

    // Clean up the shared registry even after partial setup or a failed
    // assertion. If cleanup also fails, preserve the original diagnostic.
    IF firstRegistered THEN
        firstRegistered := NOT unregisterCallback(first, firstMask);
    END_IF;
    IF secondRegistered THEN
        secondRegistered := NOT unregisterCallback(second, secondMask);
    END_IF;
    IF failure = '' AND (firstRegistered OR secondRegistered) THEN
        failure := 'Could not clean up ISOBUS observer registrations';
    END_IF;
    finished := TRUE;
END_IF;
