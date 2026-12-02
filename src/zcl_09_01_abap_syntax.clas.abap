CLASS zcl_09_01_abap_syntax DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_09_01_ABAP_SYNTAX IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Beispiel fur eine ABAP anweisung
    DATA: name TYPE c LENGTH 10.
    DATA: text TYPE string.

    CONCATENATE 'Hallo Imane' NAME INTO text.

    out->write( text ).

* Beispiel fur Ausdrucke

    text = 'Hello'.
    text = name.

    text = replace( val = 'Hello world'
                    sub = 'Welt'
                    with = name ).
    out->write( text ).

    text = COND #( WHEN text = 'Hello world' THEN 'Halo Rita' ).
    out->write( text ).

  ENDMETHOD.
ENDCLASS.
