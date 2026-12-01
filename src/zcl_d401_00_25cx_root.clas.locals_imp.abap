CLASS lcl_compute DEFINITION.

  PUBLIC SECTION.
    METHODS division IMPORTING iv_value1        TYPE i
                               iv_value2        TYPE i
                     RETURNING VALUE(rv_result) TYPE i
                     RAISING   cx_root .

  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.

CLASS lcl_compute IMPLEMENTATION.

  METHOD division.
    rv_result = iv_value1 / iv_value2.
  ENDMETHOD.

ENDCLASS.
