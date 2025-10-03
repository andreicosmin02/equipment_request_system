@EndUserText.label: 'Employee consumption view'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
@Search.searchable: true
define root view entity ZAC_C_EMPLOYEE as select from zac_t_employee
  
{
  key employee_id as EmployeeId,
  @Search.defaultSearchElement: true
  first_name as FirstName,
  
  @Search.defaultSearchElement: true
  last_name as LastName,
  
  @Search.defaultSearchElement: true
  email as Email,
  department as Department,
  employee_role as EmployeeRole,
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
  last_changed_at as LastChangedAt
}
