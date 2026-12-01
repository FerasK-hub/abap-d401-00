CLASS lcl_demo_01 DEFINITION CREATE PRIVATE FINAL.

  PUBLIC SECTION.
    CLASS-METHODS get_instance RETURNING VALUE(ro_instance) TYPE REF TO lcl_demo_01.
  PROTECTED SECTION.
  PRIVATE SECTION.
    CLASS-DATA gv_instance TYPE REF TO lcl_demo_01.
ENDCLASS.

CLASS lcl_demo_01 IMPLEMENTATION.

  METHOD get_instance.
    IF gv_instance IS INITIAL.
      gv_instance = NEW #(  ).
    ENDIF.
    ro_instance = gv_instance.

  ENDMETHOD.

ENDCLASS.
