@EndUserText.label: 'Approval consumption view'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZAC_C_APPROVAL as select from zac_t_approval
  association to parent ZAC_C_REQUEST as _Request on $projection.RequestID = _Request.RequestID
  association [0..1] to ZAC_C_EMPLOYEE as _Approver on $projection.ApproverID = _Approver.EmployeeId
{
  key approval_id as ApprovalID,
  request_id as RequestID,
  approver_id as ApproverID,
  approval_status as ApprovalStatus,
  approval_date as ApprovalDate,
  approval_comments as ApprovalComments,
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
  _Request,
  _Approver
}
