

INTERFACE lif_output.
  TYPES t_output TYPE string.
  TYPES tt_output TYPE STANDARD TABLE OF t_output
                  WITH NON-UNIQUE DEFAULT KEY.
  METHODS get_output RETURNING VALUE(r_result) TYPE tt_output.

ENDINTERFACE.




"! Abstrakte Klasse für die Klassen lcl_passenger_flight und lcl_cargo_flight<br/>
"! {@link .lcl_passenger_flight} und <br/>
"! {@link .lcl_cargo_flight} <br/>
"! <p></p>
"! Jede Instanz wird durch folgende Attribute eindeutig identifiziert: <br/>
"! {@link .lcl_flight.data:carrier_id},
"! {@link .lcl_flight.data:connection_id},
"! {@link .lcl_flight.data:flight_date}
CLASS lcl_flight DEFINITION ABSTRACT.

  PUBLIC SECTION.
    INTERFACES lif_output.
    ALIASES get_output FOR lif_output~get_output.
    TYPES tab TYPE STANDARD TABLE OF REF TO lcl_flight WITH DEFAULT KEY.
    TYPES: BEGIN OF st_connection_details,
             airport_from_id TYPE /dmo/airport_from_id,
             airport_to_id   TYPE /dmo/airport_to_id,
             departure_time  TYPE /dmo/flight_departure_time,
             arrival_time    TYPE /dmo/flight_departure_time,
             duration        TYPE i,
           END OF st_connection_details.
    "! Fluggesellschaft
    DATA carrier_id    TYPE /dmo/carrier_id       READ-ONLY.
    "! Flugverbindung
    DATA connection_id TYPE /dmo/connection_id    READ-ONLY.
    "! Flugdatum
    DATA flight_date   TYPE /dmo/flight_date      READ-ONLY.

    "! Demo_01
    "! @parameter i_carrier_id |   CarreirId
    "! @parameter i_connection_id | ConnectionId
    "! @parameter i_flight_date | Flight Date
    METHODS
             constructor
      IMPORTING
        i_carrier_id    TYPE /dmo/carrier_id
        i_connection_id TYPE /dmo/connection_id
        i_flight_date   TYPE /dmo/flight_date.

      METHODS get_connection_details
        RETURNING
          VALUE(r_result) TYPE st_connection_details.
  PROTECTED SECTION.
    DATA planetype TYPE /dmo/plane_type_id.
*    CLASS-DATA currency TYPE /dmo/currency_code VALUE 'USD'.

    DATA connection_details TYPE st_connection_details.

    "! <h2>Demo 1 </h2>
    "!  Text-1
    "! <p>Text-2</p>
    "! @parameter r_result | Result Table
    METHODS get_description RETURNING VALUE(r_result) TYPE string_table.
  PRIVATE SECTION.

ENDCLASS.

CLASS lcl_flight IMPLEMENTATION.

  METHOD constructor.

    me->carrier_id = i_carrier_id.
    me->connection_id = i_connection_id.
    me->flight_date = i_flight_date.

  ENDMETHOD.

  METHOD get_description.


    DATA txt TYPE string.

    txt = 'Flight &carrier_id& &connection_id& on &flight_date& from &from& to &to&'(005).
    txt = replace( val = txt sub = '&carrier_id&' with =  carrier_id ).
    txt = replace( val = txt sub = '&connection_id&' with =  connection_id ).
    txt = replace( val = txt sub = '&flight_date&' with =  |{ flight_date  DATE = USER }| ).
    txt = replace( val = txt sub = '&from&' with = connection_details-airport_from_id  ).
    txt = replace( val = txt sub = '&to&' with = connection_details-airport_to_id ).

    APPEND txt TO r_result.


    APPEND |Planetype:      { planetype  } | TO r_result.


  ENDMETHOD.

  METHOD get_connection_details.
    r_result = me->connection_details.
  ENDMETHOD.

  METHOD lif_output~get_output.
    r_result = get_description(  ).
  ENDMETHOD.

ENDCLASS.


