        AREA    Fibonacci, CODE, READONLY

        EXPORT  main

main

        MOV     r0, #0          ; First Fibonacci value
        MOV     r1, #1          ; Second Fibonacci value
        MOV     r2, #10         ; Number of iterations


loop

        ADD     r3, r0, r1      ; Calculate next value
        MOV     r0, r1
        MOV     r1, r3

        SUBS    r2, r2, #1
        BNE     loop


stop

        B       stop

        END