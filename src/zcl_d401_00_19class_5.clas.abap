CLASS zcl_d401_00_19class_5 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_d401_00_19class_5 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA lo_super TYPE REF TO lcl_super.
    DATA lo_sub1 TYPE REF TO lcl_sub1.
    DATA lo_sub2 TYPE REF TO lcl_sub2.

    DATA lt_collection TYPE TABLE OF REF TO lcl_super.
    lo_sub1 = NEW #(  ).
    APPEND lo_sub1  TO lt_collection.
    lo_sub1 = NEW #(  ).
    APPEND lo_sub1  TO lt_collection.
    lo_sub2 = NEW #(  ).
    APPEND lo_sub2  TO lt_collection.


    LOOP AT lt_collection INTO lo_super. "Up Cast
      lo_super->display_attributes( out = out  ). "Polymorphie

      CHECK lo_super IS INSTANCE OF lcl_sub2.
      lo_sub2 ?= lo_super.                            "Down Cast   Variante 1
      lo_sub2->get_info( out = out ).

      CHECK lo_super IS INSTANCE OF lcl_sub2.
      DATA(lo_sub2_1) = CAST lcl_sub2(  lo_super ).   "Down Cast   Variante 2
      lo_sub2->get_info( out = out ).



*      TRY.
*          lo_sub2 ?= lo_super.   "Down Cast
*        CATCH cx_root INTO DATA(lx_root).
*          out->write( lx_root->get_text(  ) ).
*      ENDTRY.



    ENDLOOP.











  ENDMETHOD.
ENDCLASS.