CLASS lcl_passenger_flight DEFINITION INHERITING FROM lcl_flight.

  PUBLIC SECTION.





    METHODS constructor
      IMPORTING
        i_carrier_id    TYPE /dmo/carrier_id
        i_connection_id TYPE /dmo/connection_id
        i_flight_date   TYPE /dmo/flight_date
        out             TYPE REF TO if_oo_adt_classrun_out OPTIONAL .



    TYPES
      tt_flights TYPE STANDARD TABLE OF REF TO lcl_passenger_flight WITH DEFAULT KEY.



    METHODS
      get_free_seats
        RETURNING
          VALUE(r_result) TYPE i.



    CLASS-METHODS class_constructor.
    CLASS-METHODS
      get_flights_by_carrier
        IMPORTING
          i_carrier_id    TYPE /dmo/carrier_id
          out             TYPE REF TO if_oo_adt_classrun_out OPTIONAL
        RETURNING
          VALUE(r_result) TYPE tt_flights.




  PROTECTED SECTION.
    METHODS get_description REDEFINITION.

  PRIVATE SECTION.



    DATA seats_max  TYPE /dmo/plane_seats_max.
    DATA seats_occ  TYPE /dmo/plane_seats_occupied.
    DATA seats_free TYPE i.

    DATA price TYPE /dmo/flight_price.
    CLASS-DATA currency TYPE /dmo/currency_code VALUE 'EUR'.


    TYPES: BEGIN OF st_flights_buffer,
             carrier_id     TYPE /dmo/carrier_id,
             connection_id  TYPE  /dmo/connection_id,
             flight_date    TYPE /dmo/flight_date,
             price          TYPE /dmo/flight_price,
             currency_code  TYPE /dmo/currency_code,
             plane_type_id  TYPE /dmo/plane_type_id,
             seats_max      TYPE /dmo/plane_seats_max,
             seats_occupied TYPE /dmo/plane_seats_occupied,
             seats_free     TYPE i,
           END OF st_flights_buffer.
*    CLASS-DATA flight_buffer TYPE TABLE OF st_flights_buffer.
    CLASS-DATA flight_buffer TYPE HASHED TABLE OF st_flights_buffer
            WITH UNIQUE KEY carrier_id connection_id flight_date
            WITH NON-UNIQUE SORTED KEY sk_carrier COMPONENTS carrier_id   .



*   class-data flight_buffer type table of /lrn/passflight.

    TYPES : BEGIN OF st_connections_buffer,
              carrier_id      TYPE  /dmo/carrier_id,
              connection_id   TYPE  /dmo/connection_id,
              airport_from_id TYPE  /dmo/airport_from_id,
              airport_to_id   TYPE  /dmo/airport_to_id,
              departure_time  TYPE  /dmo/flight_departure_time,
              arrival_time    TYPE  /dmo/flight_arrival_time,
              timzone_from    TYPE timezone,
              timzone_to      TYPE timezone,
              duration        TYPE i,
            END OF st_connections_buffer.
*    CLASS-DATA connections_buffer TYPE TABLE OF st_connections_buffer.
    CLASS-DATA connections_buffer TYPE HASHED TABLE OF st_connections_buffer
              WITH UNIQUE KEY carrier_id connection_id.

ENDCLASS.

CLASS lcl_passenger_flight IMPLEMENTATION.

  METHOD class_constructor.


    DATA(today) = cl_abap_context_info=>get_system_date( ).


    SELECT FROM /lrn/connection
             LEFT OUTER JOIN    /lrn/airport AS a
             ON /lrn/connection~airport_from_id = a~airport_id
             LEFT OUTER JOIN   /lrn/airport AS b
             ON /lrn/connection~airport_to_id = b~airport_id
         FIELDS
           carrier_id,
           connection_id,
           airport_from_id,
           airport_to_id,
           departure_time,
           arrival_time,
           a~timzone AS timzone_from,
           b~timzone AS timzone_to,
                 div(
                      tstmp_seconds_between( tstmp1 = dats_tims_to_tstmp( date = @today, time = departure_time, tzone = a~timzone ),
                                             tstmp2 = dats_tims_to_tstmp( date = @today, time = arrival_time, tzone = b~timzone )
                                            )
               , 60 )
           INTO TABLE @connections_buffer.



