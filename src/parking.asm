.MODEL SMALL
.STACK 100H

.DATA
    BORDER_TOP  DB 10,13,"  ============================================================", 10,13
                DB "  ||          PARKING MANAGEMENT SYSTEM v2.0                ||", 10,13
                DB "  ============================================================", 10,13, "$"

    DASH_TOP    DB "  +------------------------ DASHBOARD -----------------------+", 10,13, "$"
    DASH_OCC    DB "  |  TOTAL CAPACITY: 10 SLOTS        OCCUPIED SLOTS: $"
    DASH_AVAIL  DB 10,13,"  |  AVAILABLE SLOTS: $"
    DASH_EARN   DB "         TOTAL EARNINGS: $"
    DASH_BOT    DB 10,13,"  +----------------------------------------------------------+", 10,13, "$"

    MENU_BOX    DB "  +------------------------ MAIN MENU -----------------------+", 10,13
                DB "  |  [1]  PARK VEHICLE (ENTRY)                               |", 10,13
                DB "  |  [2]  REMOVE VEHICLE (EXIT)                              |", 10,13
                DB "  |  [3]  VIEW CURRENT PARKING STATUS                        |", 10,13
                DB "  |  [4]  VIEW FINANCIAL EARNINGS                            |", 10,13
                DB "  |  [5]  RESET ALL PARKING DATA                             |", 10,13
                DB "  |  [6]  EXIT SYSTEM                                        |", 10,13
                DB "  +----------------------------------------------------------+", 10,13
                DB "  >>> ENTER YOUR CHOICE (1-6): $"

    ENTRY_BOX   DB 10,13,"  +------------------- VEHICLE ENTRY ------------------------+", 10,13
                DB "  |  [1] CAR   -  20 PKR / slot                              |", 10,13
                DB "  |  [2] BIKE  -  10 PKR / slot                              |", 10,13
                DB "  |  [3] BUS   -  40 PKR / slot                              |", 10,13
                DB "  +----------------------------------------------------------+", 10,13
                DB "  >>> SELECT VEHICLE TYPE (1-3): $"

    EXIT_BOX    DB 10,13,"  +------------------- VEHICLE REMOVAL ----------------------+", 10,13
                DB "  |  [1] REMOVE CAR  (20 PKR)                                |", 10,13
                DB "  |  [2] REMOVE BIKE (10 PKR)                                |", 10,13
                DB "  |  [3] REMOVE BUS  (40 PKR)                                |", 10,13
                DB "  +----------------------------------------------------------+", 10,13
                DB "  >>> SELECT VEHICLE TYPE TO REMOVE (1-3): $"

    STATUS_BOX  DB 10,13,"  +---------------- DETAILED PARKING STATUS -----------------+", 10,13
                DB "  |  VEHICLE TYPE   |   PARKED COUNT   |   RATE   | SUBTOTAL |", 10,13
                DB "  +-----------------+------------------+----------+----------+", 10,13, "$"

    S_CAR       DB "  |  [1] CARS       |        $"
    S_BIKE      DB "  |  [2] BIKES      |        $"
    S_BUS       DB "  |  [3] BUSES      |        $"
    S_RATE20    DB "         |  20 PKR  |   $"
    S_RATE10    DB "         |  10 PKR  |   $"
    S_RATE40    DB "         |  40 PKR  |   $"
    S_LINE_END  DB "     |", 10,13, "$"
    S_BOT       DB "  +-----------------+------------------+----------+----------+", 10,13, "$"

    EARN_TOP    DB 10,13,"  +------------------- FINANCIAL REPORT ---------------------+", 10,13
                DB "  |                                                          |", 10,13
                DB "  |   TOTAL REVENUE ACCUMULATED: $"
    EARN_BOT    DB " PKR                   |", 10,13
                DB "  |                                                          |", 10,13
                DB "  +----------------------------------------------------------+", 10,13, "$"

    MSG_SUCCESS DB 10,13,"  [ SUCCESS ] VEHICLE PARKED SUCCESSFULLY!$"
    MSG_REMOVED DB 10,13,"  [ SUCCESS ] VEHICLE REMOVED SUCCESSFULLY!$"
    MSG_FULL    DB 10,13,"  [ ERROR ] PARKING FULL! NO VACANT SLOTS AVAILABLE.$"
    MSG_EMPTY   DB 10,13,"  [ ERROR ] NO VEHICLES OF THIS TYPE IN THE LOT.$"
    MSG_NO_VEH  DB 10,13,"  [ ERROR ] PARKING LOT IS COMPLETELY EMPTY.$"
    MSG_INVALID DB 10,13,"  [ ERROR ] INVALID CHOICE! PLEASE TRY AGAIN.$"
    MSG_RESET   DB 10,13,"  [ INFO ] ALL RECORDS HAVE BEEN RESET TO ZERO.$"
    MSG_EXIT    DB 10,13,"  [ EXIT ] THANK YOU FOR USING PARKING MANAGEMENT SYSTEM!$"
    PRESS_KEY   DB 10,13,10,13,"  >>> PRESS ANY KEY TO RETURN TO MENU...$"

    MAX_SLOTS   DB 10
    OCCUPIED    DB 5
    CARS        DB 3
    BIKES       DB 1
    BUSES       DB 1
    EARNINGS    DW 110

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

