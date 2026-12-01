CLASS zcl_d401_00_12field_symbols DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D401_00_12FIELD_SYMBOLS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA(flights) = NEW lcl_demo(  ).

    flights->use_work_area(   ).
    flights->use_field_symbol(   ).
    out->write( `Done` ).


  ENDMETHOD.
ENDCLASS.
