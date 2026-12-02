CLASS zcl_09_03_lokale_glob_daten DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_09_03_LOKALE_GLOB_DATEN IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    TYPES c_type TYPE c LENGTH 25.
    TYPES p_type TYPE p LENGTH 3 DECIMALS 2 .

    DATA nachname TYPE c_type.
    DATA vorname TYPE c_type.

    vorname = 'Imane'.
    nachname = 'Soubane'.
    out->write( vorname && || && nachname ).

    CONSTANTS my_const1 TYPE i VALUE 957654.
    CONSTANTS my_const2 TYPE string VALUE 'Imane'.

    out->write( my_const2 ).

  ENDMETHOD.
ENDCLASS.
