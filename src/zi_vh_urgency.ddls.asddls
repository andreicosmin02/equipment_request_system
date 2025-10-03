@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Urgency level dropdown'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.resultSet.sizeCategory:#XS 
define view entity ZI_VH_URGENCY as select from zac_vh_urgency
{
  key urgency_level as UrgencyLevel
}
