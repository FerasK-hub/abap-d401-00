CLASS ltcl_find_flights DEFINITION FINAL FOR TESTING
  DURATION MEDIUM
  RISK LEVEL HARMLESS.

  PRIVATE SECTION.
    METHODS:
      test_find_cargo_flight FOR TESTING RAISING cx_static_check.
    CLASS-DATA the_carrier TYPE REF TO lcl_carrier.
    CLASS-DATA some_flight_data TYPE /lrn/cargoflight.
    CLASS-METHODS class_setup.
    METHODS demo_01.

ENDCLASS.


CLASS ltcl_find_flights IMPLEMENTATION.

  METHOD test_find_cargo_flight.

    the_carrier->find_cargo_flight(
      EXPORTING
        i_airport_from_id = some_flight_data-airport_from_id
        i_airport_to_id   = some_flight_data-airport_to_id
        i_from_date       = some_flight_data-flight_date
        i_cargo           = 1
      IMPORTING
        e_flight          = DATA(flight)
        e_days_later      = DATA(days_later) ).


    cl_abap_unit_assert=>assert_bound(
      EXPORTING
        act              = flight
        msg              = 'Die Methode: find_cargo_flight gibt kein Ergebnis zurück!' ).


    cl_abap_unit_assert=>assert_equals(
      EXPORTING
        act                  = days_later
        exp                  = 0
        msg                  = 'Die Methode: find_cargo_flight gibt falsches Ergebnis zurück!' ).

*    cl_abap_unit_assert=>fail( 'Implement your first test here' ).
  ENDMETHOD.

  METHOD class_setup.
    SELECT SINGLE FROM /lrn/cargoflight
         FIELDS  carrier_id, connection_id, flight_date,
               airport_from_id, airport_to_id
          INTO CORRESPONDING FIELDS OF @some_flight_data.

    IF sy-subrc <> 0.
      cl_abap_unit_assert=>fail(
        msg    = 'Keine Daten in der Tabelle:/lrn/cargoflight!' ).
    ENDIF.
    TRY.
        the_carrier = lcl_carrier=>get_instance( i_carrier_id = some_flight_data-carrier_id ).
      CATCH cx_abap_invalid_value.
        cl_abap_unit_assert=>fail(
          msg    = 'Klasse konnte nicht instanziiert werden!' ).
      CATCH cx_abap_auth_check_exception.
        cl_abap_unit_assert=>fail( |No Authorization to display Carrier { some_flight_data-carrier_id }| ).
      CATCH cx_root.
        cl_abap_unit_assert=>fail( |Testclass error!| ).
    ENDTRY.


  ENDMETHOD.

  METHOD demo_01.

  ENDMETHOD.

ENDCLASS.


CLASS lcl_demo DEFINITION CREATE PRIVATE.

  PUBLIC SECTION.
  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.

CLASS lcl_demo IMPLEMENTATION.

ENDCLASS.