MAIN_MENU:
    MOV AH, 00H
    MOV AL, 03H
    INT 10H

    MOV AH, 09H
    LEA DX, BORDER_TOP
    INT 21H

    LEA DX, DASH_TOP
    INT 21H
    LEA DX, DASH_OCC
    INT 21H

    MOV AL, OCCUPIED
    CALL PRINT_NUM

    MOV AH, 09H
    LEA DX, DASH_AVAIL
    INT 21H

    MOV AL, MAX_SLOTS
    SUB AL, OCCUPIED
    CALL PRINT_NUM

    MOV AH, 09H
    LEA DX, DASH_EARN
    INT 21H

    MOV AX, EARNINGS
    CALL PRINT_NUM_16

    MOV AH, 09H
    LEA DX, DASH_BOT
    INT 21H

    LEA DX, MENU_BOX
    INT 21H

    MOV AH, 01H
    INT 21H
    MOV BL, AL

    CMP BL, '1'
    JE  DO_ENTRY
    CMP BL, '2'
    JE  DO_EXIT
    CMP BL, '3'
    JE  DO_STATUS
    CMP BL, '4'
    JE  DO_EARNINGS
    CMP BL, '5'
    JE  DO_RESET
    CMP BL, '6'
    JE  EXIT_PROGRAM

    MOV AH, 09H
    LEA DX, MSG_INVALID
    INT 21H
    JMP WAIT_AND_RETURN

DO_ENTRY:
    MOV AL, OCCUPIED
    CMP AL, MAX_SLOTS
    JAE PARKING_FULL

    MOV AH, 09H
    LEA DX, ENTRY_BOX
    INT 21H

    MOV AH, 01H
    INT 21H

    CMP AL, '1'
    JE  ADD_CAR
    CMP AL, '2'
    JE  ADD_BIKE
    CMP AL, '3'
    JE  ADD_BUS

    MOV AH, 09H
    LEA DX, MSG_INVALID
    INT 21H
    JMP WAIT_AND_RETURN

ADD_CAR:
    INC CARS
    INC OCCUPIED
    ADD EARNINGS, 20
    JMP PARK_SUCCESS

ADD_BIKE:
    INC BIKES
    INC OCCUPIED
    ADD EARNINGS, 10
    JMP PARK_SUCCESS

ADD_BUS:
    INC BUSES
    INC OCCUPIED
    ADD EARNINGS, 40
    JMP PARK_SUCCESS

PARK_SUCCESS:
    MOV AH, 09H
    LEA DX, MSG_SUCCESS
    INT 21H
    JMP WAIT_AND_RETURN

PARKING_FULL:
    MOV AH, 09H
    LEA DX, MSG_FULL
    INT 21H
    JMP WAIT_AND_RETURN

DO_EXIT:
    MOV AL, OCCUPIED
    CMP AL, 0
    JE  PARKING_EMPTY

    MOV AH, 09H
    LEA DX, EXIT_BOX
    INT 21H

    MOV AH, 01H
    INT 21H

    CMP AL, '1'
    JE  SUB_CAR
    CMP AL, '2'
    JE  SUB_BIKE
    CMP AL, '3'
    JE  SUB_BUS

    MOV AH, 09H
    LEA DX, MSG_INVALID
    INT 21H
    JMP WAIT_AND_RETURN

