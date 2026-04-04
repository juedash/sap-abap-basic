@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZA28_CONNECTION'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_A28_CONNECTION
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_A28_CONNECTION
  association [1..1] to ZR_A28_CONNECTION as _BaseEntity on $projection.UUID = _BaseEntity.UUID and $projection.CARRIERID = _BaseEntity.CARRIERID and $projection.CONNECTIONID = _BaseEntity.CONNECTIONID
{
  key UUID,
  key CarrierID,
  key ConnectionID,
  AirportFromID,
  CityFrom,
  AirportToID,
  CityTo,
  DepartureTime,
  ArrivalTime,
  Distance,
  @Consumption: {
    Valuehelpdefinition: [ {
      Entity.Element: 'UnitOfMeasure', 
      Entity.Name: 'I_UnitOfMeasureStdVH', 
      Useforvalidation: true
    } ]
  }
  DistanceUnit,
  @Semantics: {
    User.Createdby: true
  }
  CreatedBy,
  @Semantics: {
    User.Lastchangedby: true
  }
  LastChangedBy,
  @Semantics: {
    Systemdatetime.Localinstancelastchangedat: true
  }
  LocalLastChanged,
  @Semantics: {
    Systemdatetime.Lastchangedat: true
  }
  LastChanged,
  _BaseEntity
}
