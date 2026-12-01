CLASS zcl_d401_00_22agency DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.


CLASS zcl_d401_00_22agency IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    DATA lt_collection TYPE TABLE OF REF TO zif_00_display_partner.
    DATA lo_display_partner LIKE LINE OF lt_collection.
    lo_display_partner = NEW zcl_d401_00_20flight(  ).
    APPEND lo_display_partner TO lt_collection.

    lo_display_partner = NEW zcl_d401_00_20flight(  ).
    APPEND lo_display_partner TO lt_collection.

    lo_display_partner = NEW zcl_d401_00_21rental(  ).
    APPEND lo_display_partner TO lt_collection.

    lo_display_partner = NEW zcl_00_solution_u22(  ).
    APPEND lo_display_partner TO lt_collection.



    LOOP AT lt_collection INTO lo_display_partner.

     out->write( '------------------------------------' ).
     out->write( lo_display_partner->display_attributes(  ) ).   "Polymorphie


    ENDLOOP.




  ENDMETHOD.

ENDCLASS.
