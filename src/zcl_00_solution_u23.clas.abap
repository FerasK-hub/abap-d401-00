CLASS zcl_00_solution_u23 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
    INTERFACES zif_00_display_partner.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_00_SOLUTION_U23 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*    CONSTANTS c_carrier_id TYPE /dmo/carrier_id VALUE 'UA'.
    CONSTANTS c_carrier_id TYPE /dmo/carrier_id VALUE 'LH'.

    TRY.
        DATA(carrier) = lcl_carrier=>get_instance( i_carrier_id = c_carrier_id ).
        DATA(carrier1) = lcl_carrier=>get_instance( i_carrier_id = c_carrier_id ).


        out->write( name = `Carrier Overview`
                    data = carrier->get_output(  ) ).
      CATCH cx_abap_invalid_value.
        out->write( |Carrier { c_carrier_id } does not exist| ).
      CATCH cx_abap_auth_check_exception.
        out->write( |No Authorization to display Carrier { c_carrier_id }| ).

    ENDTRY.

    IF carrier IS BOUND.
      out->write(  `--------------------------------------------------` ).

      "Find a passenger flight from Frankfurt to New York
      "starting as soon as possible
      "with at least 5 free seats
      DATA(today) = cl_abap_context_info=>get_system_date( ).

      carrier->find_passenger_flight(
         EXPORTING
           i_airport_from_id = 'FRA'
           i_airport_to_id   = 'JFK'
           i_from_date       = today
           i_seats           = 5
         IMPORTING
           e_flight =     DATA(pass_flight)
           e_days_later = DATA(days_later)
               ).

      IF pass_flight IS BOUND.
*        out->write( name = |Found a suitable passenger flight in { days_later } days:|
*                    data = pass_flight->get_description( ) ).
        out->write( name = |Found a suitable passenger flight in { days_later } days:|
*                  data = pass_flight->lif_output~get_output(  ) ).
                    data = pass_flight->get_output(  ) ).


      ELSE.
        out->write( data = `No passenger flight found` ).
      ENDIF.

      out->write(  `--------------------------------------------------` ).

      "Find a cargo flight from Frankfurt to New York
      "starting as soon as possible
      "with at least 1200 KG free capacity
      carrier->find_cargo_flight(
         EXPORTING
           i_airport_from_id = 'FRA'
           i_airport_to_id   = 'JFK'
           i_from_date       = today
           i_cargo           = 1200
         IMPORTING
           e_flight =     DATA(cargo_flight)
           e_days_later = DATA(days_later2)
               ).

      IF cargo_flight IS BOUND.
        out->write( name = |Found a suitable cargo flight in { days_later2 } days:|
                    data = cargo_flight->lif_output~get_output(  ) ).
*                    data = cargo_flight->get_output(  ) ).
      ELSE.
        out->write( data = `No cargo flight found` ).
      ENDIF.

    ENDIF.

  ENDMETHOD.


  METHOD zif_00_display_partner~display_attributes.

    CONSTANTS c_carrier_id TYPE /dmo/carrier_id VALUE 'LH'.

    TRY.
        DATA(carrier) = lcl_carrier=>get_instance( i_carrier_id = c_carrier_id ).
        APPEND `Carrier Overview` TO rt_result.
        APPEND  LINES OF carrier->get_output(  ) TO rt_result .
      CATCH cx_root.

    ENDTRY.

    IF carrier IS BOUND.
      APPEND  `--------------------------------------------------` TO rt_result.

      "Find a passenger flight from Frankfurt to New York
      "starting as soon as possible
      "with at least 5 free seats
      DATA(today) = cl_abap_context_info=>get_system_date( ).

      carrier->find_passenger_flight(
         EXPORTING
           i_airport_from_id = 'FRA'
           i_airport_to_id   = 'JFK'
           i_from_date       = today
           i_seats           = 5
         IMPORTING
           e_flight =     DATA(pass_flight)
           e_days_later = DATA(days_later)
               ).

      IF pass_flight IS BOUND.
*        out->write( name = |Found a suitable passenger flight in { days_later } days:|
*                    data = pass_flight->get_description( ) ).
        APPEND |Found a suitable passenger flight in { days_later } days:| TO rt_result.

        APPEND LINES OF pass_flight->get_output(  ) TO rt_result.
      ELSE.
        APPEND `No passenger flight found` TO rt_result.
      ENDIF.

      APPEND  `--------------------------------------------------` TO rt_result.

      "Find a cargo flight from Frankfurt to New York
      "starting as soon as possible
      "with at least 1200 KG free capacity
      carrier->find_cargo_flight(
         EXPORTING
           i_airport_from_id = 'FRA'
           i_airport_to_id   = 'JFK'
           i_from_date       = today
           i_cargo           = 1200
         IMPORTING
           e_flight =     DATA(cargo_flight)
           e_days_later = DATA(days_later2)
               ).

      IF cargo_flight IS BOUND.
        APPEND |Found a suitable cargo flight in { days_later2 } days:| TO rt_result.
        APPEND LINES OF cargo_flight->get_output(  ) TO rt_result.
      ELSE.
        APPEND `No cargo flight found` TO rt_result.
      ENDIF.

    ENDIF.


  ENDMETHOD.
ENDCLASS.
