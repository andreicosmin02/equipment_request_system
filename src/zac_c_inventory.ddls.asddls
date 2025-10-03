@EndUserText.label: 'Inventory consumption view'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
define view entity ZAC_C_INVENTORY as select from zac_t_inventory
  association to parent ZAC_C_EQUIPMENT as _Equipment on $projection.EquipmentID = _Equipment.EquipmentId
{
  key inventory_id as InventoryID,
  equipment_id as EquipmentID,
  current_stock as CurrentStock,
  reserved_stock as ReservedStock,
  minimum_threshold as MinimumThreshold,
  location as Location,
  last_updated as LastUpdated,
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  @Semantics.systemDateTime.createdAt: true
  created_at as CreatedAt,
  @Semantics.user.localInstanceLastChangedBy: true
  local_last_changed_by as LocalLastChangedBy,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt,
  _Equipment
}
