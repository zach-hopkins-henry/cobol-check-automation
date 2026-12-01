       IDENTIFICATION DIVISION.
       PROGRAM-ID.  NUMBERS.
      *****************************************************************
      * Program to exercise symbolic relations like ">=" and "!=".
      *****************************************************************       
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  FILLER.
           05  WS-FIELD-1           PIC S9(11)V9(07) COMP-3.
           05  WS-FIELD-2           PIC S9(11)V9(07) COMP-3.
           05  WS-FIELD-3           PIC S9(16) COMP.
           05  WS-FIELD-4           PIC S9(16) COMP-4.
           05  WS-DISPLAY-FIELD     PIC S9(5)V99.
           05  WS-NUM-OCC           PIC 9(04) OCCURS 10.
       77   CHAR-CT                 PIC S9(3) COMP.   
       PROCEDURE DIVISION.
           GOBACK.
      