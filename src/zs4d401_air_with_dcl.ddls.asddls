@AbapCatalog.sqlViewName: 'ZS4D401_28_DCL'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #CHECK 
@EndUserText.label: 'Read A List of Airports with DCL'
@Metadata.ignorePropagatedAnnotations: true
define view ZS4D401_AIR_WITH_DCL as select from /dmo/airport{
    key airport_id as AirportID,
    name as Name,
    city as City,
    country as Country
}
