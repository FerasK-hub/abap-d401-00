CLASS zcl_d401_00_17class_3 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D401_00_17CLASS_3 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


    DATA lo_demo_01 TYPE REF TO lcl_demo_01.

    lo_demo_01 =  NEW #(  ).

    DATA(lv_result) = lo_demo_01->lif_demo_01~sum(
                        iv_value1 = 100
                        iv_value2 = 200
                      ).

    out->write( `Result: ` && lv_result ).




  ENDMETHOD.
ENDCLASS.
