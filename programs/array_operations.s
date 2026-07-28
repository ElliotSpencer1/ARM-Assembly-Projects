        AREA    ArrayOperations, CODE, READONLY

        EXPORT  main


main

        LDR     r0, =numbers    ; Load array address
        MOV     r1, #4          ; Array length
        MOV     r2, #0          ; Running total


loop

        LDR     r3, [r0], #4    ; Load next element
        ADD     r2, r2, r3      ; Add value to total

        SUBS    r1, r1, #1
        BNE     loop


stop

        B       stop


        AREA    Data, DATA, READWRITE


numbers

        DCD     1, 2, 3, 4


        END