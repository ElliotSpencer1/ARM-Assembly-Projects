        AREA    FunctionCalls, CODE, READONLY

        EXPORT  main


main

        MOV     r0, #5          ; First parameter
        MOV     r1, #7          ; Second parameter

        BL      add_numbers     ; Call function

stop

        B       stop



add_numbers

        ADD     r2, r0, r1      ; Add parameters

        MOV     pc, lr          ; Return from function


        END