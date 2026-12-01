*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
CLASS lcl_compute DEFINITION CREATE PUBLIC.

  PUBLIC SECTION.
    METHODS summe IMPORTING iv_value1 TYPE i
                            iv_value2 TYPE i
                  EXPORTING ex_result TYPE i.
  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.

CLASS lcl_compute IMPLEMENTATION.

  METHOD summe.
    ex_result = iv_value1 + iv_value2." + 1.
  ENDMETHOD.

ENDCLASS.
