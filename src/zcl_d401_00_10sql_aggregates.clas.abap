CLASS zcl_d401_00_10sql_aggregates DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_d401_00_10sql_aggregates IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    SELECT FROM /dmo/connection
              FIELDS carrier_id,
                     connection_id,
                     airport_from_id,
                     distance
*             WHERE carrier_id = 'LH'
                INTO TABLE @DATA(result_raw).


    out->write(
      EXPORTING
        data   = result_raw
        name   = 'Raw Data'
    ).

**Abb.118
* out->write( `----------------------------------------------------` ).
*    SELECT FROM /dmo/connection
*         FIELDS MAX( distance ) AS max_dist,
*                MIN( distance ) AS min_dist,
*                SUM( distance ) AS sum_dist,
*                AVG( distance AS FLTP ) AS avg_dist_1,
*                CAST(  AVG( distance AS FLTP ) AS DEC  ) AS avg_dist,
*                COUNT( * ) AS count,
*                COUNT( DISTINCT airport_from_id ) AS count_dist_airpfrom
*    WHERE carrier_id = 'AAA'
*           INTO TABLE @DATA(result_aggregate).
*    out->write( `sy-subrc: ` && sy-subrc ).
*
*    out->write(
*      EXPORTING
*        data   = result_aggregate
*        name   = 'Aggregated Result'
*    ).
*
*    RETURN.

*********************************************************************
* Abb. 119
    out->write( `----------------------------------------------------` ).
    SELECT FROM /dmo/connection
         FIELDS 'demo' AS col1,
                carrier_id,
                MAX( distance ) AS max_dist,
                MIN( distance ) AS min_dist,
                SUM( distance ) AS sum_dist,
*                AVG( distance AS FLTP ) AS avg_dist,
                CAST(  AVG( distance AS FLTP ) AS DEC  ) AS avg_dist,
                COUNT( * ) AS count,
                COUNT( DISTINCT airport_from_id ) AS count_dist_airpfrom
*    WHERE carrier_id = 'LH'
    WHERE connection_id = '0400'
    GROUP BY  carrier_id
*    HAVING MAX( distance ) > 200    "Ok
*     ORDER BY max_dist              "Ok
    INTO TABLE @DATA(result_aggregate).

    out->write(
      EXPORTING
        data   = result_aggregate
        name   = 'Aggregated Result'
    ).

    RETURN.


  ENDMETHOD.
ENDCLASS.
