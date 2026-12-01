CLASS zcl_d401_00_25cx_root DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.

CLASS zcl_d401_00_25cx_root IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    DATA(lo_compute) = NEW lcl_compute(  ).

    DATA lv_demo_01 TYPE i VALUE 0.

    TRY.

        DATA(lv_result) = lo_compute->division(
                            iv_value1 = 100
                            iv_value2 = lv_demo_01
                          ).
      CATCH cx_sy_zerodivide INTO DATA(lx_CX_SY_ZERODIVIDE).
        out->write( lx_cx_sy_zerodivide->get_text(  ) ).
        lv_demo_01 = 50.
        RETRY.

      CATCH cx_root INTO DATA(lx_root).
        out->write( lx_root->get_text(  ) ).
    ENDTRY.

    out->write( `Result: ` && lv_result ).

  ENDMETHOD.

ENDCLASS.
