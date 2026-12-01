CLASS zcl_d401_00_03types DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D401_00_03TYPES IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA lv_connection TYPE n LENGTH 4 VALUE 'A400'.


    SELECT SINGLE FROM /dmo/connection FIELDS *
        WHERE carrier_id = 'LH'  AND  connection_id = @lv_connection
           INTO @DATA(ls_result).
    IF sy-subrc = 0.
      out->write( ls_result ).

    ELSE.
      out->write( 'Datensatz wurde nicht gefunden!' ).

    ENDIF.

***********************************************
    DATA var_date TYPE d.
    DATA var_string TYPE string.
    var_string = 'ABCDEFGH'.

    var_date = var_string.

    IF var_date = var_string.

      out->write( 'True-1 '  ).

    ENDIF.

    DATA lv_demo_01 TYPE c LENGTH 10 VALUE '123ABC'.
    DATA lv_demo_02 TYPE string VALUE '123ABC'.

    IF lv_demo_01 = lv_demo_02.
      out->write( 'True-2 '  ).

    ENDIF.
************************************

    DATA(lv_demo_03) = 10 ** 10.    "-> F
    DATA(lv_demo_03_1) = 10 * 10.   "-> I






************************************************
    DATA var_dec TYPE p DECIMALS 2.

    DATA(result1) = 5 * var_dec.

**************************************

    TYPES ty_demo_01 TYPE c LENGTH 10.

    DATA(lv_demo_04) = CONV string( 1234  ).
    DATA(lv_demo_05) = CONV ty_demo_01( 1234  ).
    DATA(lv_demo_06) = CONV z00_type_c_10( 1234  ).





  ENDMETHOD.
ENDCLASS.
