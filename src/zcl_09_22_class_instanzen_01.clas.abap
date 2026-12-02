CLASS zcl_09_22_class_instanzen_01 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_09_22_CLASS_INSTANZEN_01 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA connection TYPE REF TO lcl_connection.
  DATA connection2 TYPE REF TO lcl_connection.

  connection = new #(  ).

    connection->carrier_id = 'LH'.
    connection->connection_id = 0400.

  connection2 = NEW #(  ).

    connection->carrier_id = 'AA'.
    connection->connection_id = 0017.


  lcl_connection=>conn_counter = 1313.


  ENDMETHOD.
ENDCLASS.
