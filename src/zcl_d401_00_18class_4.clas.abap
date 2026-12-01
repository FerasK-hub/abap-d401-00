CLASS zcl_d401_00_18class_4 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_d401_00_18class_4 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA lo_super TYPE REF TO lcl_super.
    DATA lo_sub1 TYPE REF TO lcl_sub1.
    DATA lo_sub11 TYPE REF TO lcl_sub1.

    lo_sub1 = NEW #(  ).


    out->write( lo_sub1->a ).
    out->write( lo_sub1->b ).
    out->write( lo_sub1->c ).
    out->write( lo_sub1->d ).
    out->write( '---------------------------------------' ).
    lo_super = lo_sub1.  "Up Cast

    out->write( lo_super->a ).
    out->write( lo_super->b ).
    out->write( lo_super->c ).
    out->write( '---------------------------------------' ).
    ...
    IF lo_super IS INSTANCE OF lcl_sub1.
      lo_sub11 ?= lo_super.                    "Down Cast  Version 1
    ENDIF.

    IF lo_super IS INSTANCE OF lcl_sub1.
      lo_sub11 =  CAST lcl_sub1( lo_super ).   "Down Cast  Version 2
    ENDIF.


    TRY.
        lo_sub11 ?= lo_super.                    "Down Cast  Version 3
      CATCH cx_root INTO DATA(lx_root).
        out->write( lx_root->get_text(  ) ).
    ENDTRY.

       out->write( lo_sub11->a ).
       out->write( lo_sub11->b ).
       out->write( lo_sub11->c ).
       out->write( lo_sub11->d ).





  ENDMETHOD.
ENDCLASS.
