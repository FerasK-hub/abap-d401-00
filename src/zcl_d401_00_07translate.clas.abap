CLASS zcl_d401_00_07translate DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D401_00_07TRANSLATE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA lv_demo_01 TYPE string.
    DATA lv_demo_02 TYPE string.
    DATA lv_demo_03 TYPE string.
    DATA lv_demo_04 TYPE string.

    lv_demo_01 = 'Ausgabe-1'(001).
    lv_demo_02 = 'Ausgabe-2'(002).
    lv_demo_03 = text-003.
    lv_demo_04 = 'Ausgabe-4'(AAA).

    out->write( lv_demo_01 ).
    out->write( lv_demo_02 ).
    out->write( lv_demo_03 ).
    out->write( lv_demo_04 ).




  ENDMETHOD.
ENDCLASS.
