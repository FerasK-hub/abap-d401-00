CLASS zcl_d401_00_20flight DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES zif_00_display_partner.

  PROTECTED SECTION.
  PRIVATE SECTION.
  METHODS get_flights RETURNING VALUE(lt_table) TYPE string_table.
ENDCLASS.


CLASS zcl_d401_00_20flight IMPLEMENTATION.

  METHOD get_flights.

    APPEND 'Flight 1' TO lt_table.
    APPEND 'Flight 2' TO lt_table.

  ENDMETHOD.

  METHOD zif_00_display_partner~display_attributes.
    rt_result = get_flights(  ).
  ENDMETHOD.

ENDCLASS.
