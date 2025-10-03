@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Request consumption view'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZAC_C_REQUEST as select from zac_t_request
  composition [0..*] of ZAC_C_APPROVAL as _Approvals
  association [1..1] to ZAC_C_EMPLOYEE as _Employee on $projection.EmployeeID = _Employee.EmployeeId
  association [1..1] to ZAC_C_EQUIPMENT as _Equipment on $projection.EquipmentID = _Equipment.EquipmentId
{
  key request_id as RequestID,
  employee_id as EmployeeID,
  equipment_id as EquipmentID,
  quantity_requested as QuantityRequested,
  business_justification as BusinessJustification,
  urgency_level as UrgencyLevel,
  case urgency_level
    when 'Normal'   then 3 
    when 'Urgent'   then 2 
    when 'Critical' then 1
    else 0
  end as UrgencyLevelCriticality,
  
  preferred_date as PreferredDate,
  request_status as RequestStatus,
  request_date as RequestDate,
  rejection_reason as RejectionReason,
  delivery_notes as DeliveryNotes,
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
  _Employee,
  _Equipment,
  _Approvals
}
