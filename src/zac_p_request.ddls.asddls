@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View for Request'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZAC_P_REQUEST 
  provider contract transactional_query
  as projection on ZAC_C_REQUEST
{
  key RequestID,
  @ObjectModel.text.element: ['EmployeeNameDisplay']
  EmployeeID,
  _Employee.LastName as EmployeeNameDisplay,
  @ObjectModel.text.element: ['EquipmentNameDisplay']
  @UI.textArrangement: #TEXT_ONLY
  EquipmentID,
  _Equipment.EquipmentName as EquipmentNameDisplay,
  QuantityRequested,
  BusinessJustification,
  UrgencyLevel,
  UrgencyLevelCriticality,
  PreferredDate,
  RequestStatus,
  RequestDate,
  RejectionReason,
  DeliveryNotes,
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
  _Approvals: redirected to composition child ZAC_P_APPROVAL,
  _Employee: redirected to ZAC_P_EMPLOYEE,
  _Equipment: redirected to ZAC_P_EQUIPMENT
}
