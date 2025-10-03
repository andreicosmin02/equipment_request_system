@EndUserText.label: 'Equipment Consumption View'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
@Search.searchable: true
define root view entity ZAC_C_EQUIPMENT as select from zac_t_equipment
  composition [0..*] of ZAC_C_INVENTORY as _Inventory
{
  key equipment_id as EquipmentId,
  @Search.defaultSearchElement: true
  equipment_name as EquipmentName,
  description as Description,
  @Search.defaultSearchElement: true
  category as Category,
  @Semantics.amount.currencyCode: 'CurrencyCode'
  unit_price as UnitPrice,
  @Consumption.valueHelpDefinition: [ {
    entity.name: 'I_Currency', 
    entity.element: 'Currency', 
    useForValidation: true
  } ]
  currency_code as CurrencyCode,
  is_active as IsActive,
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
  _Inventory
}
