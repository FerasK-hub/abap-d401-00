CLASS lcl_super DEFINITION ABSTRACT.

  PUBLIC SECTION.
      methods display_attributes IMPORTING out type ref to if_oo_adt_classrun_out.
  ENDCLASS.

CLASS lcl_super IMPLEMENTATION.

  METHOD display_attributes.
     out->write( '---------------------------------------'  ).
     out->write( 'Ausgabe: lcl_super Methode: display_attributes Logik 0'  ).
  ENDMETHOD.

ENDCLASS.

CLASS lcl_sub1 DEFINITION  INHERITING FROM lcl_super.

  PUBLIC SECTION.
      methods display_attributes REDEFINITION.
  ENDCLASS.

CLASS lcl_sub1 IMPLEMENTATION.

  METHOD display_attributes.
     out->write( '---------------------------------------'  ).
     super->display_attributes( out ).
     out->write( 'Ausgabe: lcl_sub1 Methode: display_attributes Logik 1'  ).
  ENDMETHOD.

ENDCLASS.


CLASS lcl_sub2 DEFINITION  INHERITING FROM lcl_super.

  PUBLIC SECTION.
   methods display_attributes REDEFINITION.
   METHODS get_info IMPORTING out type ref to if_oo_adt_classrun_out.

ENDCLASS.

CLASS lcl_sub2 IMPLEMENTATION.

  METHOD display_attributes.
     out->write( '---------------------------------------'  ).
     super->display_attributes( out ).
     out->write( 'Ausgabe: lcl_sub2 Methode: display_attributes Logik 2'  ).
  ENDMETHOD.

  METHOD get_info.
      out->write( 'Ausgabe: lcl_sub2 Methode: get_info'  ).
  ENDMETHOD.

ENDCLASS.



