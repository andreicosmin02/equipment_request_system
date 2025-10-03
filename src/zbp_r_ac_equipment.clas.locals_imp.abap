CLASS lhc_inventory DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS setInventoryDefaults FOR DETERMINE ON MODIFY
      IMPORTING keys FOR Inventory~setInventoryDefaults.

    METHODS validateInventory FOR VALIDATE ON SAVE
      IMPORTING keys FOR Inventory~validateInventory.

    METHODS validateUniqueInventory FOR VALIDATE ON SAVE
      IMPORTING keys FOR Inventory~validateUniqueInventory.

ENDCLASS.

CLASS lhc_inventory IMPLEMENTATION.

  METHOD setInventoryDefaults.
    " Read inventory instances of the transferred keys
    READ ENTITIES OF zac_c_equipment IN LOCAL MODE
      ENTITY Inventory
        FIELDS ( CurrentStock ReservedStock MinimumThreshold Location LastUpdated )
        WITH CORRESPONDING #( keys )
      RESULT DATA(inventories)
      FAILED DATA(read_failed).

    " If inventory defaults are already set, do nothing, i.e. remove such instances
    DELETE inventories WHERE CurrentStock IS NOT INITIAL AND
                            MinimumThreshold IS NOT INITIAL AND
                            Location IS NOT INITIAL.
    CHECK inventories IS NOT INITIAL.

    " Else set inventory defaults
    MODIFY ENTITIES OF zac_c_equipment IN LOCAL MODE
      ENTITY Inventory
        UPDATE SET FIELDS
        WITH VALUE #( FOR inventory IN inventories ( %tky = inventory-%tky
                                                     CurrentStock = 1
                                                     ReservedStock = 0
                                                     MinimumThreshold = 0
                                                     Location = 'Main Warehouse'
                                                     LastUpdated = cl_abap_context_info=>get_system_date( ) ) )
      REPORTED DATA(update_reported).

    " Set the changing parameter
    reported = CORRESPONDING #( DEEP update_reported ).

  ENDMETHOD.

  METHOD validateInventory.
    " Read inventory instances of the transferred keys (read-only)
    READ ENTITIES OF zac_c_equipment IN LOCAL MODE
      ENTITY Inventory
        FIELDS ( InventoryID EquipmentID CurrentStock ReservedStock MinimumThreshold Location LastUpdated )
        WITH CORRESPONDING #( keys )
      RESULT DATA(invs)
      FAILED DATA(read_failed).

    LOOP AT invs INTO DATA(inv).

      " 1) CurrentStock must be non-negative
      IF inv-CurrentStock IS NOT INITIAL AND inv-CurrentStock < 0.
        APPEND VALUE #(
          %tky = inv-%tky
          %element-CurrentStock = if_abap_behv=>mk-on
          %msg = new_message_with_text(
                   severity = if_abap_behv_message=>severity-error
                   text = 'Current stock cannot be negative' ) )
        TO reported-inventory.
      ENDIF.

      " 2) ReservedStock must be non-negative
      IF inv-ReservedStock IS NOT INITIAL AND inv-ReservedStock < 0.
        APPEND VALUE #(
          %tky = inv-%tky
          %element-ReservedStock = if_abap_behv=>mk-on
          %msg = new_message_with_text(
                   severity = if_abap_behv_message=>severity-error
                   text = 'Reserved stock cannot be negative' ) )
        TO reported-inventory.
      ENDIF.

      " 3) ReservedStock cannot exceed CurrentStock (if current known)
      IF inv-CurrentStock IS NOT INITIAL AND inv-ReservedStock IS NOT INITIAL AND inv-ReservedStock > inv-CurrentStock.
        APPEND VALUE #(
          %tky = inv-%tky
          %element-ReservedStock = if_abap_behv=>mk-on
          %msg = new_message_with_text(
                   severity = if_abap_behv_message=>severity-error
                   text = 'Reserved stock cannot exceed current stock' ) )
        TO reported-inventory.
      ENDIF.

      " 4) MinimumThreshold must be non-negative (if provided)
      IF inv-MinimumThreshold IS NOT INITIAL AND inv-MinimumThreshold < 0.
        APPEND VALUE #(
          %tky = inv-%tky
          %element-MinimumThreshold = if_abap_behv=>mk-on
          %msg = new_message_with_text(
                   severity = if_abap_behv_message=>severity-error
                   text = 'Minimum threshold cannot be negative' ) )
        TO reported-inventory.
      ENDIF.

      " 5) Location is required
      IF inv-Location IS INITIAL.
        APPEND VALUE #(
          %tky = inv-%tky
          %element-Location = if_abap_behv=>mk-on
          %msg = new_message_with_text(
                   severity = if_abap_behv_message=>severity-error
                   text = 'Location is required' ) )
        TO reported-inventory.
      ENDIF.

      " 6) LastUpdated should not be in the future (simple date check)
      IF inv-LastUpdated IS NOT INITIAL.
        TRY.
            IF inv-LastUpdated > cl_abap_context_info=>get_system_date( ).
              APPEND VALUE #(
                %tky = inv-%tky
                %element-LastUpdated = if_abap_behv=>mk-on
                %msg = new_message_with_text(
                         severity = if_abap_behv_message=>severity-warning
                         text = 'Last updated appears to be in the future' ) )
              TO reported-inventory.
            ENDIF.
          CATCH cx_sy_conversion_error.
            " ignore conversion issues in validation, or optionally warn
        ENDTRY.
      ENDIF.

    ENDLOOP.
  ENDMETHOD.

  METHOD validateUniqueInventory.
    " Ensure only one approval per request (existing persisted drafts)
    READ ENTITIES OF zac_c_equipment in local mode
      ENTITY Inventory
        FIELDS ( EquipmentID InventoryID )
        WITH CORRESPONDING #( keys )
      RESULT DATA(inventories).

    LOOP AT inventories INTO DATA(inventory).
      SELECT SINGLE inventoryid
        FROM zac_t_inv_d
        WHERE equipmentid = @inventory-EquipmentID
          AND inventoryid <> @inventory-InventoryID
        INTO @DATA(existing_inventory).

      IF sy-subrc = 0.
        APPEND VALUE #( %tky = inventory-%tky
                        %msg = new_message_with_text(
                          severity = if_abap_behv_message=>severity-error
                          text = |Equipment already has an inventory. Only one inventory per equipment is allowed. Please discard the equipment and try again!| ) ) TO reported-inventory.

        " Prevent the save
        APPEND VALUE #( %tky = inventory-%tky ) TO failed-inventory.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.


