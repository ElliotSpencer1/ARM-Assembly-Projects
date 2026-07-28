        AREA    StringOperations, CODE, READONLY

        EXPORT  main


main

        LDR     r0, =message    ; Load string address
        MOV     r1, #0          ; Character counter


count_loop

        LDRB    r2, [r0, r1]    ; Load character
        CMP     r2, #0          ; Check for null terminator

        BEQ     finished

        ADD     r1, r1, #1
        B       count_loop


finished


stop

        B       stop


        AREA    Data, DATA, READWRITE


message

        DCB     "ARM Assembly",0


        END