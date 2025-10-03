@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View for Employee'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZAC_P_EMPLOYEE 
  provider contract transactional_query
  as projection on ZAC_C_EMPLOYEE
    //association [0..1] to ZAC_C_EMPLOYEE as _Manager on $projection.ManagerId = _Manager.EmployeeId
{
  key EmployeeId,
  FirstName,
  LastName,
  Email,
  Department,
  EmployeeRole,
  IsActive,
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
  LastChangedAt
  
}
