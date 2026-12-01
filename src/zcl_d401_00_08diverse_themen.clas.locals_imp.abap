*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
CLASS lcl_demo DEFINITION CREATE PRIVATE.

  PUBLIC SECTION.
    CLASS-METHODS summe RETURNING VALUE(rv_result) TYPE i.
  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.

CLASS lcl_demo IMPLEMENTATION.

  METHOD summe.
    rv_result = 123 + 456.
  ENDMETHOD.

ENDCLASS.
