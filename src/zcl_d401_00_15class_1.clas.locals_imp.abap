CLASS lcl_super DEFINITION ABSTRACT.

  PUBLIC SECTION.
    CLASS-METHODS class_constructor.

    DATA mv_demo_01 TYPE i.
    DATA mv_demo_02 TYPE i.
    CLASS-DATA gv_demo_static TYPE i VALUE 1000.
    METHODS constructor
      IMPORTING
        demo_01 TYPE i
        demo_02 TYPE i.
    METHODS get_description IMPORTING out              TYPE REF TO if_oo_adt_classrun_out
                            RETURNING VALUE(rv_result) TYPE string.

    METHODS compute IMPORTING iv_value1 TYPE i
                              iv_value2 TYPE i
                    EXPORTING ev_result TYPE i.


  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.

CLASS lcl_super IMPLEMENTATION.

  METHOD class_constructor.
    DATA a.
    a = a.
  ENDMETHOD.

  METHOD constructor.

    me->mv_demo_01 = demo_01.
    me->mv_demo_02 = demo_02.

  ENDMETHOD.

  METHOD get_description.
    out->write( 'Implementierung: lcl_super-> get_description ' ).
  ENDMETHOD.

  METHOD compute.
    ev_result = iv_value1 + iv_value2.
  ENDMETHOD.

ENDCLASS.

CLASS lcl_sub1 DEFINITION INHERITING FROM lcl_super.

  PUBLIC SECTION.
    CLASS-METHODS class_constructor.
    DATA mv_demo_03 TYPE i.
    METHODS get_description REDEFINITION.
    METHODS constructor
      IMPORTING
        demo_01    TYPE i
        demo_02    TYPE i
        mv_demo_03 TYPE i.
  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.

CLASS lcl_sub1 IMPLEMENTATION.

  METHOD constructor.
*    mv_demo_01 = 122.  "Fehler
    super->constructor( demo_01 = demo_01 demo_02 = demo_02 ).

    me->mv_demo_03 = mv_demo_03.

  ENDMETHOD.

  METHOD get_description.
    super->get_description( out ).
    out->write( 'Implementierung: lcl_sub1-> get_description ' ).
  ENDMETHOD.

  METHOD class_constructor.
    DATA a.
    a = a.

  ENDMETHOD.

ENDCLASS.


CLASS lcl_demo_01 DEFINITION.

  PUBLIC SECTION.

  PROTECTED SECTION.
  PRIVATE SECTION.
    DATA a.
ENDCLASS.


CLASS lcl_demo_02 DEFINITION INHERITING FROM lcl_demo_01.

  PUBLIC SECTION.
    DATA a.
  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.






