CLASS zcl_09_compute DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_09_COMPUTE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

      DATA number1 TYPE i.
      DATA number2 TYPE i.
      DATA result  TYPE p LENGTH 8 DECIMALS 2.   " Task 4: 2 decimal places

      number1 = -8.
      number2 = 3.
      result = number1 / number2.
                     " -2.67
      DATA(output) = |{ number1 } / { number2 } = { result }|.
      out->write( output ).
      out->write( |{ number1 } / { number2 } = { result }| ).


  ENDMETHOD.
ENDCLASS.
