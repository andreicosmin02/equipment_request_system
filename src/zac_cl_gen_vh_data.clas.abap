CLASS zac_cl_gen_vh_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
    METHODS:
      generate_request_status_data,
      generate_urgency_level_data,
      clear_vh_data.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.

CLASS zac_cl_gen_vh_data IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    " Clear existing data first
    clear_vh_data( ).

    " Generate new data
    generate_request_status_data( ).
    out->write( 'Request Status data generated successfully!' ).

    generate_urgency_level_data( ).
    out->write( 'Urgency Level data generated successfully!' ).
  ENDMETHOD.

  METHOD generate_request_status_data.
    " Define the request status data
    DATA request_status_data TYPE STANDARD TABLE OF zac_vh_status.

    request_status_data = VALUE #(
      ( client = sy-mandt request_status = 'Pending' )
      ( client = sy-mandt request_status = 'Approved' )
      ( client = sy-mandt request_status = 'Rejected' )
    ).

    " Insert the data into the table
    INSERT zac_vh_status FROM TABLE @request_status_data.


  ENDMETHOD.

  METHOD generate_urgency_level_data.
    " Define the request status data
    DATA urgency_level_data TYPE STANDARD TABLE OF zac_vh_urgency.

    urgency_level_data = VALUE #(
      ( client = sy-mandt urgency_level = 'Normal' )
      ( client = sy-mandt urgency_level = 'Urgent' )
      ( client = sy-mandt urgency_level = 'Critical' )
    ).

    " Insert the data into the table
    INSERT zac_vh_urgency FROM TABLE @urgency_level_data.


  ENDMETHOD.

  METHOD clear_vh_data.
    " Delete all existing data from the table
    DELETE FROM zac_vh_status.
    DELETE FROM zac_vh_urgency.


  ENDMETHOD.

ENDCLASS.