*    LOOP AT connections_buffer INTO DATA(connection).
*      CONVERT DATE today TIME connection-departure_time
*       TIME ZONE connection-timzone_from
*        INTO UTCLONG  DATA(departure_utclong).
*
*      CONVERT DATE today TIME connection-arrival_time
*       TIME ZONE connection-timzone_to
*        INTO UTCLONG  DATA(arrival_utclong).
*
*
*      IF arrival_utclong < departure_utclong.
*        arrival_utclong = utclong_add(
*                            val     = arrival_utclong
*                            days    = 1 ).
*      ENDIF.
*
**      DATA(result) = utclong_diff( high =  arrival_utclong low  = departure_utclong ) / 60.
*      connection-duration = utclong_diff( high =  arrival_utclong low  = departure_utclong ) / 60.
*
*
*      MODIFY connections_buffer FROM connection TRANSPORTING duration .
*    ENDLOOP.

  ENDMETHOD.

  METHOD get_flights_by_carrier.

    IF NOT line_exists(  flight_buffer[ KEY sk_carrier  carrier_id = i_carrier_id   ] ).
      SELECT FROM /lrn/passflight
          FIELDS
              carrier_id,
              connection_id,
              flight_date,  "currency_conversion( amount => amount, source_currency => source_currency, target_currency => target_currency, exchange_rate_date => exchange_rate_date )
              currency_conversion( amount = price,
                                   source_currency = currency_code,
                                   target_currency = @currency,
                                   exchange_rate_date = flight_date,
                                   on_error = @sql_currency_conversion=>c_on_error-set_to_null
                                  )
              AS price,
              currency_code,
              plane_type_id,
              seats_max,
              seats_occupied,
              seats_max - seats_occupied AS seats_free
        WHERE carrier_id = @i_carrier_id
*     ORDER BY flight_date
      APPENDING TABLE @flight_buffer.
*      SORT flight_buffer BY carrier_id connection_id flight_date.
*      DELETE ADJACENT DUPLICATES FROM flight_buffer COMPARING
*                   carrier_id connection_id flight_date.
    ENDIF.


*    SELECT
*      FROM /lrn/passflight
*    FIELDS carrier_id, connection_id, flight_date
*     WHERE carrier_id    = @i_carrier_id
*      INTO TABLE @DATA(keys).
*
    r_result =  VALUE #(
                         FOR <flight> IN flight_buffer USING KEY sk_carrier WHERE ( carrier_id = i_carrier_id  )
                           (
                              NEW lcl_passenger_flight(
                                i_carrier_id    = <flight>-carrier_id
                                i_connection_id = <flight>-connection_id
                                i_flight_date   = <flight>-flight_date

                            )
                           )
                        ).

*    LOOP AT flight_buffer INTO DATA(flight) WHERE carrier_id = i_carrier_id.
*      APPEND NEW lcl_passenger_flight( i_carrier_id    = flight-carrier_id
*                                       i_connection_id = flight-connection_id
*                                       i_flight_date   = flight-flight_date
*                                       out = out  )
*              TO r_result.
*    ENDLOOP.

  ENDMETHOD.


  METHOD constructor.
    super->constructor(
      i_carrier_id    = i_carrier_id
      i_connection_id = i_connection_id
      i_flight_date   = i_flight_date
    )..
    TRY.
        DATA(flight_raw) = flight_buffer[ carrier_id = i_carrier_id
                                          connection_id = i_connection_id
                                          flight_date = i_flight_date ].
      CATCH cx_sy_itab_line_not_found.
        SELECT SINGLE FROM /lrn/passflight
           FIELDS
               carrier_id,
               connection_id,
               flight_date,
               currency_conversion( amount = price,
                                 source_currency = currency_code,
                                 target_currency = @currency,
                                 exchange_rate_date = flight_date,
                                 on_error = @sql_currency_conversion=>c_on_error-set_to_null
                                )
               AS price,
               currency_code,
               plane_type_id,
               seats_max,
               seats_occupied,
               seats_max - seats_occupied AS seats_free
         WHERE carrier_id = @i_carrier_id
       INTO @flight_raw.

    ENDTRY.


    IF flight_raw IS NOT INITIAL..
      me->carrier_id    = i_carrier_id.
      me->connection_id = i_connection_id.
      me->flight_date   = i_flight_date.

      planetype = flight_raw-plane_type_id.
      seats_max = flight_raw-seats_max.
      seats_occ = flight_raw-seats_occupied.
      seats_free = flight_raw-seats_free.
