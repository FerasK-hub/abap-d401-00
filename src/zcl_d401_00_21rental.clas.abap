CLASS zcl_d401_00_21rental DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES zif_00_display_partner.

  PROTECTED SECTION.
  PRIVATE SECTION.
  METHODS get_rental RETURNING VALUE(lt_table) TYPE string_table.
ENDCLASS.


CLASS zcl_d401_00_21rental IMPLEMENTATION.

  METHOD get_rental.

    APPEND 'Vehicle 1' TO lt_table.
    APPEND 'Vehicle 2' TO lt_table.

  ENDMETHOD.

  METHOD zif_00_display_partner~display_attributes.
          rt_result = get_rental(  ).
  ENDMETHOD.

ENDCLASS.
