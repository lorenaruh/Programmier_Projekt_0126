@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Connection'
define view entity ZI_05_Connection
  as select from /dmo/connection

  association [1..1] to ZI_05_airport as _Airport_from on $projection.AirportFromId = _Airport_from.AirportId
  association [1..1] to ZI_05_airport as _Airport_to   on $projection.AirportToId = _Airport_to.AirportId

{
  key carrier_id         as CarrierId,
  key connection_id      as ConnectionId,
      airport_from_id    as AirportFromId,
      airport_to_id      as AirportToId,
      departure_time     as DepartureTime,
      arrival_time       as ArrivalTime,
      distance           as Distance,
      distance_unit      as DistanceUnit,


      @EndUserText.label: 'Destination City'
      @EndUserText.quickInfo: 'Destination City'
      _Airport_to.City   as DestinationCity,

      @EndUserText.label: 'Departure City'
      @EndUserText.quickInfo: 'Departure City'
      _Airport_from.City as DepartureCity,




      /* Association */
      _Airport_from,
      _Airport_to

}
