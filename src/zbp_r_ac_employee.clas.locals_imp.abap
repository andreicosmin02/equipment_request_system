CLASS lhc_employee DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR Employee RESULT result.
    METHODS setDefaults FOR DETERMINE ON MODIFY
      IMPORTING keys FOR Employee~setDefaults.

ENDCLASS.

CLASS lhc_employee IMPLEMENTATION.


  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD setDefaults.
    " Read employee instances of the transferred keys
    READ ENTITIES OF zac_c_employee IN LOCAL MODE
      ENTITY Employee
        FIELDS ( IsActive EmployeeRole )
        WITH CORRESPONDING #( keys )
      RESULT DATA(employees)
      FAILED DATA(read_failed).

    " If employee defaults are already set, do nothing, i.e. remove such instances
    DELETE employees WHERE IsActive IS NOT INITIAL AND EmployeeRole IS NOT INITIAL.
    CHECK employees IS NOT INITIAL.

    " Else set employee defaults
    MODIFY ENTITIES OF zac_c_employee IN LOCAL MODE
      ENTITY Employee
        UPDATE SET FIELDS
        WITH VALUE #( FOR employee IN employees ( %tky = employee-%tky
                                                  IsActive = abap_true
                                                  EmployeeRole = 'Employee' ) )
      REPORTED DATA(update_reported).

    " Set the changing parameter
    reported = CORRESPONDING #( DEEP update_reported ).

  ENDMETHOD.

ENDCLASS.

*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
