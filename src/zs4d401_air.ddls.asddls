@AbapCatalog.sqlViewName: 'ZS4D401_28_AIR'
@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Read A List of Airports'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType: {
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view ZS4D401_AIR
    as select from /dmo/airport
{
    key airport_id as AirportID,
    name as Name,
    city as City,
    country as Country
}