SUB_CAR:
    CMP CARS, 0
    JE  NO_SUCH_VEHICLE
    DEC CARS
    DEC OCCUPIED
    JMP EXIT_SUCCESS

SUB_BIKE:
    CMP BIKES, 0
    JE  NO_SUCH_VEHICLE
    DEC BIKES
    DEC OCCUPIED
    JMP EXIT_SUCCESS

SUB_BUS:
    CMP BUSES, 0
    JE  NO_SUCH_VEHICLE
    DEC BUSES
    DEC OCCUPIED
    JMP EXIT_SUCCESS

NO_SUCH_VEHICLE:
    MOV AH, 09H
    LEA DX, MSG_EMPTY
    INT 21H
    JMP WAIT_AND_RETURN

EXIT_SUCCESS:
    MOV AH, 09H
    LEA DX, MSG_REMOVED
    INT 21H
    JMP WAIT_AND_RETURN

PARKING_EMPTY:
    MOV AH, 09H
    LEA DX, MSG_NO_VEH
    INT 21H
    JMP WAIT_AND_RETURN

DO_STATUS:
    MOV AH, 09H
    LEA DX, STATUS_BOX
    INT 21H

    LEA DX, S_CAR
    INT 21H
    MOV AL, CARS
    CALL PRINT_NUM
    MOV AH, 09H
    LEA DX, S_RATE20
    INT 21H
    MOV AL, CARS
    MOV BL, 20
    MUL BL
    CALL PRINT_NUM_16
    MOV AH, 09H
    LEA DX, S_LINE_END
    INT 21H

    LEA DX, S_BIKE
    INT 21H
    MOV AL, BIKES
    CALL PRINT_NUM
    MOV AH, 09H
    LEA DX, S_RATE10
    INT 21H
    MOV AL, BIKES
    MOV BL, 10
    MUL BL
    CALL PRINT_NUM_16
    MOV AH, 09H
    LEA DX, S_LINE_END
    INT 21H

    LEA DX, S_BUS
    INT 21H
    MOV AL, BUSES
    CALL PRINT_NUM
    MOV AH, 09H
    LEA DX, S_RATE40
    INT 21H
    MOV AL, BUSES
    MOV BL, 40
    MUL BL
    CALL PRINT_NUM_16
    MOV AH, 09H
    LEA DX, S_LINE_END
    INT 21H

    MOV AH, 09H
    LEA DX, S_BOT
    INT 21H
    JMP WAIT_AND_RETURN

DO_EARNINGS:
    MOV AH, 09H
    LEA DX, EARN_TOP
    INT 21H

    MOV AX, EARNINGS
    CALL PRINT_NUM_16

    MOV AH, 09H
    LEA DX, EARN_BOT
    INT 21H
    JMP WAIT_AND_RETURN

DO_RESET:
    MOV OCCUPIED, 0
    MOV CARS, 0
    MOV BIKES, 0
    MOV BUSES, 0
    MOV EARNINGS, 0

    MOV AH, 09H
    LEA DX, MSG_RESET
    INT 21H
    JMP WAIT_AND_RETURN

WAIT_AND_RETURN:
    MOV AH, 09H
    LEA DX, PRESS_KEY
    INT 21H

    MOV AH, 07H
    INT 21H
    JMP MAIN_MENU

PRINT_NUM PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX

    MOV AH, 0
    MOV CL, 10
    DIV CL
    MOV BX, AX

    CMP BL, 0
    JE  PN_UNITS
    MOV DL, BL
    ADD DL, '0'
    MOV AH, 02H
    INT 21H

PN_UNITS:
    MOV DL, BH
    ADD DL, '0'
    MOV AH, 02H
    INT 21H

    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_NUM ENDP

PRINT_NUM_16 PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX

    MOV CX, 0
    MOV BX, 10

CONVERT_LOOP:
    MOV DX, 0
    DIV BX
    PUSH DX
    INC CX
    CMP AX, 0
    JNE CONVERT_LOOP

PRINT_LOOP:
    POP DX
    ADD DL, '0'
    MOV AH, 02H
    INT 21H
    LOOP PRINT_LOOP

    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_NUM_16 ENDP

EXIT_PROGRAM:
    MOV AH, 00H
    MOV AL, 03H
    INT 10H

    MOV AH, 09H
    LEA DX, MSG_EXIT
    INT 21H

    MOV AH, 4CH
    INT 21H


END MAIN
