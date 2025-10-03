CLASS lhc_approval DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS setApprovalDefaults FOR DETERMINE ON MODIFY
      IMPORTING keys FOR Approval~setApprovalDefaults.

    METHODS processApprovalInventory FOR DETERMINE ON SAVE
      IMPORTING keys FOR Approval~processApprovalInventory.

    METHODS validateApproval FOR VALIDATE ON SAVE
      IMPORTING keys FOR Approval~validateApproval.

    METHODS validateUniqueApproval FOR VALIDATE ON SAVE
      IMPORTING keys FOR Approval~validateUniqueApproval.

ENDCLASS.

CLASS lhc_approval IMPLEMENTATION.

  METHOD setApprovalDefaults.
    " Read approval instances of the transferred keys (use Approval projection)
    READ ENTITIES OF zac_c_request IN LOCAL MODE
      ENTITY Approval
        FIELDS ( ApprovalStatus ApprovalDate ApprovalComments )
        WITH CORRESPONDING #( keys )
      RESULT DATA(approvals)
      FAILED DATA(read_failed).

    " If approval status already set, do nothing for those instances
    DELETE approvals WHERE ApprovalStatus IS NOT INITIAL.
    CHECK approvals IS NOT INITIAL.

    " Set defaults: Pending, today, empty comments
    MODIFY ENTITIES OF zac_c_request IN LOCAL MODE
      ENTITY Approval
        UPDATE SET FIELDS
        WITH VALUE #( FOR approval IN approvals (
                          %tky = approval-%tky
                          ApprovalStatus = 'Pending'
                          ApprovalDate = cl_abap_context_info=>get_system_date( )
                          ApprovalComments = '' ) )
      REPORTED DATA(update_reported).

    reported = CORRESPONDING #( DEEP update_reported ).
  ENDMETHOD.

  METHOD validateApproval.
    " Read approval instances passed in keys (use Approval projection)
    READ ENTITIES OF zac_c_request IN LOCAL MODE
      ENTITY Approval
        FIELDS ( ApprovalID RequestID ApproverID ApprovalStatus ApprovalDate ApprovalComments )
        WITH CORRESPONDING #( keys )
      RESULT DATA(approvals)
      FAILED DATA(read_failed).

    LOOP AT approvals INTO DATA(approval).

      " 1) Approver present
      IF approval-ApproverID IS INITIAL.
        APPEND VALUE #( %tky = approval-%tky
                        %element-ApproverID = if_abap_behv=>mk-on
                        %msg = new_message_with_text(
                          severity = if_abap_behv_message=>severity-error
                          text = 'Approver ID is required' ) ) TO reported-approval.
      ELSE.
        " 2) Approver exists & active (read Employee projection by its key)
        READ ENTITIES OF zac_c_employee
          ENTITY Employee
            FIELDS ( EmployeeId IsActive )
            WITH VALUE #( ( %tky-EmployeeId = approval-ApproverID ) )
          RESULT DATA(approver_data)
          FAILED DATA(approver_failed).

        IF lines( approver_data ) = 0.
          APPEND VALUE #( %tky = approval-%tky
                          %element-ApproverID = if_abap_behv=>mk-on
                          %msg = new_message_with_text(
                            severity = if_abap_behv_message=>severity-error
                            text = 'Approver does not exist' ) ) TO reported-approval.
        ELSE.
          READ TABLE approver_data INTO DATA(approver) INDEX 1.
          IF approver-IsActive = abap_false.
            APPEND VALUE #( %tky = approval-%tky
                            %element-ApproverID = if_abap_behv=>mk-on
                            %msg = new_message_with_text(
                              severity = if_abap_behv_message=>severity-error
                              text = 'Approver is not active' ) ) TO reported-approval.
          ENDIF.
        ENDIF.
      ENDIF.

      " 3) ApprovalStatus required and must exist in value help
      IF approval-ApprovalStatus IS INITIAL.
        APPEND VALUE #( %tky = approval-%tky
                        %element-ApprovalStatus = if_abap_behv=>mk-on
                        %msg = new_message_with_text(
                          severity = if_abap_behv_message=>severity-error
                          text = 'Approval status is required' ) ) TO reported-approval.
      ELSE.
        SELECT SINGLE request_status
          FROM zac_vh_status
          WHERE request_status = @approval-ApprovalStatus
          INTO @DATA(valid_status).

        IF sy-subrc <> 0.
          APPEND VALUE #( %tky = approval-%tky
                          %element-ApprovalStatus = if_abap_behv=>mk-on
                          %msg = new_message_with_text(
                            severity = if_abap_behv_message=>severity-error
                            text = 'Invalid approval status' ) ) TO reported-approval.
        ENDIF.
      ENDIF.

      " 4) ApprovalDate required if not pending
      IF approval-ApprovalStatus <> 'Pending' AND approval-ApprovalDate IS INITIAL.
        APPEND VALUE #( %tky = approval-%tky
                        %element-ApprovalDate = if_abap_behv=>mk-on
                        %msg = new_message_with_text(
                          severity = if_abap_behv_message=>severity-error
                          text = 'Approval date is required for approved/rejected status' ) ) TO reported-approval.
      ENDIF.

      " 5) ApprovalDate cannot be in the future
      IF approval-ApprovalDate IS NOT INITIAL AND approval-ApprovalDate > cl_abap_context_info=>get_system_date( ).
        APPEND VALUE #( %tky = approval-%tky
                        %element-ApprovalDate = if_abap_behv=>mk-on
                        %msg = new_message_with_text(
                          severity = if_abap_behv_message=>severity-error
                          text = 'Approval date cannot be in the future' ) ) TO reported-approval.
      ENDIF.

      " 6) Recommend comments for rejected approvals
      IF approval-ApprovalStatus = 'Rejected' AND approval-ApprovalComments IS INITIAL.
        APPEND VALUE #( %tky = approval-%tky
                        %element-ApprovalComments = if_abap_behv=>mk-on
                        %msg = new_message_with_text(
                          severity = if_abap_behv_message=>severity-warning
                          text = 'Comments are recommended for rejected approvals' ) ) TO reported-approval.
      ENDIF.

      " 7) Inventory availability CHECKS only (no updates)
      IF approval-ApprovalStatus = 'Approved'.
        " Read request by key
        READ ENTITIES OF zac_c_request IN LOCAL MODE
          ENTITY Request
            FIELDS ( RequestID EquipmentId QuantityRequested RequestStatus )
            WITH VALUE #( ( %tky-RequestID = approval-RequestID ) )
          RESULT DATA(requests)
          FAILED DATA(req_failed).

        IF lines( requests ) = 0.
          APPEND VALUE #( %tky = approval-%tky
                          %msg = new_message_with_text(
                            severity = if_abap_behv_message=>severity-error
                            text = 'Associated Request not found' ) ) TO reported-approval.
        ELSE.
          READ TABLE requests INTO DATA(req) INDEX 1.

          " Read DB inventory row (read-only) - allowed in VALIDATE
          SELECT SINGLE *
            FROM zac_t_inventory
            WHERE equipment_id = @req-EquipmentId
            INTO @DATA(db_inv).

          IF sy-subrc <> 0.
            APPEND VALUE #( %tky = approval-%tky
                            %msg = new_message_with_text(
                              severity = if_abap_behv_message=>severity-error
                              text = 'Inventory for equipment not found (db)' ) ) TO reported-approval.
          ELSE.
            " Read projection Inventory row by InventoryID to obtain projection fields (no persistence)
            READ ENTITIES OF zac_c_equipment
              ENTITY Inventory
                FIELDS ( InventoryID CurrentStock ReservedStock MinimumThreshold )
                WITH VALUE #( ( InventoryID = db_inv-inventory_id ) )
              RESULT DATA(invs)
              FAILED DATA(inv_failed).

            IF lines( invs ) = 0.
              APPEND VALUE #( %tky = approval-%tky
                              %msg = new_message_with_text(
                                severity = if_abap_behv_message=>severity-error
                                text = 'Inventory projection for found DB row not available' ) ) TO reported-approval.
            ELSE.
              READ TABLE invs INTO DATA(inv) INDEX 1.

              DATA(available) = inv-CurrentStock - inv-ReservedStock.

              IF req-QuantityRequested > available.
                APPEND VALUE #( %tky = approval-%tky
                                %element-ApprovalStatus = if_abap_behv=>mk-on
                                %msg = new_message_with_text(
                                  severity = if_abap_behv_message=>severity-error
                                  text = |Not enough stock. Available: { available }, Requested: { req-QuantityRequested }| ) ) TO reported-approval.
              ELSE.
                DATA(new_reserved)    = inv-ReservedStock + req-QuantityRequested.
                DATA(remaining_after) = inv-CurrentStock - new_reserved.

                IF remaining_after < inv-MinimumThreshold.
                  APPEND VALUE #( %tky = approval-%tky
                                  %msg = new_message_with_text(
                                    severity = if_abap_behv_message=>severity-warning
                                    text = 'Approval will cause stock to drop under Minimum Threshold' ) ) TO reported-approval.
                ENDIF.
              ENDIF.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.

    ENDLOOP.
  ENDMETHOD.

  METHOD validateUniqueApproval.
    " Ensure only one approval per request (existing persisted drafts)
    READ ENTITIES OF zac_c_request in local mode
      ENTITY Approval
        FIELDS ( RequestID ApprovalID )
        WITH CORRESPONDING #( keys )
      RESULT DATA(approvals).

    LOOP AT approvals INTO DATA(approval).
      SELECT SINGLE approvalid
        FROM zac_t_approval_d
        WHERE requestid = @approval-RequestID
          AND approvalid <> @approval-ApprovalID
        INTO @DATA(existing_approval).

      IF sy-subrc = 0.
        APPEND VALUE #( %tky = approval-%tky
                        %msg = new_message_with_text(
                          severity = if_abap_behv_message=>severity-error
                          text = |Request already has an approval. Only one approval per request is allowed. Please discard the request and try again!| ) ) TO reported-approval.

        " Prevent the save
        APPEND VALUE #( %tky = approval-%tky ) TO failed-approval.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD processApprovalInventory.
    " This method is intended to run in a determination/save phase (not in VALIDATE).
    " It performs the inventory updates via EML (MODIFY ENTITIES OF zac_c_equipment ENTITY Inventory).
    " Read approvals passed in keys (same pattern as validate; call this determination during save).
    READ ENTITIES OF zac_c_request IN LOCAL MODE
      ENTITY Approval
        FIELDS ( ApprovalID RequestID ApproverID ApprovalStatus ApprovalDate ApprovalComments )
        WITH CORRESPONDING #( keys )
      RESULT DATA(approvals)
      FAILED DATA(read_failed).

    LOOP AT approvals INTO DATA(approval).

      " Read Request to get EquipmentId and QuantityRequested
      READ ENTITIES OF zac_c_request IN LOCAL MODE
        ENTITY Request
          FIELDS ( RequestID EquipmentId QuantityRequested RequestStatus )
          WITH VALUE #( ( %tky-RequestID = approval-RequestID ) )
        RESULT DATA(requests)
        FAILED DATA(req_failed).

      IF lines( requests ) = 0.
        APPEND VALUE #( %tky = approval-%tky
                        %msg = new_message_with_text(
                          severity = if_abap_behv_message=>severity-error
                          text = 'Associated Request not found' ) ) TO reported-approval.
        CONTINUE.
      ENDIF.

      READ TABLE requests INTO DATA(req) INDEX 1.

      " Use SELECT to find DB inventory row
      SELECT SINGLE *
        FROM zac_t_inventory
        WHERE equipment_id = @req-EquipmentId
        INTO @DATA(db_inv).

      IF sy-subrc <> 0.
        APPEND VALUE #( %tky = approval-%tky
                        %msg = new_message_with_text(
                          severity = if_abap_behv_message=>severity-error
                          text = 'Inventory for equipment not found (db)' ) ) TO reported-approval.
        CONTINUE.
      ENDIF.

      " Read projection inventory row by InventoryID to obtain projection %tky and fields
      READ ENTITIES OF zac_c_equipment
        ENTITY Inventory
          FIELDS ( InventoryID CurrentStock ReservedStock MinimumThreshold )
          WITH VALUE #( ( InventoryID = db_inv-inventory_id ) )
        RESULT DATA(invs)
        FAILED DATA(inv_failed).

      IF lines( invs ) = 0.
        APPEND VALUE #( %tky = approval-%tky
                        %msg = new_message_with_text(
                          severity = if_abap_behv_message=>severity-error
                          text = 'Inventory projection for db row not found' ) ) TO reported-approval.
        CONTINUE.
      ENDIF.

      READ TABLE invs INTO DATA(inv) INDEX 1.

      " Decide by approval state
      CASE approval-ApprovalStatus.

        WHEN 'Approved'.
          DATA(available) = inv-CurrentStock - inv-ReservedStock.

          IF req-QuantityRequested > available.
            APPEND VALUE #( %tky = approval-%tky
                            %element-ApprovalStatus = if_abap_behv=>mk-on
                            %msg = new_message_with_text(
                              severity = if_abap_behv_message=>severity-error
                              text = |Not enough stock. Available: { available }, Requested: { req-QuantityRequested }| ) ) TO reported-approval.
            CONTINUE.
          ENDIF.

          DATA(new_reserved) = inv-ReservedStock + req-QuantityRequested.

          " Optional threshold warning (we keep it as info in reported)
          IF ( inv-CurrentStock - new_reserved ) < inv-MinimumThreshold.
            APPEND VALUE #( %tky = approval-%tky
                            %msg = new_message_with_text(
                              severity = if_abap_behv_message=>severity-warning
                              text = 'Approval will cause stock to drop under Minimum Threshold' ) ) TO reported-approval.
          ENDIF.

          " Perform EML update to increase ReservedStock
          MODIFY ENTITIES OF zac_c_equipment
            ENTITY Inventory
              UPDATE SET FIELDS
              WITH VALUE #(
                ( %tky = inv-%tky
                  ReservedStock = new_reserved
                  LastUpdated   = cl_abap_context_info=>get_system_date( ) ) )
            REPORTED DATA(mod_reported)
            FAILED DATA(mod_failed).

          IF mod_failed IS NOT INITIAL.
            APPEND VALUE #( %tky = approval-%tky
                            %msg = new_message_with_text(
                              severity = if_abap_behv_message=>severity-error
                              text = 'Failed to update inventory reservation' ) ) TO reported-approval.
            CONTINUE.
          ENDIF.

        WHEN 'Rejected'.
          " Release reserved quantity (if any). Ensure not negative.
          IF req-QuantityRequested <= 0.
            CONTINUE.
          ENDIF.

          IF inv-ReservedStock <= 0.
            " nothing to release
            CONTINUE.
          ENDIF.

          IF req-QuantityRequested > inv-ReservedStock.
            " trying to release more than reserved -> set to zero and warn
            DATA(new_reserved_rej) = 0.
            APPEND VALUE #( %tky = approval-%tky
                            %msg = new_message_with_text(
                              severity = if_abap_behv_message=>severity-warning
                              text = 'Releasing more than reserved. ReservedStock will be set to zero.' ) ) TO reported-approval.
          ELSE.
            new_reserved_rej = inv-ReservedStock - req-QuantityRequested.
          ENDIF.

          " EML update to set ReservedStock to new_reserved_rej
          MODIFY ENTITIES OF zac_c_equipment
            ENTITY Inventory
              UPDATE SET FIELDS
              WITH VALUE #(
                ( %tky = inv-%tky
                  ReservedStock = new_reserved_rej
                  LastUpdated   = cl_abap_context_info=>get_system_date( ) ) )
            REPORTED DATA(mod_reported_rej)
            FAILED DATA(mod_failed_rej).

          IF mod_failed_rej IS NOT INITIAL.
            APPEND VALUE #( %tky = approval-%tky
                            %msg = new_message_with_text(
                              severity = if_abap_behv_message=>severity-error
                              text = 'Failed to release inventory reservation' ) ) TO reported-approval.
            CONTINUE.
          ENDIF.

        WHEN OTHERS.
          CONTINUE.

      ENDCASE.

    ENDLOOP.
  ENDMETHOD.

