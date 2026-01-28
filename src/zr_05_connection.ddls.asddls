@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Connection'
define view entity ZR_05_Connection as select from ZI_05_Connection
{
  key CarrierId,
  key ConnectionId,
  AirportFromId,
  AirportToId,
  DepartureTime,
  ArrivalTime,
  Distance,
  DistanceUnit,
  
  concat(cast(Distance as abap.char(16)), DistanceUnit) as TotalDistance,
  
  
//  Auto generiert
//  DestinationCity,
//  DepartureCity,
  
  /* Associations */
  _Airport_from,
  _Airport_to
}
