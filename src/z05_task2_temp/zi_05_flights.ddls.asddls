@AbapCatalog.sqlViewName: 'ZI_FLIGHTS'
@AbapCatalog.compiler.compareFilter: true
//@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Flights'

define view ZI_05_FLIGHTS as select from /dmo/flight
    association to /DMO/I_Connection as _Connection on $projection.CarrierId = _Connection.AirlineID
                                                  and $projection.ConnectionId = _Connection.ConnectionID
    association to /dmo/booking as _Booking on $projection.CarrierId = _Booking.carrier_id
                                                and $projection.ConnectionId = _Booking.connection_id
                                                and $projection.FlightDate = _Booking.flight_date
{
  key carrier_id as CarrierId,
  key connection_id as ConnectionId,
  key flight_date as FlightDate,
  //@Semantics.amount.currencyCode: 'CurrencyCode'
  // price as Price,
  currency_code as CurrencyCode,
  plane_type_id as PlaneTypeId,
  seats_max as SeatsMax,
  seats_occupied as SeatsOccupied,
  
  seats_max - seats_occupied as SeatsFree,
  
  @EndUserText.label: 'Occupancy in %'
  @EndUserText.quickInfo: 'Occupancy in %'
  division( seats_occupied * 100, seats_max, 2 ) as OccupancyPercentage,
  
  _Booking.travel_id as TravelId,
  _Booking.booking_id as BookingId,
  _Booking.booking_date as BookingDate,
  _Booking.flight_price as Price,
  
  
  _Connection,
  _Booking
}

where flight_date > $session.system_date

