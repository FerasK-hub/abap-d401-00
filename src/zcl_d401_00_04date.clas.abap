CLASS zcl_d401_00_04date DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D401_00_04DATE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


    DATA gv_demo_01 TYPE d.

    gv_demo_01 = cl_abap_context_info=>get_system_date( ).

    gv_demo_01 += 1.

    out->write( gv_demo_01 ).
    out->write( gv_demo_01+4(2) ).
    out->write( gv_demo_01+0(4) ).
    out->write( gv_demo_01+6(2) ).

*********************************************************
    DATA(utc_current) = utclong_current(  ).

    out->write( utc_current ).

    TRY.
        CONVERT UTCLONG utc_current TIME ZONE
*            cl_abap_context_info=>get_user_time_zone( )
*             'UTC-6'
               'CET'
               INTO DATE DATA(lv_date)
                    TIME DATA(lv_time).
      CATCH cx_abap_context_info_error.
        "handle exception
    ENDTRY.

    out->write( lv_date ).
    out->write( lv_time ).





  ENDMETHOD.
ENDCLASS.
