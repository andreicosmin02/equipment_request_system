@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Request status dropdown'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.resultSet.sizeCategory:#XS 

define view entity ZI_VH_STATUS as select from zac_vh_status
{
  key request_status as RequestStatus
}
