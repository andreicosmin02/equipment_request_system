@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View for inventory'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZAC_P_INVENTORY 
  as projection on ZAC_C_INVENTORY
{
  key InventoryID,
  EquipmentID,
  CurrentStock,
  ReservedStock,
  MinimumThreshold,
  Location,
  LastUpdated,
  @Semantics: {
    user.createdBy: true
  }
  CreatedBy,
  @Semantics: {
    systemDateTime.createdAt: true
  }
  CreatedAt,
  @Semantics: {
    user.localInstanceLastChangedBy: true
  }
  LocalLastChangedBy,
  @Semantics: {
    systemDateTime.localInstanceLastChangedAt: true
  }
  LocalLastChangedAt,
  @Semantics: {
    systemDateTime.lastChangedAt: true
  }
  LastChangedAt,
  /* Associations */
  _Equipment: redirected to parent ZAC_P_EQUIPMENT
}
