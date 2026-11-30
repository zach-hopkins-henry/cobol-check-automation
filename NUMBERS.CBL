      *-----------------------
       IDENTIFICATION DIVISION.
      *-----------------------
       PROGRAM-ID.    MOCLRPT.
       AUTHOR.        Zach Henry.
      *--------------------
       ENVIRONMENT DIVISION.
      *--------------------
       CONFIGURATION SECTION.
      *-------------
       DATA DIVISION.
      *-------------
       WORKING-STORAGE SECTION.
       01  WS-NUM-1             PIC 9(4) VALUE 25.
       01  WS-NUM-2             PIC 9(4) VALUE 15.
       01  WS-SUM               PIC 9(5) VALUE 0.
       01  WS-PRODUCT           PIC 9(6) VALUE 0.
       01  WS-COUNTER           PIC 9(2) VALUE 1.

      *------------------
       PROCEDURE DIVISION.
      *------------------
       0000-MAIN.
           COMPUTE WS-SUM = WS-NUM-1 + WS-NUM-2.
           COMPUTE WS-PRODUCT = WS-NUM-1 * WS-NUM-2.

           DISPLAY '==================================='.
           DISPLAY 'NUMBERS PROGRAM EXECUTION'.
           DISPLAY 'NUMBER 1 : ' WS-NUM-1.
           DISPLAY 'NUMBER 2 : ' WS-NUM-2.
           DISPLAY 'SUM      : ' WS-SUM.
           DISPLAY 'PRODUCT  : ' WS-PRODUCT.
           DISPLAY 'COUNTING 1 TO 5:'.

           PERFORM VARYING WS-COUNTER FROM 1 BY 1
              UNTIL WS-COUNTER > 5
              DISPLAY '  STEP: ' WS-COUNTER
           END-PERFORM.

           DISPLAY '==================================='.
           STOP RUN.