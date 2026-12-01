INTERFACE lif_demo_01.
  METHODS sum IMPORTING iv_value1        TYPE i
                        iv_value2        TYPE i
              RETURNING VALUE(rv_result) TYPE i.
  DATA mv_demo_01 TYPE i. .
  DATA mv_demo_02 TYPE i. .
ENDINTERFACE.




CLASS lcl_demo_01 DEFINITION..

  PUBLIC SECTION.
    INTERFACES lif_demo_01.
  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.

CLASS lcl_demo_01 IMPLEMENTATION.

  METHOD lif_demo_01~sum.
    rv_result = iv_value1  + iv_value2.
  ENDMETHOD.

ENDCLASS.
