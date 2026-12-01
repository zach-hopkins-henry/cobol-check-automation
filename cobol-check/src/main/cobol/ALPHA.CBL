       IDENTIFICATION DIVISION.
       PROGRAM-ID.  ALPHA.
      *****************************************************************
      * Program to exercise EXPECT statements.
      *****************************************************************       
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  FILLER.
           05  WS-FIELD-1           PIC X(80).
           05  WS-FIELD-2           PIC X(80).
           05  WS-TABLE-1.
               10  WS-TABLE-1-ENTRY OCCURS 5
                       INDEXED BY TABLE-1-IX.
                   15  WS-THING-1   PIC X(5).
                   15  WS-THING-2   PIC X(5).
           05  WS-TABLE-2.
               10  WS-TABLE-2-ENTRY OCCURS 5
                       INDEXED BY TABLE-2-IX.
                   15  WS-THING-3   PIC X(5).
                   15  WS-THING-4   PIC X(5).
           05  WS-DISPLAY-NUMERIC   PIC 999.
       PROCEDURE DIVISION.
           GOBACK.
      