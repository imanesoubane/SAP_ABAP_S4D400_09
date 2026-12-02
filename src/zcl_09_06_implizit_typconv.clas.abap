CLASS zcl_09_06_implizit_typconv DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_09_06_IMPLIZIT_TYPCONV IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA: my_int TYPE i,
        my_result TYPE p LENGTH 8 DECIMALS 2,
        my_char10 TYPE c LENGTH 11 VALUE 'Imane',
        my_char4 TYPE c LENGTH 4 VALUE 'Soubane',
        my_string TYPE string.

*  Implizit TYPE CONVERTIERUNG

my_int = '1234'.   "c->1
my_result = '-2312.15'.   "c->p
my_char4 = my_char10.   "c-> c potenziel
my_string = 'Hallo'.

* out->write( my_int ).
* out->write( my_result ).
* out->write( my_char4 ).
* out->write( my_string ).

CLEAR: my_int,
       my_result,
       my_char4.
* inline declaration

DATA: my_var1 TYPE string,
      my_var2 TYPE i,
      my_var3 TYPE i,
      my_var4 TYPE i.

    my_var1 = 'Hello world'.
    my_var2 = '17'.
    my_var3 = my_var2.
    my_var4 = my_var2 + my_var3.

    out->write( my_var1 && | | && my_var2 && | | && my_var3 && | | && my_var4 ).

    DATA(my_var5) = 'Hallo Imane'.
    DATA(my_var6) = 19.
    DATA(my_var7) = my_var3.
    DATA(my_var8) = my_var6 + my_var7.

    out->write( my_var5 && | | && my_var6 && | | && my_var7 && | | && my_var8 ).


  ENDMETHOD.
ENDCLASS.