ENDCLASS.


" --------------------------------------------------------------------

CLASS lhc_request DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

*    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
*      IMPORTING keys REQUEST requested_authorizations FOR Request RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR Request RESULT result.

    METHODS setDefaults FOR DETERMINE ON MODIFY
      IMPORTING keys FOR Request~setDefaults.

    METHODS validateRequest FOR VALIDATE ON SAVE
      IMPORTING keys FOR Request~validateRequest.

*    " Early numbering for Request (CREATE)
*    METHODS earlyNumbering_Create FOR NUMBERING
*      IMPORTING entities FOR CREATE Request.

ENDCLASS.

CLASS lhc_request IMPLEMENTATION.

*  METHOD get_instance_authorizations.
*  ENDMETHOD.
  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD setDefaults.
    " Read request instances of the transferred keys
    READ ENTITIES OF zac_c_request IN LOCAL MODE
      ENTITY Request
        FIELDS ( RequestStatus RequestDate UrgencyLevel QuantityRequested )
        WITH CORRESPONDING #( keys )
      RESULT DATA(requests)
      FAILED DATA(read_failed).

    " If request status is already set, do nothing, i.e. remove such instances
    DELETE requests WHERE RequestStatus IS NOT INITIAL.
    CHECK requests IS NOT INITIAL.

    " Else set request defaults
    MODIFY ENTITIES OF zac_c_request IN LOCAL MODE
      ENTITY Request
        UPDATE SET FIELDS
        WITH VALUE #( FOR request IN requests ( %tky = request-%tky
                                                RequestStatus = 'Pending'
                                                RequestDate = cl_abap_context_info=>get_system_date( )
                                                UrgencyLevel = 'Normal'
                                                QuantityRequested = 1 ) )
      REPORTED DATA(update_reported).

    " Set the changing parameter
    reported = CORRESPONDING #( DEEP update_reported ).

  ENDMETHOD.

  METHOD validateRequest.
  " Read request instances of the transferred keys
  READ ENTITIES OF zac_c_request IN LOCAL MODE
    ENTITY Request
      FIELDS ( EmployeeId EquipmentId QuantityRequested )
      WITH CORRESPONDING #( keys )
    RESULT DATA(requests)
    FAILED DATA(read_failed).

  " Check each request
  LOOP AT requests INTO DATA(request).

    " 1. Validate Quantity Requested
    IF request-QuantityRequested IS INITIAL OR request-QuantityRequested <= 0.
      APPEND VALUE #( %tky = request-%tky
                      %element-QuantityRequested = if_abap_behv=>mk-on
                      %msg = new_message_with_text(
                        severity = if_abap_behv_message=>severity-error
                        text = 'Quantity requested must be greater than 0' ) )
        TO reported-request.
    ENDIF.

    " 2. Validate Employee ID exists
    IF request-EmployeeId IS NOT INITIAL.
      READ ENTITIES OF zac_c_employee
        ENTITY Employee
          FIELDS ( EmployeeId IsActive )
          WITH VALUE #( ( %tky-EmployeeId = request-EmployeeId ) )
        RESULT DATA(employee_data)
        FAILED DATA(employee_failed).

      IF lines( employee_data ) = 0.
        " Employee not found
        APPEND VALUE #( %tky = request-%tky
                        %element-EmployeeId = if_abap_behv=>mk-on
                        %msg = new_message_with_text(
                          severity = if_abap_behv_message=>severity-error
                          text = 'Employee does not exist' ) )
          TO reported-request.
      ELSE.
        " Check if employee is active
        READ TABLE employee_data INTO DATA(employee) INDEX 1.
        IF employee-IsActive = abap_false.
          APPEND VALUE #( %tky = request-%tky
                          %element-EmployeeId = if_abap_behv=>mk-on
                          %msg = new_message_with_text(
                            severity = if_abap_behv_message=>severity-error
                            text = 'Employee is not active' ) )
            TO reported-request.
        ENDIF.
      ENDIF.
    ELSE.
      " Employee ID is mandatory
      APPEND VALUE #( %tky = request-%tky
                      %element-EmployeeId = if_abap_behv=>mk-on
                      %msg = new_message_with_text(
                        severity = if_abap_behv_message=>severity-error
                        text = 'Employee ID is required' ) )
        TO reported-request.
    ENDIF.

    " 3. Validate Equipment ID exists
    IF request-EquipmentId IS NOT INITIAL.
      READ ENTITIES OF zac_c_equipment
        ENTITY Equipment
          FIELDS ( EquipmentId IsActive )
          WITH VALUE #( ( %tky-EquipmentId = request-EquipmentId ) )
        RESULT DATA(equipment_data)
        FAILED DATA(equipment_failed).

      IF lines( equipment_data ) = 0.
        " Equipment not found
        APPEND VALUE #( %tky = request-%tky
                        %element-EquipmentId = if_abap_behv=>mk-on
                        %msg = new_message_with_text(
                          severity = if_abap_behv_message=>severity-error
                          text = 'Equipment does not exist' ) )
          TO reported-request.
      ELSE.
        " Check if equipment is active
        READ TABLE equipment_data INTO DATA(equipment) INDEX 1.
        IF equipment-IsActive = abap_false.
          APPEND VALUE #( %tky = request-%tky
                          %element-EquipmentId = if_abap_behv=>mk-on
                          %msg = new_message_with_text(
                            severity = if_abap_behv_message=>severity-error
                            text = 'Equipment is not active' ) )
            TO reported-request.
        ENDIF.
      ENDIF.
    ELSE.
      " Equipment ID is mandatory
      APPEND VALUE #( %tky = request-%tky
                      %element-EquipmentId = if_abap_behv=>mk-on
                      %msg = new_message_with_text(
                        severity = if_abap_behv_message=>severity-error
                        text = 'Equipment ID is required' ) )
        TO reported-request.
    ENDIF.

  ENDLOOP.

ENDMETHOD.

ENDCLASS.