*      seats_free = flight_raw-seats_max - flight_raw-seats_occupied.
      price = flight_raw-price.
* convert currencies
*      TRY.
*          cl_exchange_rates=>convert_to_local_currency(
*            EXPORTING
*              date              = me->flight_date
*              foreign_amount    = flight_raw-price
*              foreign_currency  = flight_raw-currency_code
*              local_currency    = currency
*            IMPORTING
*              local_amount      = me->price
*          ).
*        CATCH cx_exchange_rates.
*          CLEAR price.
*      ENDTRY.

* Set connection details
*      SELECT SINGLE
*        FROM /lrn/connection
*      FIELDS airport_from_id, airport_to_id, departure_time, arrival_time
*       WHERE carrier_id    = @carrier_id
*         AND connection_id = @connection_id
*        INTO @connection_details .

      TRY.
          connection_details = CORRESPONDING #( connections_buffer[ carrier_id = i_carrier_id connection_id = i_connection_id  ]    ).

        CATCH cx_sy_itab_line_not_found INTO DATA(lx_CX_SY_ITAB_LINE_NOT_FOUND).
          out->write( lx_CX_SY_ITAB_LINE_NOT_FOUND->get_text(  ) ).
        CATCH cx_root INTO DATA(lx_root).
          out->write( lx_root->get_text(  ) ).
      ENDTRY.


    ENDIF.
  ENDMETHOD.




  METHOD get_free_seats.
    r_result = me->seats_free.
  ENDMETHOD.



  METHOD get_description.
    r_result = super->get_description(  ).

    APPEND |Maximum Seats:  { seats_max  } | TO r_result.
    APPEND |Occupied Seats: { seats_occ } | TO r_result.
    APPEND |Free Seats:     { seats_free } | TO r_result.
    APPEND |Ticket Price:   { price CURRENCY = currency } { currency } | TO r_result.
    APPEND |Duration:       { connection_details-duration } minutes | TO r_result.


  ENDMETHOD.

ENDCLASS.

CLASS lcl_cargo_flight DEFINITION INHERITING FROM lcl_flight.

  PUBLIC SECTION.



    TYPES
       tt_flights TYPE STANDARD TABLE OF REF TO lcl_cargo_flight WITH DEFAULT KEY.


    METHODS constructor
      IMPORTING
        i_carrier_id    TYPE /dmo/carrier_id
        i_connection_id TYPE /dmo/connection_id
        i_flight_date   TYPE /dmo/flight_date.



    METHODS
      get_free_capacity
        RETURNING
          VALUE(r_result) TYPE /lrn/plane_actual_load.




    CLASS-METHODS
      get_flights_by_carrier
        IMPORTING
          i_carrier_id    TYPE /dmo/carrier_id
        RETURNING
          VALUE(r_result) TYPE tt_flights.

  PROTECTED SECTION.
    METHODS get_description REDEFINITION.

  PRIVATE SECTION.

    TYPES: BEGIN OF st_flights_buffer,
             carrier_id      TYPE /dmo/carrier_id,
             connection_id   TYPE /dmo/connection_id,
             flight_date     TYPE /dmo/flight_date,
             plane_type_id   TYPE /dmo/plane_type_id,
             maximum_load    TYPE /lrn/plane_maximum_load,
             actual_load     TYPE /lrn/plane_actual_load,
             load_unit       TYPE /lrn/plane_weight_unit,
             airport_from_id TYPE /dmo/airport_from_id,
             airport_to_id   TYPE /dmo/airport_to_id,
             departure_time  TYPE /dmo/flight_departure_time,
             arrival_time    TYPE /dmo/flight_arrival_time,
           END OF st_flights_buffer.

    TYPES tt_flights_buffer TYPE HASHED TABLE OF st_flights_buffer
                            WITH UNIQUE KEY carrier_id connection_id flight_date.





    DATA maximum_load TYPE /lrn/plane_maximum_load.
    DATA actual_load TYPE /lrn/plane_actual_load.
    DATA load_unit    TYPE /lrn/plane_weight_unit.

    CLASS-DATA flights_buffer TYPE tt_flights_buffer.

