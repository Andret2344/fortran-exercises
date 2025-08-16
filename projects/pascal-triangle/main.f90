PROGRAM triangle
    INTEGER(KIND = 2) iw
    DIMENSION iw(12, 23)
    PRINT *, 'Type amount of levels'
    READ(*, *) n
    PRINT *, 'Pascal triangle for', n, 'levels'
    DO i = 1, 12
        DO j = 1, 23
            iw(i, j) = 0
        END DO
    END DO
    iw(1, n) = 1
    iw(n, 1) = 1
    iw(n, 2 * n - 1) = 1
    DO i = 1, n
        DO j = 2, 2 * n - 2
            IF (.NOT.I==1) THEN
                iw(i, j) = iw(i - 1, j - 1) + iw(i - 1, j + 1)
            END IF
        END DO
    END DO
    DO i = 1, n
        DO j = 1, 2 * n - 1
            IF (iw(i, j)==0) THEN
                WRITE (*, '(A,X)', advance = 'no') '  '
            ELSE
                WRITE (*, '(I3,X)', advance = 'no') iw(i, j)
            END IF
        END DO
        WRITE(*, *) ' '
    END DO
END PROGRAM triangle
