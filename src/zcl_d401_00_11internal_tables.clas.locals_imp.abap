*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
CLASS lcl_demo DEFINITION CREATE PRIVATE.

  PUBLIC SECTION.
    CLASS-METHODS sum IMPORTING iv_value1        TYPE i
                      RETURNING VALUE(rv_result) TYPE i.

  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.

CLASS lcl_demo IMPLEMENTATION.

  METHOD sum.
    rv_result = iv_value1 + cl_abap_random_int=>create( )->get_next( ).
  ENDMETHOD.

ENDCLASS.