ENDCLASS.

CLASS lcl_cargo_flight IMPLEMENTATION.

  METHOD get_flights_by_carrier.

    SELECT
      FROM /lrn/cargoflight
    FIELDS carrier_id, connection_id, flight_date,
           plane_type_id, maximum_load, actual_load, load_unit,
           airport_from_id, airport_to_id, departure_time, arrival_time
     WHERE carrier_id    = @i_carrier_id
      ORDER BY flight_date
      INTO CORRESPONDING FIELDS OF TABLE @flights_buffer.

*    LOOP AT flights_buffer INTO DATA(flight).
    LOOP AT flights_buffer ASSIGNING FIELD-SYMBOL(<flight>).

      APPEND NEW lcl_cargo_flight( i_carrier_id    = <flight>-carrier_id
                                   i_connection_id = <flight>-connection_id
                                   i_flight_date   = <flight>-flight_date )
              TO r_result.

    ENDLOOP.
  ENDMETHOD.

  METHOD constructor.
    super->constructor(
      i_carrier_id    = i_carrier_id
      i_connection_id = i_connection_id
      i_flight_date   = i_flight_date
    )..
    " Read buffer
    TRY.
        DATA(flight_raw) = flights_buffer[ carrier_id    = i_carrier_id
                                           connection_id = i_connection_id
                                           flight_date   = i_flight_date ].

      CATCH cx_sy_itab_line_not_found.
        " Read from database if data not found in buffer
        SELECT SINGLE
          FROM /lrn/cargoflight
        FIELDS plane_type_id, maximum_load, actual_load, load_unit,
               airport_from_id, airport_to_id, departure_time, arrival_time
         WHERE carrier_id    = @i_carrier_id
           AND connection_id = @i_connection_id
           AND flight_date   = @i_flight_date
          INTO CORRESPONDING FIELDS OF @flight_raw.
    ENDTRY.

    carrier_id    = i_carrier_id .
    connection_id = i_connection_id.
    flight_date   = i_flight_date.

    planetype = flight_raw-plane_type_id.
    maximum_load = flight_raw-maximum_load.
    actual_load = flight_raw-actual_load.
    load_unit = flight_raw-load_unit.

    connection_details = CORRESPONDING #( flight_raw ).

    connection_details-duration = ( connection_details-arrival_time
                                  - connection_details-departure_time )
                                  / 60.

  ENDMETHOD.




  METHOD get_free_capacity.
    r_result = maximum_load - actual_load.
  ENDMETHOD.

  METHOD get_description.
    r_result = super->get_description(  ).
    APPEND |Maximum Load:  { maximum_load         } { load_unit }| TO r_result.
    APPEND |Free Capacity: { get_free_capacity( ) } { load_unit }| TO r_result.

  ENDMETHOD.

ENDCLASS.

