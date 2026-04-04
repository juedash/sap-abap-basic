@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZA28_CONNECTION'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_A28_CONNECTION
  as select from ZA28_CONNECTION
{
  key uuid as UUID,
  key carrier_id as CarrierID,
  key connection_id as ConnectionID,
  airport_from_id as AirportFromID,
  city_from as CityFrom,
  airport_to_id as AirportToID,
  city_to as CityTo,
  departure_time as DepartureTime,
  arrival_time as ArrivalTime,
  distance as Distance,
  @Consumption.valueHelpDefinition: [ {
    entity.name: 'I_UnitOfMeasureStdVH', 
    entity.element: 'UnitOfMeasure', 
    useForValidation: true
  } ]
  distance_unit as DistanceUnit,
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  @Semantics.user.lastChangedBy: true
  last_changed_by as LastChangedBy,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed as LocalLastChanged,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed as LastChanged
}
