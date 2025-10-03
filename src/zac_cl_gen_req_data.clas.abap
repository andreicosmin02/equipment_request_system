CLASS zac_cl_gen_req_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

 PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.

  PRIVATE SECTION.
    " Arrays to store 20 UUIDs for each entity type
    DATA: employee_keys  TYPE TABLE OF sysuuid_x16,
          equipment_keys TYPE TABLE OF sysuuid_x16,
          inventory_keys TYPE TABLE OF sysuuid_x16,
          request_keys   TYPE TABLE OF sysuuid_x16,
          approval_keys  TYPE TABLE OF sysuuid_x16.

    METHODS:
      clear_all_data,
      generate_keys,
      generate_employees_data,
      generate_equipment_data,
      generate_inventory_data,
      generate_requests_data,
      generate_approvals_data.
ENDCLASS.



CLASS zac_cl_gen_req_data IMPLEMENTATION.
  METHOD generate_keys.
      " Generate 20 UUIDs for each entity type
      DO 20 TIMES.
        TRY.
            APPEND cl_system_uuid=>create_uuid_x16_static( ) TO employee_keys.
            APPEND cl_system_uuid=>create_uuid_x16_static( ) TO equipment_keys.
            APPEND cl_system_uuid=>create_uuid_x16_static( ) TO inventory_keys.
            APPEND cl_system_uuid=>create_uuid_x16_static( ) TO request_keys.
            APPEND cl_system_uuid=>create_uuid_x16_static( ) TO approval_keys.
          CATCH cx_uuid_error.
            "handle exception
        ENDTRY.

      ENDDO.
    ENDMETHOD.



    METHOD clear_all_data.
      " Clear in reverse order to respect foreign key dependencies
      DELETE FROM zac_t_approval.
      DELETE FROM zac_t_request.
      DELETE FROM zac_t_inventory.
      DELETE FROM zac_t_equipment.
      DELETE FROM zac_t_employee.

      DELETE FROM zac_t_approval_d.
      DELETE FROM zac_t_request_d.
      DELETE FROM zac_t_inv_d.
      DELETE FROM zac_t_eqp_d.
      DELETE FROM zac_t_employee_d.
    ENDMETHOD.



    METHOD generate_approvals_data.

      " Insert 20 approval records corresponding to the requests
      INSERT zac_t_approval FROM TABLE @( VALUE #(

        ( client = sy-mandt approval_id = approval_keys[ 1 ] request_id = request_keys[ 1 ] approver_id = employee_keys[ 6 ]
          approval_status = 'Pending' approval_date = '00000000'
          approval_comments = ''
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt approval_id = approval_keys[ 2 ] request_id = request_keys[ 2 ] approver_id = employee_keys[ 6 ]
          approval_status = 'Approved' approval_date = cl_abap_context_info=>get_system_date( ) - 4
          approval_comments = 'Approved - justified for development productivity'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt approval_id = approval_keys[ 3 ] request_id = request_keys[ 3 ] approver_id = employee_keys[ 7 ]
          approval_status = 'Rejected' approval_date = cl_abap_context_info=>get_system_date( ) - 6
          approval_comments = 'Budget constraints for accessories this quarter'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt approval_id = approval_keys[ 4 ] request_id = request_keys[ 4 ] approver_id = employee_keys[ 7 ]
          approval_status = 'Approved' approval_date = cl_abap_context_info=>get_system_date( ) - 13
          approval_comments = 'Approved - necessary for financial analysis work'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt approval_id = approval_keys[ 5 ] request_id = request_keys[ 5 ] approver_id = employee_keys[ 8 ]
          approval_status = 'Pending' approval_date = '00000000'
          approval_comments = ''
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt approval_id = approval_keys[ 6 ] request_id = request_keys[ 6 ] approver_id = employee_keys[ 8 ]
          approval_status = 'Approved' approval_date = cl_abap_context_info=>get_system_date( ) - 3
          approval_comments = 'Approved - health and safety requirement'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt approval_id = approval_keys[ 7 ] request_id = request_keys[ 7 ] approver_id = employee_keys[ 9 ]
          approval_status = 'Approved' approval_date = cl_abap_context_info=>get_system_date( ) - 1
          approval_comments = 'Approved - critical replacement needed immediately'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt approval_id = approval_keys[ 8 ] request_id = request_keys[ 8 ] approver_id = employee_keys[ 9 ]
          approval_status = 'Pending' approval_date = '00000000'
          approval_comments = ''
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt approval_id = approval_keys[ 9 ] request_id = request_keys[ 9 ] approver_id = employee_keys[ 10 ]
          approval_status = 'Approved' approval_date = cl_abap_context_info=>get_system_date( ) - 9
          approval_comments = 'Approved - supports flexible working arrangements'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt approval_id = approval_keys[ 10 ] request_id = request_keys[ 10 ] approver_id = employee_keys[ 10 ]
          approval_status = 'Rejected' approval_date = cl_abap_context_info=>get_system_date( ) - 5
          approval_comments = 'Furniture budget exceeded for this fiscal year'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt approval_id = approval_keys[ 11 ] request_id = request_keys[ 11 ] approver_id = employee_keys[ 6 ]
          approval_status = 'Approved' approval_date = cl_abap_context_info=>get_system_date( ) - 1
          approval_comments = 'Approved - reasonable accessory request'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt approval_id = approval_keys[ 12 ] request_id = request_keys[ 12 ] approver_id = employee_keys[ 6 ]
          approval_status = 'Pending' approval_date = '00000000'
          approval_comments = ''
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt approval_id = approval_keys[ 13 ] request_id = request_keys[ 13 ] approver_id = employee_keys[ 7 ]
          approval_status = 'Approved' approval_date = cl_abap_context_info=>get_system_date( ) - 11
          approval_comments = 'Approved - mobile device for field work'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt approval_id = approval_keys[ 14 ] request_id = request_keys[ 14 ] approver_id = employee_keys[ 7 ]
          approval_status = 'Rejected' approval_date = cl_abap_context_info=>get_system_date( ) - 7
          approval_comments = 'Use central printing services instead'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt approval_id = approval_keys[ 15 ] request_id = request_keys[ 15 ] approver_id = employee_keys[ 8 ]
          approval_status = 'Pending' approval_date = '00000000'
          approval_comments = ''
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt approval_id = approval_keys[ 16 ] request_id = request_keys[ 16 ] approver_id = employee_keys[ 8 ]
          approval_status = 'Approved' approval_date = cl_abap_context_info=>get_system_date( ) - 2
          approval_comments = 'Approved - necessary for presentation quality'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt approval_id = approval_keys[ 17 ] request_id = request_keys[ 17 ] approver_id = employee_keys[ 9 ]
          approval_status = 'Approved' approval_date = cl_abap_context_info=>get_system_date( ) - 7
          approval_comments = 'Approved - enhances sales dashboard visibility'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt approval_id = approval_keys[ 18 ] request_id = request_keys[ 18 ] approver_id = employee_keys[ 9 ]
          approval_status = 'Pending' approval_date = '00000000'
          approval_comments = ''
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt approval_id = approval_keys[ 19 ] request_id = request_keys[ 19 ] approver_id = employee_keys[ 10 ]
          approval_status = 'Approved' approval_date = cl_abap_context_info=>get_system_date( ) - 3
          approval_comments = 'Approved - specialized equipment for creative work'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt approval_id = approval_keys[ 20 ] request_id = request_keys[ 20 ] approver_id = employee_keys[ 10 ]
          approval_status = 'Approved' approval_date = cl_abap_context_info=>get_system_date( ) - 8
          approval_comments = 'Approved - supports mobile operations requirements'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

      ) ).

    ENDMETHOD.

    METHOD generate_employees_data.

      " Insert 20 employees: 5 Admins + 5 Managers + 10 Employees
      INSERT zac_t_employee FROM TABLE @( VALUE #(

        " Admin Level (5 people - IT Department)
        ( client = sy-mandt employee_id = employee_keys[ 1 ] first_name = 'David' last_name = 'Johnson'
          email = 'david.johnson@siemens.com' department = 'IT'
          employee_role = 'Admin' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt employee_id = employee_keys[ 2 ] first_name = 'Sarah' last_name = 'Wilson'
          email = 'sarah.wilson@siemens.com' department = 'IT'
          employee_role = 'Admin' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt employee_id = employee_keys[ 3 ] first_name = 'Michael' last_name = 'Brown'
          email = 'michael.brown@siemens.com' department = 'IT'
          employee_role = 'Admin' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt employee_id = employee_keys[ 4 ] first_name = 'Lisa' last_name = 'Garcia'
          email = 'lisa.garcia@siemens.com' department = 'IT'
          employee_role = 'Admin' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt employee_id = employee_keys[ 5 ] first_name = 'Robert' last_name = 'Miller'
          email = 'robert.miller@siemens.com' department = 'IT'
          employee_role = 'Admin' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        " Manager Level (5 people)
        ( client = sy-mandt employee_id = employee_keys[ 6 ] first_name = 'John' last_name = 'Smith'
          email = 'john.smith@siemens.com' department = 'Engineering'
          employee_role = 'Manager' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt employee_id = employee_keys[ 7 ] first_name = 'Anna' last_name = 'Mueller'
          email = 'anna.mueller@siemens.com' department = 'Finance'
          employee_role = 'Manager' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt employee_id = employee_keys[ 8 ] first_name = 'Thomas' last_name = 'Weber'
          email = 'thomas.weber@siemens.com' department = 'HR'
          employee_role = 'Manager' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt employee_id = employee_keys[ 9 ] first_name = 'Maria' last_name = 'Rodriguez'
          email = 'maria.rodriguez@siemens.com' department = 'Sales'
          employee_role = 'Manager' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt employee_id = employee_keys[ 10 ] first_name = 'James' last_name = 'Anderson'
          email = 'james.anderson@siemens.com' department = 'Operations'
          employee_role = 'Manager' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        " Employee Level (10 people - reporting to managers)
        ( client = sy-mandt employee_id = employee_keys[ 11 ] first_name = 'Emma' last_name = 'Taylor'
          email = 'emma.taylor@siemens.com' department = 'Engineering'
          employee_role = 'Employee' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt employee_id = employee_keys[ 12 ] first_name = 'Daniel' last_name = 'Fischer'
          email = 'daniel.fischer@siemens.com' department = 'Engineering'
          employee_role = 'Employee' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt employee_id = employee_keys[ 13 ] first_name = 'Sophie' last_name = 'Wagner'
          email = 'sophie.wagner@siemens.com' department = 'Finance'
          employee_role = 'Employee' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt employee_id = employee_keys[ 14 ] first_name = 'Oliver' last_name = 'Becker'
          email = 'oliver.becker@siemens.com' department = 'Finance'
          employee_role = 'Employee' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt employee_id = employee_keys[ 15 ] first_name = 'Isabella' last_name = 'Schulz'
          email = 'isabella.schulz@siemens.com' department = 'HR'
          employee_role = 'Employee' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt employee_id = employee_keys[ 16 ] first_name = 'Lucas' last_name = 'Hoffmann'
          email = 'lucas.hoffmann@siemens.com' department = 'HR'
          employee_role = 'Employee' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt employee_id = employee_keys[ 17 ] first_name = 'Mia' last_name = 'Koch'
          email = 'mia.koch@siemens.com' department = 'Sales'
          employee_role = 'Employee' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt employee_id = employee_keys[ 18 ] first_name = 'Noah' last_name = 'Richter'
          email = 'noah.richter@siemens.com' department = 'Sales'
          employee_role = 'Employee' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt employee_id = employee_keys[ 19 ] first_name = 'Lena' last_name = 'Klein'
          email = 'lena.klein@siemens.com' department = 'Operations'
          employee_role = 'Employee' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt employee_id = employee_keys[ 20 ] first_name = 'Felix' last_name = 'Wolf'
          email = 'felix.wolf@siemens.com' department = 'Operations'
          employee_role = 'Employee' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

      ) ).

    ENDMETHOD.

    METHOD generate_equipment_data.

      " Insert 20 equipment items with various categories
      INSERT zac_t_equipment FROM TABLE @( VALUE #(

        " Laptops (6 items)
        ( client = sy-mandt equipment_id = equipment_keys[ 1 ] equipment_name = 'Dell Latitude 5520'
          description = 'Business laptop with Intel i7 processor, 16GB RAM, 512GB SSD' category = 'LAPTOP'
          unit_price = '1299.00' currency_code = 'EUR' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt equipment_id = equipment_keys[ 2 ] equipment_name = 'MacBook Pro 14"'
          description = 'Apple MacBook Pro with M2 chip, 16GB RAM, 512GB SSD' category = 'LAPTOP'
          unit_price = '2299.00' currency_code = 'EUR' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt equipment_id = equipment_keys[ 3 ] equipment_name = 'HP EliteBook 840'
          description = 'Professional laptop with Intel i5 processor, 8GB RAM, 256GB SSD' category = 'LAPTOP'
          unit_price = '999.00' currency_code = 'EUR' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt equipment_id = equipment_keys[ 4 ] equipment_name = 'Lenovo ThinkPad X1'
          description = 'Premium business laptop with Intel i7 processor, 32GB RAM, 1TB SSD' category = 'LAPTOP'
          unit_price = '1899.00' currency_code = 'EUR' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt equipment_id = equipment_keys[ 5 ] equipment_name = 'ASUS ZenBook Pro'
          description = 'Creative workstation laptop with Intel i9 processor, 32GB RAM, 1TB SSD' category = 'LAPTOP'
          unit_price = '2199.00' currency_code = 'EUR' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt equipment_id = equipment_keys[ 6 ] equipment_name = 'Surface Laptop 5'
          description = 'Microsoft Surface laptop with Intel i7 processor, 16GB RAM, 512GB SSD' category = 'LAPTOP'
          unit_price = '1599.00' currency_code = 'EUR' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        " Monitors (5 items)
        ( client = sy-mandt equipment_id = equipment_keys[ 7 ] equipment_name = 'Dell UltraSharp 24"'
          description = 'High-resolution 4K monitor with USB-C connectivity' category = 'MONITOR'
          unit_price = '399.00' currency_code = 'EUR' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt equipment_id = equipment_keys[ 8 ] equipment_name = 'LG 27" 4K Monitor'
          description = 'Professional 4K monitor with HDR support and ergonomic stand' category = 'MONITOR'
          unit_price = '549.00' currency_code = 'EUR' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt equipment_id = equipment_keys[ 9 ] equipment_name = 'Samsung 32" Curved'
          description = 'Ultra-wide curved monitor for enhanced productivity' category = 'MONITOR'
          unit_price = '699.00' currency_code = 'EUR' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt equipment_id = equipment_keys[ 10 ] equipment_name = 'ASUS ProArt 27"'
          description = 'Color-accurate monitor for design and engineering work' category = 'MONITOR'
          unit_price = '799.00' currency_code = 'EUR' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt equipment_id = equipment_keys[ 11 ] equipment_name = 'HP Z24f G3'
          description = 'Full HD business monitor with adjustable stand' category = 'MONITOR'
          unit_price = '299.00' currency_code = 'EUR' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        " Accessories (9 items)
        ( client = sy-mandt equipment_id = equipment_keys[ 12 ] equipment_name = 'Logitech MX Keys'
          description = 'Wireless mechanical keyboard with backlight' category = 'ACCESSORY'
          unit_price = '99.00' currency_code = 'EUR' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt equipment_id = equipment_keys[ 13 ] equipment_name = 'Logitech MX Master 3'
          description = 'Ergonomic wireless mouse with precision tracking' category = 'ACCESSORY'
          unit_price = '79.00' currency_code = 'EUR' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt equipment_id = equipment_keys[ 14 ] equipment_name = 'Webcam HD Pro'
          description = 'High-definition webcam for video conferencing' category = 'ACCESSORY'
          unit_price = '129.00' currency_code = 'EUR' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt equipment_id = equipment_keys[ 15 ] equipment_name = 'Headset Wireless Pro'
          description = 'Professional wireless headset with noise cancellation' category = 'ACCESSORY'
          unit_price = '199.00' currency_code = 'EUR' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt equipment_id = equipment_keys[ 16 ] equipment_name = 'Docking Station USB-C'
          description = 'Universal USB-C docking station with multiple ports' category = 'ACCESSORY'
          unit_price = '149.00' currency_code = 'EUR' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt equipment_id = equipment_keys[ 17 ] equipment_name = 'Ergonomic Chair'
          description = 'Adjustable office chair with lumbar support' category = 'FURNITURE'
          unit_price = '399.00' currency_code = 'EUR' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt equipment_id = equipment_keys[ 18 ] equipment_name = 'Standing Desk'
          description = 'Height-adjustable standing desk for ergonomic workspace' category = 'FURNITURE'
          unit_price = '599.00' currency_code = 'EUR' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt equipment_id = equipment_keys[ 19 ] equipment_name = 'Tablet iPad Pro'
          description = 'Apple iPad Pro 12.9" with Apple Pencil for mobile work' category = 'MOBILE'
          unit_price = '1199.00' currency_code = 'EUR' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt equipment_id = equipment_keys[ 20 ] equipment_name = 'Printer Laser Color'
          description = 'High-speed color laser printer for office use' category = 'PRINTER'
          unit_price = '449.00' currency_code = 'EUR' is_active = abap_true
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

      ) ).

    ENDMETHOD.

    METHOD generate_inventory_data.

      " Insert 20 inventory records - one for each equipment item
      INSERT zac_t_inventory FROM TABLE @( VALUE #(

        ( client = sy-mandt inventory_id = inventory_keys[ 1 ] equipment_id = equipment_keys[ 1 ]
          current_stock = 25 reserved_stock = 3 minimum_threshold = 8
          location = 'IT Warehouse A' last_updated = cl_abap_context_info=>get_system_date( )
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt inventory_id = inventory_keys[ 2 ] equipment_id = equipment_keys[ 2 ]
          current_stock = 12 reserved_stock = 2 minimum_threshold = 5
          location = 'IT Warehouse A' last_updated = cl_abap_context_info=>get_system_date( )
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt inventory_id = inventory_keys[ 3 ] equipment_id = equipment_keys[ 3 ]
          current_stock = 18 reserved_stock = 1 minimum_threshold = 6
          location = 'IT Warehouse A' last_updated = cl_abap_context_info=>get_system_date( )
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt inventory_id = inventory_keys[ 4 ] equipment_id = equipment_keys[ 4 ]
          current_stock = 8 reserved_stock = 1 minimum_threshold = 3
          location = 'IT Warehouse A' last_updated = cl_abap_context_info=>get_system_date( )
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt inventory_id = inventory_keys[ 5 ] equipment_id = equipment_keys[ 5 ]
          current_stock = 5 reserved_stock = 0 minimum_threshold = 2
          location = 'IT Warehouse A' last_updated = cl_abap_context_info=>get_system_date( )
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt inventory_id = inventory_keys[ 6 ] equipment_id = equipment_keys[ 6 ]
          current_stock = 15 reserved_stock = 2 minimum_threshold = 5
          location = 'IT Warehouse A' last_updated = cl_abap_context_info=>get_system_date( )
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt inventory_id = inventory_keys[ 7 ] equipment_id = equipment_keys[ 7 ]
          current_stock = 35 reserved_stock = 4 minimum_threshold = 12
          location = 'IT Warehouse B' last_updated = cl_abap_context_info=>get_system_date( )
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt inventory_id = inventory_keys[ 8 ] equipment_id = equipment_keys[ 8 ]
          current_stock = 22 reserved_stock = 3 minimum_threshold = 8
          location = 'IT Warehouse B' last_updated = cl_abap_context_info=>get_system_date( )
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt inventory_id = inventory_keys[ 9 ] equipment_id = equipment_keys[ 9 ]
          current_stock = 14 reserved_stock = 1 minimum_threshold = 5
          location = 'IT Warehouse B' last_updated = cl_abap_context_info=>get_system_date( )
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt inventory_id = inventory_keys[ 10 ] equipment_id = equipment_keys[ 10 ]
          current_stock = 9 reserved_stock = 2 minimum_threshold = 3
          location = 'IT Warehouse B' last_updated = cl_abap_context_info=>get_system_date( )
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt inventory_id = inventory_keys[ 11 ] equipment_id = equipment_keys[ 11 ]
          current_stock = 28 reserved_stock = 5 minimum_threshold = 10
          location = 'IT Warehouse B' last_updated = cl_abap_context_info=>get_system_date( )
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt inventory_id = inventory_keys[ 12 ] equipment_id = equipment_keys[ 12 ]
          current_stock = 45 reserved_stock = 6 minimum_threshold = 15
          location = 'Accessory Storage' last_updated = cl_abap_context_info=>get_system_date( )
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt inventory_id = inventory_keys[ 13 ] equipment_id = equipment_keys[ 13 ]
          current_stock = 38 reserved_stock = 4 minimum_threshold = 12
          location = 'Accessory Storage' last_updated = cl_abap_context_info=>get_system_date( )
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt inventory_id = inventory_keys[ 14 ] equipment_id = equipment_keys[ 14 ]
          current_stock = 20 reserved_stock = 2 minimum_threshold = 8
          location = 'Accessory Storage' last_updated = cl_abap_context_info=>get_system_date( )
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt inventory_id = inventory_keys[ 15 ] equipment_id = equipment_keys[ 15 ]
          current_stock = 16 reserved_stock = 1 minimum_threshold = 6
          location = 'Accessory Storage' last_updated = cl_abap_context_info=>get_system_date( )
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt inventory_id = inventory_keys[ 16 ] equipment_id = equipment_keys[ 16 ]
          current_stock = 24 reserved_stock = 3 minimum_threshold = 8
          location = 'Accessory Storage' last_updated = cl_abap_context_info=>get_system_date( )
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt inventory_id = inventory_keys[ 17 ] equipment_id = equipment_keys[ 17 ]
          current_stock = 12 reserved_stock = 2 minimum_threshold = 4
          location = 'Furniture Warehouse' last_updated = cl_abap_context_info=>get_system_date( )
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt inventory_id = inventory_keys[ 18 ] equipment_id = equipment_keys[ 18 ]
          current_stock = 8 reserved_stock = 1 minimum_threshold = 3
          location = 'Furniture Warehouse' last_updated = cl_abap_context_info=>get_system_date( )
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt inventory_id = inventory_keys[ 19 ] equipment_id = equipment_keys[ 19 ]
          current_stock = 10 reserved_stock = 1 minimum_threshold = 4
          location = 'Mobile Device Storage' last_updated = cl_abap_context_info=>get_system_date( )
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt inventory_id = inventory_keys[ 20 ] equipment_id = equipment_keys[ 20 ]
          current_stock = 6 reserved_stock = 0 minimum_threshold = 2
          location = 'Office Equipment Room' last_updated = cl_abap_context_info=>get_system_date( )
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

      ) ).

    ENDMETHOD.

    METHOD generate_requests_data.

      " Insert 20 request records with various statuses and scenarios
      INSERT zac_t_request FROM TABLE @( VALUE #(

        ( client = sy-mandt request_id = request_keys[ 1 ] employee_id = employee_keys[ 11 ] equipment_id = equipment_keys[ 7 ]
          quantity_requested = 1 business_justification = 'Need additional monitor for CAD design work'
          urgency_level = 'Normal' preferred_date = cl_abap_context_info=>get_system_date( ) + 14
          request_status = 'Pending' request_date = cl_abap_context_info=>get_system_date( ) - 3
          rejection_reason = '' delivery_notes = ''
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt request_id = request_keys[ 2 ] employee_id = employee_keys[ 12 ] equipment_id = equipment_keys[ 2 ]
          quantity_requested = 1 business_justification = 'Current laptop insufficient for development tasks'
          urgency_level = 'Urgent' preferred_date = cl_abap_context_info=>get_system_date( ) + 7
          request_status = 'Approved' request_date = cl_abap_context_info=>get_system_date( ) - 5
          rejection_reason = '' delivery_notes = 'Delivery scheduled for next week'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt request_id = request_keys[ 3 ] employee_id = employee_keys[ 13 ] equipment_id = equipment_keys[ 12 ]
          quantity_requested = 1 business_justification = 'Ergonomic keyboard needed for health reasons'
          urgency_level = 'Normal' preferred_date = cl_abap_context_info=>get_system_date( ) + 21
          request_status = 'Rejected' request_date = cl_abap_context_info=>get_system_date( ) - 7
          rejection_reason = 'Budget constraints for accessories this quarter' delivery_notes = ''
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt request_id = request_keys[ 4 ] employee_id = employee_keys[ 14 ] equipment_id = equipment_keys[ 8 ]
          quantity_requested = 1 business_justification = 'Need larger monitor for financial analysis spreadsheets'
          urgency_level = 'Normal' preferred_date = cl_abap_context_info=>get_system_date( ) + 10
          request_status = 'Delivered' request_date = cl_abap_context_info=>get_system_date( ) - 14
          rejection_reason = '' delivery_notes = 'Delivered and installed successfully'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt request_id = request_keys[ 5 ] employee_id = employee_keys[ 15 ] equipment_id = equipment_keys[ 15 ]
          quantity_requested = 1 business_justification = 'Wireless headset for video conferences'
          urgency_level = 'Urgent' preferred_date = cl_abap_context_info=>get_system_date( ) + 3
          request_status = 'Pending' request_date = cl_abap_context_info=>get_system_date( ) - 1
          rejection_reason = '' delivery_notes = ''
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt request_id = request_keys[ 6 ] employee_id = employee_keys[ 16 ] equipment_id = equipment_keys[ 17 ]
          quantity_requested = 1 business_justification = 'Ergonomic chair for back support'
          urgency_level = 'Normal' preferred_date = cl_abap_context_info=>get_system_date( ) + 30
          request_status = 'Approved' request_date = cl_abap_context_info=>get_system_date( ) - 4
          rejection_reason = '' delivery_notes = 'Awaiting delivery from supplier'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt request_id = request_keys[ 7 ] employee_id = employee_keys[ 17 ] equipment_id = equipment_keys[ 1 ]
          quantity_requested = 1 business_justification = 'Replacement for damaged laptop'
          urgency_level = 'Critical' preferred_date = cl_abap_context_info=>get_system_date( ) + 2
          request_status = 'Approved' request_date = cl_abap_context_info=>get_system_date( ) - 1
          rejection_reason = '' delivery_notes = 'Express delivery requested'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt request_id = request_keys[ 8 ] employee_id = employee_keys[ 18 ] equipment_id = equipment_keys[ 14 ]
          quantity_requested = 1 business_justification = 'HD webcam for client presentations'
          urgency_level = 'Normal' preferred_date = cl_abap_context_info=>get_system_date( ) + 14
          request_status = 'Pending' request_date = cl_abap_context_info=>get_system_date( ) - 2
          rejection_reason = '' delivery_notes = ''
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt request_id = request_keys[ 9 ] employee_id = employee_keys[ 19 ] equipment_id = equipment_keys[ 16 ]
          quantity_requested = 1 business_justification = 'USB-C docking station for hot-desking setup'
          urgency_level = 'Normal' preferred_date = cl_abap_context_info=>get_system_date( ) + 20
          request_status = 'Delivered' request_date = cl_abap_context_info=>get_system_date( ) - 10
          rejection_reason = '' delivery_notes = 'Installed at workstation 15B'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt request_id = request_keys[ 10 ] employee_id = employee_keys[ 20 ] equipment_id = equipment_keys[ 18 ]
          quantity_requested = 1 business_justification = 'Standing desk for health and productivity'
          urgency_level = 'Normal' preferred_date = cl_abap_context_info=>get_system_date( ) + 45
          request_status = 'Rejected' request_date = cl_abap_context_info=>get_system_date( ) - 6
          rejection_reason = 'Furniture budget exceeded for this fiscal year' delivery_notes = ''
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt request_id = request_keys[ 11 ] employee_id = employee_keys[ 11 ] equipment_id = equipment_keys[ 13 ]
          quantity_requested = 1 business_justification = 'Precision mouse for detailed design work'
          urgency_level = 'Normal' preferred_date = cl_abap_context_info=>get_system_date( ) + 7
          request_status = 'Approved' request_date = cl_abap_context_info=>get_system_date( ) - 2
          rejection_reason = '' delivery_notes = 'Ready for pickup from IT desk'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt request_id = request_keys[ 12 ] employee_id = employee_keys[ 12 ] equipment_id = equipment_keys[ 9 ]
          quantity_requested = 1 business_justification = 'Ultra-wide monitor for multi-window development'
          urgency_level = 'Normal' preferred_date = cl_abap_context_info=>get_system_date( ) + 21
          request_status = 'Pending' request_date = cl_abap_context_info=>get_system_date( ) - 1
          rejection_reason = '' delivery_notes = ''
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt request_id = request_keys[ 13 ] employee_id = employee_keys[ 13 ] equipment_id = equipment_keys[ 19 ]
          quantity_requested = 1 business_justification = 'iPad for mobile financial reporting'
          urgency_level = 'Normal' preferred_date = cl_abap_context_info=>get_system_date( ) + 14
          request_status = 'Delivered' request_date = cl_abap_context_info=>get_system_date( ) - 12
          rejection_reason = '' delivery_notes = 'Configured with company apps and delivered'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt request_id = request_keys[ 14 ] employee_id = employee_keys[ 14 ] equipment_id = equipment_keys[ 20 ]
          quantity_requested = 1 business_justification = 'Color printer for financial reports'
          urgency_level = 'Normal' preferred_date = cl_abap_context_info=>get_system_date( ) + 30
          request_status = 'Rejected' request_date = cl_abap_context_info=>get_system_date( ) - 8
          rejection_reason = 'Use central printing services instead' delivery_notes = ''
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt request_id = request_keys[ 15 ] employee_id = employee_keys[ 15 ] equipment_id = equipment_keys[ 3 ]
          quantity_requested = 1 business_justification = 'Backup laptop for remote work'
          urgency_level = 'Normal' preferred_date = cl_abap_context_info=>get_system_date( ) + 28
          request_status = 'Pending' request_date = cl_abap_context_info=>get_system_date( ) - 3
          rejection_reason = '' delivery_notes = ''
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt request_id = request_keys[ 16 ] employee_id = employee_keys[ 16 ] equipment_id = equipment_keys[ 10 ]
          quantity_requested = 1 business_justification = 'Color-accurate monitor for HR presentations'
          urgency_level = 'Normal' preferred_date = cl_abap_context_info=>get_system_date( ) + 14
          request_status = 'Approved' request_date = cl_abap_context_info=>get_system_date( ) - 3
          rejection_reason = '' delivery_notes = 'Delivery next Tuesday'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt request_id = request_keys[ 17 ] employee_id = employee_keys[ 17 ] equipment_id = equipment_keys[ 11 ]
          quantity_requested = 1 business_justification = 'Additional monitor for sales dashboard'
          urgency_level = 'Normal' preferred_date = cl_abap_context_info=>get_system_date( ) + 10
          request_status = 'Delivered' request_date = cl_abap_context_info=>get_system_date( ) - 8
          rejection_reason = '' delivery_notes = 'Set up as secondary display'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt request_id = request_keys[ 18 ] employee_id = employee_keys[ 18 ] equipment_id = equipment_keys[ 4 ]
          quantity_requested = 1 business_justification = 'High-performance laptop for data analysis'
          urgency_level = 'Urgent' preferred_date = cl_abap_context_info=>get_system_date( ) + 5
          request_status = 'Pending' request_date = cl_abap_context_info=>get_system_date( ) - 1
          rejection_reason = '' delivery_notes = ''
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt request_id = request_keys[ 19 ] employee_id = employee_keys[ 19 ] equipment_id = equipment_keys[ 5 ]
          quantity_requested = 1 business_justification = 'Creative workstation for marketing materials'
          urgency_level = 'Normal' preferred_date = cl_abap_context_info=>get_system_date( ) + 21
          request_status = 'Approved' request_date = cl_abap_context_info=>get_system_date( ) - 4
          rejection_reason = '' delivery_notes = 'Special order - 3 weeks delivery'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

        ( client = sy-mandt request_id = request_keys[ 20 ] employee_id = employee_keys[ 20 ] equipment_id = equipment_keys[ 6 ]
          quantity_requested = 1 business_justification = 'Surface laptop for mobile operations work'
          urgency_level = 'Normal' preferred_date = cl_abap_context_info=>get_system_date( ) + 14
          request_status = 'Delivered' request_date = cl_abap_context_info=>get_system_date( ) - 9
          rejection_reason = '' delivery_notes = 'Delivered with docking station setup'
          created_by = sy-uname created_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          local_last_changed_by = sy-uname local_last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) )
          last_changed_at = cl_abap_tstmp=>utclong2tstmp( utclong_current( ) ) )

      ) ).

    ENDMETHOD.


    METHOD if_oo_adt_classrun~main.
    " Main execution method
    TRY.
        out->write( 'Starting test data generation...' ).

        " Step 1: Clear existing data
        out->write( 'Clearing existing data...' ).
        clear_all_data( ).

        " Step 2: Generate UUID keys
        out->write( 'Generating UUID keys...' ).
        generate_keys( ).

        " Validate that keys were generated
        IF lines( employee_keys ) <> 20 OR
           lines( equipment_keys ) <> 20 OR
           lines( inventory_keys ) <> 20 OR
           lines( request_keys ) <> 20 OR
           lines( approval_keys ) <> 20.
          out->write( 'Error: Not all UUID keys were generated properly!' ).
          out->write( |Employee keys: { lines( employee_keys ) }| ).
          out->write( |Equipment keys: { lines( equipment_keys ) }| ).
          out->write( |Inventory keys: { lines( inventory_keys ) }| ).
          out->write( |Request keys: { lines( request_keys ) }| ).
          out->write( |Approval keys: { lines( approval_keys ) }| ).
          RETURN.
        ENDIF.

        out->write( 'UUID keys generated successfully!' ).

        " Step 3: Generate master data first
        out->write( 'Generating employee data...' ).
        generate_employees_data( ).

        out->write( 'Generating equipment data...' ).
        generate_equipment_data( ).

        " Step 4: Generate dependent data
        out->write( 'Generating inventory data...' ).
        generate_inventory_data( ).

        out->write( 'Generating request data...' ).
        generate_requests_data( ).

        out->write( 'Generating approval data...' ).
        generate_approvals_data( ).

        out->write( |Test data generation completed successfully!| ).
        out->write( |Generated 20 records each for:| ).
        out->write( |  - Employees (5 Admins, 5 Managers, 10 Employees)| ).
        out->write( |  - Equipment (6 Laptops, 5 Monitors, 9 Accessories)| ).
        out->write( |  - Inventory records| ).
        out->write( |  - Equipment requests| ).
        out->write( |  - Approval records| ).

      CATCH cx_sy_itab_line_not_found INTO DATA(lx_itab_error).
        out->write( |Table access error: { lx_itab_error->get_text( ) }| ).
        out->write( 'This usually means UUID keys were not generated properly.' ).
        out->write( 'Please check the generate_keys method.' ).

      CATCH cx_root INTO DATA(lx_error).
        out->write( |Error during data generation: { lx_error->get_text( ) }| ).
        out->write( |Data generation failed. Please check the error and try again.| ).

    ENDTRY.
  ENDMETHOD.
ENDCLASS.
