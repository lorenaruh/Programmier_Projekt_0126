@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_05_Booking
  as select from /dmo/booking
  association to /dmo/flight       as _Flight     on  $projection.CarrierId    = _Flight.carrier_id
                                                  and $projection.ConnectionId = _Flight.connection_id
                                                  and $projection.FlightDate   = _Flight.flight_date
  association to /DMO/I_Connection as _Connection on  $projection.CarrierId    = _Connection.AirlineID
                                                  and $projection.ConnectionId = _Connection.ConnectionID
  association to /dmo/travel       as _Travel     on  $projection.TravelId   = _Travel.travel_id
                                                  and $projection.CustomerId = _Travel.customer_id
  association to /dmo/carrier      as _Carrier    on  $projection.CarrierId = _Carrier.carrier_id
{
  key booking_id,
  key travel_id                                                      as TravelId,
      carrier_id                                                     as CarrierId,
      _Carrier.name                                                  as CarrierName,
      connection_id                                                  as ConnectionId,
      flight_date                                                    as FlightDate,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      _Travel.total_price                                            as Price,
      _Travel.currency_code                                          as CurrencyCode,
      _Travel.agency_id                                              as AgencyId,
      _Travel.customer_id                                            as CustomerId,

      _Flight.plane_type_id                                          as PlaneTypeId,
      _Flight.seats_max                                              as SeatsMax,
      _Flight.seats_occupied                                         as SeatsOccupied,

      _Flight.seats_max - _Flight.seats_occupied                     as SeatsFree,

      booking_date                                                   as BookingDate,

      @EndUserText.label: 'Occupancy in %'
      @EndUserText.quickInfo: 'Occupancy in %'
      division( _Flight.seats_occupied * 100, _Flight.seats_max, 2 ) as OccupancyPercentage,
      

      _Connection,
      _Flight,
      _Travel,
      _Carrier
}
where
  flight_date > $session.system_date
//group by carrier_id
