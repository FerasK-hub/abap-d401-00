CLASS zcl_d401_00_15class_1 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D401_00_15CLASS_1 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    lcl_super=>gv_demo_static = 300.


    DATA(lo_sub_1) =  NEW lcl_sub1(
      demo_01    = 100
      demo_02    = 200
      mv_demo_03 = 300
    ).

    lo_sub_1->mv_demo_01 = '1000'.
    lo_sub_1->mv_demo_02 = '2000'.
    lo_sub_1->mv_demo_03 = '3000'.

    lo_sub_1->compute(
      EXPORTING
        iv_value1 = 100
        iv_value2 = lo_sub_1->mv_demo_02
      IMPORTING
        ev_result = DATA(lv_result)
    ).

    out->write( 'Result:' && lv_result ).
*
    lo_sub_1->get_description( out = out ).

  ENDMETHOD.
ENDCLASS.
