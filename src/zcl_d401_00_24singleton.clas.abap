CLASS zcl_d401_00_24singleton DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.

CLASS zcl_d401_00_24singleton IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    DATA(lo_demo_01) = lcl_demo_01=>get_instance(  ).
    DATA(lo_demo_02) = lcl_demo_01=>get_instance(  ).
    DATA(lo_demo_03) = lcl_demo_01=>get_instance(  ).


  ENDMETHOD.

ENDCLASS.
