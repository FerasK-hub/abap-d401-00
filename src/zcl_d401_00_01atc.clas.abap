CLASS zcl_d401_00_01atc DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D401_00_01ATC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


    DATA lv_text1 TYPE string.
    DATA lv_text2 TYPE string ##NEEDED ##NO_TEXT.
    DATA lv_text3 TYPE string.                              "#EC NEEDED

    SELECT FROM /dmo/connection               "#EC CI_ALL_FIELDS_NEEDED
    FIELDS * INTO TABLE @DATA(lt_connections).          "#EC CI_NOWHERE

    SELECT FROM /dmo/connection
        FIELDS * INTO TABLE @DATA(lt_connections1).

    out->write( 'Demo_01'(001) ).
    out->write( 'Demo_02' ).
    out->write( `Demo_03` ).



  ENDMETHOD.
ENDCLASS.
