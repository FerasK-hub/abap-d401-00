CLASS zcl_d401_00_09sql_special DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_D401_00_09SQL_SPECIAL IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
**Abb.110
*
*data lv_date type d.
*lv_date =  '20261109'.
*
*    SELECT FROM /dmo/travel
*          FIELDS
*                 begin_date,
*                 end_date,
*                 is_valid( begin_date  )              AS valid,
*                 add_days( begin_date, 7 )            AS add_7_days,
*                 add_months(  begin_date, 3 )         AS add_3_months,
*                 days_between( begin_date, end_date ) AS duration,
*                 weekday( begin_date  )               AS weekday,
*                 weekday( @lv_date  )                 AS weekday1,
*                 extract_month( begin_date )          AS month,
*                 dayname( begin_date )                AS day_name
*
*           WHERE customer_id = '000001'
*             AND days_between( begin_date, end_date ) = 0
*
*            INTO TABLE @DATA(result).
*
*    out->write(
*      EXPORTING
*        data   = result
*        name   = 'RESULT'
*    ).
*
*    RETURN.

**Abb.112
*    SELECT FROM /dmo/travel
*         FIELDS lastchangedat,
*                CAST( lastchangedat AS DEC( 15,0 ) ) AS latstchangedat_short,
*
*                tstmp_to_dats( tstmp = CAST( lastchangedat AS DEC( 15,0 ) ),
*                               tzone = CAST( 'UTC-5' AS CHAR( 6 ) )
*                               "client = ... ,
*                               "on_error = ...
*                             ) AS date_est,
*                tstmp_to_tims( tstmp = CAST( lastchangedat AS DEC( 15,0 ) ),
**                               tzone = CAST( 'UTC-5' AS CHAR( 6 ) )
*                               tzone = CAST( 'UTC-5' AS CHAR( 6 ) )
*                             ) AS time_est
*
*          WHERE customer_id = '000001'
*           INTO TABLE @DATA(result_date_time).
*
*    out->write(
*      EXPORTING
*        data   = result_date_time
*        name   = 'Timestamp Conversion'
*    ).
**
**********************************************************************
*    out->write(  `-------------------------------------------------------------------------` ).

*return.
*
**Abb.113
*    SELECT FROM /dmo/connection
*         FIELDS distance,
*                distance_unit,
*                unit_conversion( quantity = CAST( distance AS QUAN ),
*                                 source_unit = distance_unit,
*                                 target_unit = CAST( 'MI' AS UNIT ) )  AS distance_mi
*
*          WHERE airport_from_id = 'FRA'
*           INTO TABLE @DATA(result_unit).
*
*    out->write(
*      EXPORTING
*        data   = result_unit
*        name   = 'Unit Conversion'
*    ).
*
*return.

***********************************************************************
**Abb.114
    DATA(today) = cl_abap_context_info=>get_system_date(  ).

    SELECT FROM /dmo/travel
         FIELDS total_price,
                currency_code,

                currency_conversion( amount             = total_price,
                                     source_currency    = currency_code,
                                     target_currency    = 'EUR',
                                     exchange_rate_date = @today
                                   ) AS total_price_eur

*          WHERE customer_id = '000606' " AND currency_code <> 'EUR'
          WHERE customer_id = '000606'  AND currency_code = 'USD'
           INTO TABLE @DATA(result_currency).

    out->write(
      EXPORTING
        data   = result_currency
        name   = 'Currency Conversion'
    ).
*

  ENDMETHOD.
ENDCLASS.
