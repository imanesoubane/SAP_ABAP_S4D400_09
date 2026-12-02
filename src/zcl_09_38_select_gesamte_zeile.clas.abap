CLASS zcl_09_38_select_gesamte_zeile DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_09_38_SELECT_GESAMTE_ZEILE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA connect TYPE /dmo/connection.

    SELECT *
       FROM /dmo/connection
       WHERE carrier_id = 'LH'
       INTO @connect.
       out->write( connect ).

    ENDSELECT.
IF sy-subrc <> 0.
out->write( 'Diesen datensatz gibt es nicht' ).
* ELSE.
* out->write( connect ).
ENDIF.

ENDMETHOD.
ENDCLASS.
