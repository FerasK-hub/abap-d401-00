CLASS ltcl_demo DEFINITION FINAL FOR TESTING
  DURATION LONG
  RISK LEVEL HARMLESS.

  PRIVATE SECTION.
    METHODS: test1 FOR TESTING RAISING cx_static_check.
    METHODS: test2 FOR TESTING RAISING cx_static_check.

ENDCLASS.


CLASS ltcl_demo IMPLEMENTATION.

  METHOD test1.

*    DATA lo_compute TYPE REF TO lcl_compute.
    DATA(lo_compute) = NEW lcl_compute(  ).

    cl_abap_unit_assert=>assert_bound(
      EXPORTING
        act              = lo_compute
*        msg              =
*        level            = if_abap_unit_constant=>severity-medium
*        quit             = if_abap_unit_constant=>quit-test
*      RECEIVING
*        assertion_failed =
    ).

    lo_compute->summe(
      EXPORTING
        iv_value1 = 10
        iv_value2 = 20
      IMPORTING
        ex_result = DATA(lv_result) ).



    cl_abap_unit_assert=>assert_equals(
      EXPORTING
        act                  =  lv_result
        exp                  = 30
*        ignore_hash_sequence = abap_false
*        tol                  =
        msg                  = 'Die Summe ist nicht korrekt!'
*        level                = if_abap_unit_constant=>severity-medium
*        quit                 = if_abap_unit_constant=>quit-test
*      RECEIVING
*        assertion_failed     =
    ).
  ENDMETHOD.

  METHOD test2.
    DATA(lo_compute) = NEW lcl_compute(  ).
    cl_abap_unit_assert=>assert_bound(
      EXPORTING
        act              = lo_compute
*        msg              =
*        level            = if_abap_unit_constant=>severity-medium
*        quit             = if_abap_unit_constant=>quit-test
*      RECEIVING
*        assertion_failed =
    ).

    lo_compute->summe(
      EXPORTING
        iv_value1 = 50
        iv_value2 = 20
      IMPORTING
        ex_result = DATA(lv_result) ).

    cl_abap_unit_assert=>assert_equals(
      EXPORTING
        act                  =  lv_result
        exp                  = 70
*        ignore_hash_sequence = abap_false
*        tol                  =
        msg                  = 'Die Summe ist nicht korrekt!'
*        level                = if_abap_unit_constant=>severity-medium
*        quit                 = if_abap_unit_constant=>quit-test
*      RECEIVING
*        assertion_failed     =
    ).
  ENDMETHOD.

ENDCLASS.



*CLASS ltcl_ DEFINITION FINAL FOR TESTING
*  DURATION SHORT
*  RISK LEVEL HARMLESS.
*
*  PRIVATE SECTION.
*    METHODS:
*      first_test FOR TESTING RAISING cx_static_check.
*ENDCLASS.
*
*
*CLASS ltcl_ IMPLEMENTATION.
*
*  METHOD first_test.
*    cl_abap_unit_assert=>fail( 'Implement your first test here' ).
*  ENDMETHOD.
*
*ENDCLASS.