"! Flight Carrier
"! Eine Factory Methode stellt sicher, dass nur eine Instanz pro CARRID erstellt wird.
CLASS lcl_carrier DEFINITION CREATE PRIVATE.

  PUBLIC SECTION.
    INTERFACES lif_output.
    ALIASES: get_output FOR lif_output~get_output,
             t_output FOR lif_output~t_output,
             tt_output FOR lif_output~tt_output.



    "! Factory Methode gibt eine Instanz der Klasse zurück
    "! @parameter i_carrier_id | Dreistellige Identifikation des CARRID
    "! @parameter r_result | Referenz auf die Instanz
    "! @raising zcx_00_failed | Ausnahmetext bei fehlgeschlagener Instanziierung
    CLASS-METHODS get_instance
      IMPORTING
                i_carrier_id    TYPE /dmo/carrier_id
      RETURNING VALUE(r_result) TYPE REF TO lcl_carrier
      RAISING zcx_00_failed.





    DATA carrier_id TYPE /dmo/carrier_id READ-ONLY.

    METHODS constructor
      IMPORTING
                i_carrier_id TYPE /dmo/carrier_id
                out          TYPE REF TO if_oo_adt_classrun_out OPTIONAL
      RAISING   zcx_00_failed.

    TYPES tt_carriers TYPE STANDARD TABLE OF REF TO lcl_carrier WITH DEFAULT KEY.

    "! Suche nach einem <strong>Passagierflug</strong> zwischaen 2 Flughäfen
    "! <ul>
    "! <li>Der Flug am oder nach dem Datum</li>
    "! <li>Hat eine mindestzahl verfügbarer Plätze</li>
    "! </ul>
    "! @parameter i_airport_from_id |<em>Abflughafen</em>
    "! @parameter i_airport_to_id |<em>Ankunfthafen</em>
    "! @parameter i_from_date |Erstes mögliches Flugdatum
    "! @parameter i_seats |Mindestzahl der verfügbaren Plätze
    "! @parameter e_flight |Gefundener Flug
    "! @parameter e_days_later |Anzahl der Tage nach dem Wunschdatum
    METHODS find_passenger_flight
      IMPORTING
        i_airport_from_id TYPE /dmo/airport_from_id
        i_airport_to_id   TYPE /dmo/airport_to_id
        i_from_date       TYPE /dmo/flight_date
        i_seats           TYPE i
      EXPORTING
        e_flight          TYPE REF TO lcl_flight
        e_days_later      TYPE i.

    "! Suche nach einem <strong>Frachtflug</strong> zwischaen 2 Flughäfen
    "! <ul>
    "! <li>Der Flug am oder nach dem Datum</li>
    "! <li>Hat eine mindestzahl verfügbarer Kapazitäten</li>
    "! </ul>
    "! @parameter i_airport_from_id |<em>Abflughafen</em>
    "! @parameter i_airport_to_id |<em>Ankunfthafen</em>
    "! @parameter i_from_date |Erstes mögliches Flugdatum
    "! @parameter i_cargo |Mindestzahl der Kapazitäten
    "! @parameter e_flight |Gefundener Flug
    "! @parameter e_days_later |Anzahl der Tage nach dem Wunschdatum
    METHODS find_cargo_flight
      IMPORTING
        i_airport_from_id TYPE /dmo/airport_from_id
        i_airport_to_id   TYPE /dmo/airport_to_id
        i_from_date       TYPE /dmo/flight_date
        i_cargo           TYPE /lrn/plane_actual_load
      EXPORTING
        e_flight          TYPE REF TO lcl_flight
        e_days_later      TYPE i.

  PROTECTED SECTION.
  PRIVATE SECTION.

    DATA flights TYPE lcl_flight=>tab.
    DATA pf_count TYPE i.
    DATA cf_count TYPE i.

    DATA name          TYPE string.
    DATA currency_code TYPE /dmo/currency_code ##NEEDED.
    METHODS get_average_free_seats
      RETURNING VALUE(r_result) TYPE i.
    CLASS-DATA instances TYPE tt_carriers.

ENDCLASS.

CLASS lcl_carrier IMPLEMENTATION.

  METHOD constructor.

    me->carrier_id = i_carrier_id.
    DATA(passenger_flights) =
        lcl_passenger_flight=>get_flights_by_carrier(
              i_carrier_id    = i_carrier_id
                out   = out ).
    pf_count = lines( passenger_flights  ).


    DATA(cargo_flights) =
        lcl_cargo_flight=>get_flights_by_carrier(
              i_carrier_id    = i_carrier_id ).
    cf_count = lines( cargo_flights  ).

    LOOP AT passenger_flights ASSIGNING FIELD-SYMBOL(<passenger_flights>).
      APPEND <passenger_flights> TO flights.
    ENDLOOP.

    LOOP AT cargo_flights ASSIGNING FIELD-SYMBOL(<cargo_flights>).
      APPEND <cargo_flights> TO flights.
    ENDLOOP.


  ENDMETHOD.

  METHOD lif_output~get_output.

    APPEND |{ 'Name der Fluggesellschaft:'(001) } { me->name } | TO r_result.
    APPEND |{ 'Anzahl der Passagierflüge:'(002) }  { pf_count } | TO r_result.
    APPEND |{ 'Durchschnittlich freie Plätze:'(003) } { get_average_free_seats(  ) } | TO r_result.
    APPEND |{ 'Frachtflüge:'(004) }      { cf_count } | TO r_result.

  ENDMETHOD.

  METHOD find_cargo_flight.

    e_days_later = 99999999.

    LOOP AT me->flights INTO DATA(flight)
        WHERE table_line->flight_date >= i_from_date
              AND table_line IS INSTANCE OF lcl_cargo_flight.

      DATA(connection_details) = flight->get_connection_details(  ).

      IF connection_details-airport_from_id = i_airport_from_id
       AND connection_details-airport_to_id = i_airport_to_id
       AND  CAST lcl_cargo_flight( flight )->get_free_capacity(  ) >= i_cargo.

