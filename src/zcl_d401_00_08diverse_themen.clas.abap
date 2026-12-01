CLASS zcl_d401_00_08diverse_themen DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_d401_00_08diverse_themen IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA ls_/lrn/s4d430_ind TYPE /lrn/s4d430_ind.

    ls_/lrn/s4d430_ind-id = '0001'.
    ls_/lrn/s4d430_ind-description = 'Airline'.
    INSERT INTO /lrn/s4d430_ind VALUES @ls_/lrn/s4d430_ind.

    RETURN.

    DATA lv_demo_01 TYPE i VALUE 100.
    DATA lv_demo_02 TYPE i VALUE 200.
    DATA lv_demo_03 TYPE string.
*    DATA lv_demo_04 TYPE any.


    FIELD-SYMBOLS <lv_demo_01> TYPE any.

    ASSIGN lv_demo_01 TO <lv_demo_01>.
    <lv_demo_01> = 300.

    CLEAR <lv_demo_01>.


    UNASSIGN <lv_demo_01>.

    ASSIGN lv_demo_03 TO <lv_demo_01>.
    <lv_demo_01> = 'AAAA'.


    SELECT FROM /dmo/connection FIELDS * INTO TABLE @DATA(lt_result).



*    SELECT FROM /dmo/connection FIELDS * INTO TABLE @DATA(lt_result).
*
*    LOOP AT lt_result INTO DATA(ls_result).
*      ls_result-carrier_id = 'DDD'.
*      MODIFY lt_result FROM ls_result.
*
*    ENDLOOP.
*
*    FIELD-SYMBOLS <demo> LIKE LINE OF lt_result.
*    FIELD-SYMBOLS <demo_2> TYPE ANY TABLE.
*    LOOP AT lt_result ASSIGNING <demo>.
*
*      <demo>-carrier_id = 'DDD'.
*    ENDLOOP.













*    DATA(lv_result) = substring( val = 'ABCDEF' off = 0  len = 2 ).
*
*    out->write( lv_result ).
*
*
*    SELECT SINGLE FROM /lrn/carrier FIELDS substring( 'ABCDEF' ,1,2   ) AS col1, left( 'ABCDEF',2 ) AS col2
*        INTO @DATA(ls_result).
*
*    out->write( ls_result ).
*
*    RETURN.


*****************************************************************
*    SELECT FROM /dmo/connection FIELDS * INTO TABLE @DATA(lt_result).
*
*
*
*
******************************************************************
*    DATA lv_demo_01 TYPE string.
*    DATA lv_demo_02 TYPE string.
*    lv_demo_01 = '123456789ABCD12345'.     "OFF = 5 LEN = 4 SUB = '23' OCC = -2
*
*    lv_demo_02 = lv_demo_01+3(4).
*
*    out->write( lv_demo_02 ).
*
*    DATA(lv_result)  = lcl_demo=>summe( ).
*
*
*
*    SELECT  FROM /lrn/connection FIELDS  carrier_id, connection_id  ,`Banane ` AS col1,
*                        'Birne' AS col2, @lv_demo_01 AS demo_01, @lv_result AS result
**                         @lcl_demo=>summe( @col1, @col2 ) as col5
*         INTO TABLE  @DATA(ls_result).
*
*
*
*    out->write( ls_result ).







  ENDMETHOD.
ENDCLASS.
