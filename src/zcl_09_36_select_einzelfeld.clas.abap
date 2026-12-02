CLASS zcl_09_36_select_einzelfeld DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_09_36_SELECT_EINZELFELD IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA airport_from_id TYPE /dmo/airport_from_id.
    DATA airport_to_id TYPE /dmo/airport_to_id.

    SELECT SINGLE
       FROM /dmo/connection
       FIELDS airport_from_id, airport_to_id
       WHERE carrier_id = 'BB'
       AND connection_id = '0815'
       INTO ( @airport_from_id, @airport_to_id ).

IF sy-subrc <> 0.
out->write( 'Diesen datensatz gibt es null' ).
ELSE.
out->write( airport_from_id && | | && airport_to_id ).
ENDIF.
  ENDMETHOD.
ENDCLASS.
