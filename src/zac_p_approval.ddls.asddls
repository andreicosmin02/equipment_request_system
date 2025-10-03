@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View for approval'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZAC_P_APPROVAL as projection on ZAC_C_APPROVAL
  //association [0..1] to ZAC_C_EMPLOYEE as _Approver on $projection.ApproverID = _Approver.EmployeeId
{
  key ApprovalID,
  RequestID,
  @ObjectModel.text.element: ['ApproverNameDisplay']
  ApproverID,
  _Approver.LastName as ApproverNameDisplay,
  ApprovalStatus,
  ApprovalDate,
  ApprovalComments,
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
  _Approver: redirected to ZAC_P_EMPLOYEE,
  _Request: redirected to parent ZAC_P_REQUEST
}
