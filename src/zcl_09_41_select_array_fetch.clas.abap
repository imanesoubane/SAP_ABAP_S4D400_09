CLASS zcl_09_41_select_array_fetch DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_09_41_SELECT_ARRAY_FETCH IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA connect TYPE /dmo/connection.
    DATA t_connect TYPE TABLE OF /dmo/connection.

    SELECT *
       FROM /dmo/connection
       WHERE carrier_id = 'LH'
       INTO TABLE @t_connect.

*    ENDSELECT.
IF sy-subrc <> 0.
out->write( 'Diesen datensatz gibt es nicht' ).
*ELSE.
*out->write( t_connect ).
ENDIF.

LOOP AT t_connect INTO connect.
    out->write( connect ).
ENDLOOP.

ENDMETHOD.
ENDCLASS.