*        DATA(days_later) =  i_from_date - flight->flight_date.
        DATA(days_later) =  flight->flight_date - i_from_date.

        IF days_later < e_days_later. "earlier than previous one?
          e_flight = flight.
          e_days_later = days_later.
        ENDIF.
      ENDIF.

    ENDLOOP.
  ENDMETHOD.

  METHOD find_passenger_flight.

    e_days_later = 99999999.

    LOOP AT me->flights INTO DATA(flight)
         WHERE table_line->flight_date >= i_from_date
         AND table_line IS INSTANCE OF lcl_passenger_flight. .

      DATA(connection_details) = flight->get_connection_details(  ).

      IF connection_details-airport_from_id = i_airport_from_id
       AND connection_details-airport_to_id = i_airport_to_id
       AND  CAST  lcl_passenger_flight( flight )->get_free_seats( ) >= i_seats.
        DATA(days_later) = flight->flight_date - i_from_date.

        IF days_later < e_days_later. "earlier than previous one?
          e_flight = flight.
          e_days_later = days_later.
        ENDIF.
      ENDIF.

    ENDLOOP.

  ENDMETHOD.

  METHOD get_average_free_seats.

    r_result = REDUCE #(
                         INIT i = 0
                             FOR <flight> IN flights WHERE ( table_line IS INSTANCE OF lcl_passenger_flight   )
                           NEXT i = i + CAST lcl_passenger_flight( <flight> )->get_free_seats( )
                         ) / pf_count.


*    SELECT FROM /lrn/passflight FIELDS CAST(  AVG( seats_max - seats_occupied ) AS INT4 )
*           WHERE carrier_id = @carrier_id
*               INTO @r_result.

*    DATA total TYPE i.
*
*    LOOP AT passenger_flights INTO DATA(flight).
*
*      total = total + flight->get_free_seats( ).
*
*    ENDLOOP.
*
*    r_result = total / lines( passenger_flights ).

  ENDMETHOD.

  METHOD get_instance.


    SELECT SINGLE
      FROM /lrn/carrier
    FIELDS concat_with_space( carrier_id, name, 1  ) AS name, currency_code
     WHERE carrier_id = @i_carrier_id
     INTO @DATA(details).
    IF sy-subrc <> 0.

        raise EXCEPTION type zcx_00_failed
        EXPORTING
          textid     = zcx_00_failed=>carrier_not_exist
          carrier_id = i_carrier_id.

    ENDIF.


    AUTHORITY-CHECK
        OBJECT '/LRN/CARR'
             ID '/LRN/CARR' FIELD i_carrier_id
             ID 'ACTVT'    FIELD '03'.

    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE zcx_00_failed
        EXPORTING
          textid     = zcx_00_failed=>carrier_no_read_auth
          carrier_id = i_carrier_id.
    ENDIF.

    TRY.
        r_result = instances[ table_line->carrier_id = i_carrier_id  ].
      CATCH cx_sy_itab_line_not_found.
        r_result = NEW #( i_carrier_id = i_carrier_id ).
*        r_result =   get_instance( i_carrier_id = i_carrier_id ).
        r_result->name = details-name.
        r_result->currency_code = details-currency_code.
        APPEND r_result TO instances.
    ENDTRY.


  ENDMETHOD.

ENDCLASS.
