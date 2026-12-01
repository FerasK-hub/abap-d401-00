INTERFACE zif_00_display_partner PUBLIC .
  METHODS display_attributes RETURNING VALUE(rt_result) TYPE string_table.
  TYPES tt_demo_01 TYPE TABLE OF string.
  CONSTANTS gc_demo_01 TYPE string VALUE '12345'.
  EVENTS object_created.
  DATA mv_demo_01 TYPE string.
  CLASS-DATA gv_demo_01 TYPE string.
*  CLASS-METHODS demo_01.
ENDINTERFACE.
