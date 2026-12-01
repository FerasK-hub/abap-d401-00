CLASS zcl_d401_00_02abap_unit_tests DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D401_00_02ABAP_UNIT_TESTS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA(lo_compute) = NEW lcl_compute( ).
    lo_compute->summe(
      EXPORTING
        iv_value1 = 10
        iv_value2 = 20
      IMPORTING
        ex_result =  DATA(lv_result) ).

    out->write( `Result: ` && lv_result   ).


  ENDMETHOD.
ENDCLASS.
