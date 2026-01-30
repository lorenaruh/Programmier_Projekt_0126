@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'Flight'

@Metadata.allowExtensions: true

@Search.searchable: true

define root view entity ZC_05_Flights2
  provider contract transactional_query
  as projection on ZR_05_Flights2

{
      @Search.defaultSearchElement: true
//      @Search.fuzzinessThreshold: 0.7
  key CarrierId,

      @Search.defaultSearchElement: true
//      @Search.fuzzinessThreshold: 0.7
  key ConnectionId,

      @Search.defaultSearchElement: true
//      @Search.fuzzinessThreshold: 0.7
  key FlightDate,

      Price,
      CurrencyCode,
      PlaneTypeId,
      SeatsMax,
      SeatsOccupied,
      OccupancyPercentage,
//      OccupancyCriticality,
      AirportFromId,
      AirportToId,
      DepartureTime,
      ArrivalTime,
      Distance,
      DistanceUnit,
      FlightName,
      AvailableSeats,
      AvailabilityCriticality,
      TotalDistance,
      PriceEUR,
      PriceUSD,
  
      
      _Bookings : redirected to composition child ZC_05_Booking2
}