" --------------------------------------------------------------------

CLASS lhc_equipment DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.


    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR Equipment RESULT result.

    METHODS setDefaults FOR DETERMINE ON MODIFY
      IMPORTING keys FOR Equipment~setDefaults.

    METHODS validateEquipment FOR VALIDATE ON SAVE
      IMPORTING keys FOR Equipment~validateEquipment.


ENDCLASS.

CLASS lhc_equipment IMPLEMENTATION.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD setDefaults.
    " Read equipment instances of the transferred keys
    READ ENTITIES OF zac_c_equipment IN LOCAL MODE
      ENTITY Equipment
        FIELDS ( IsActive CurrencyCode )
        WITH CORRESPONDING #( keys )
      RESULT DATA(equipments)
      FAILED DATA(read_failed).

    " If equipment defaults are already set, do nothing, i.e. remove such instances
    DELETE equipments WHERE IsActive IS NOT INITIAL AND CurrencyCode IS NOT INITIAL.
    CHECK equipments IS NOT INITIAL.

    " Else set equipment defaults
    MODIFY ENTITIES OF zac_c_equipment IN LOCAL MODE
      ENTITY Equipment
        UPDATE SET FIELDS
        WITH VALUE #( FOR equipment IN equipments ( %tky = equipment-%tky
                                                    IsActive = abap_true
                                                    CurrencyCode = 'EUR' ) )
      REPORTED DATA(update_reported).

    " Set the changing parameter
    reported = CORRESPONDING #( DEEP update_reported ).

  ENDMETHOD.


  METHOD validateEquipment.
    " Read equipment instances of the transferred keys (read-only)
    READ ENTITIES OF zac_c_equipment IN LOCAL MODE
      ENTITY Equipment
        FIELDS ( EquipmentId EquipmentName UnitPrice CurrencyCode IsActive )
        WITH CORRESPONDING #( keys )
      RESULT DATA(equipments)
      FAILED DATA(read_failed).

    " Validate each equipment
    LOOP AT equipments INTO DATA(equipment).

      " 1) Equipment name is mandatory
      IF equipment-EquipmentName IS INITIAL.
        APPEND VALUE #(
          %tky = equipment-%tky
          %element-EquipmentName = if_abap_behv=>mk-on
          %msg = new_message_with_text(
                   severity = if_abap_behv_message=>severity-error
                   text = 'Equipment name is required' ) )
        TO reported-equipment.
      ENDIF.

      " 2) Unit price must be greater than 0 (adjust if you allow zero)
      IF equipment-UnitPrice IS INITIAL OR equipment-UnitPrice <= 0.
        APPEND VALUE #(
          %tky = equipment-%tky
          %element-UnitPrice = if_abap_behv=>mk-on
          %msg = new_message_with_text(
                   severity = if_abap_behv_message=>severity-error
                   text = 'Unit price must be greater than 0' ) )
        TO reported-equipment.
      ENDIF.

      " 3) Currency code is mandatory and must exist in value help (I_Currency)
      IF equipment-CurrencyCode IS INITIAL.
        APPEND VALUE #(
          %tky = equipment-%tky
          %element-CurrencyCode = if_abap_behv=>mk-on
          %msg = new_message_with_text(
                   severity = if_abap_behv_message=>severity-error
                   text = 'Currency code is required' ) )
        TO reported-equipment.
      ELSE.
        SELECT SINGLE currency
          FROM i_currency
          WHERE currency = @equipment-CurrencyCode
          INTO @DATA(valid_currency).

        IF sy-subrc <> 0.
          APPEND VALUE #(
            %tky = equipment-%tky
            %element-CurrencyCode = if_abap_behv=>mk-on
            %msg = new_message_with_text(
                     severity = if_abap_behv_message=>severity-error
                     text = |Currency code { equipment-CurrencyCode } does not exist| ) )
          TO reported-equipment.
        ENDIF.
      ENDIF.

      " 4) If deactivating equipment -> do a quick reservation check (read-only)
      IF equipment-IsActive = abap_false.
        SELECT SUM( reserved_stock )
          FROM zac_t_inventory
          WHERE equipment_id = @equipment-EquipmentId
          INTO @DATA(inv_agg).

        DATA(total_reserved) = inv_agg.

        IF total_reserved IS NOT INITIAL AND total_reserved > 0.
          APPEND VALUE #(
            %tky = equipment-%tky
            %element-IsActive = if_abap_behv=>mk-on
            %msg = new_message_with_text(
                     severity = if_abap_behv_message=>severity-error
                     text = |Cannot deactivate equipment: reserved stock = { total_reserved }| ) )
          TO reported-equipment.
        ENDIF.
      ENDIF.

    ENDLOOP.
  ENDMETHOD.

ENDCLASS.

*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
