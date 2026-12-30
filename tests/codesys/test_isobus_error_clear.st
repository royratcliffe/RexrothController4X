PROGRAM IsobusErrorClearRegression
VAR CONSTANT
    firstMask : BYTE := 16#01;
    secondMask : BYTE := 16#80;
END_VAR
VAR
    first : IsobusErrClrObserver;
    second : IsobusErrClrObserver;
    firstRegistered : BOOL;
    secondRegistered : BOOL;
    failure : STRING;
    finished : BOOL;
END_VAR

(* --- Implementation --- *)
IF NOT finished THEN
    firstRegistered := registerCallback(first, firstMask);
    secondRegistered := registerCallback(second, secondMask);
    IF NOT (firstRegistered AND secondRegistered) THEN
        failure := 'Could not register both ISOBUS observers';
    ELSE
        // The ISOBUS fan-out ignores both registration masks.
        isobus_fanOutErrClr(3, FALSE);
        IF first.dm3Count <> 1 OR second.dm3Count <> 1
            OR first.dm11Count <> 0 OR second.dm11Count <> 0
            OR first.lastInstance <> 3 OR second.lastInstance <> 3 THEN
            failure := 'DM3 was not delivered to both observers';
        ELSE
            isobus_fanOutErrClr(9, TRUE);
            IF first.dm11Count <> 1 OR second.dm11Count <> 1
                OR first.dm3Count <> 1 OR second.dm3Count <> 1
                OR first.lastInstance <> 9 OR second.lastInstance <> 9 THEN
                failure := 'DM11 was not delivered to both observers';
            ELSIF unregisterCallback(first, firstMask) THEN
                firstRegistered := FALSE;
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
