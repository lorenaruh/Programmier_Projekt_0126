@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View'
@Metadata.allowExtensions: true
define root view entity ZC_05_BOOKING
  as select from ZR_05_BOOKING
{
  key booking_id,
  key TravelId,
      CarrierId,
      CarrierName,
      ConnectionId,
      FlightDate,
      Price,
      CurrencyCode,
      PlaneTypeId,
      SeatsMax,
      SeatsOccupied,
      SeatsFree,
      OccupancyPercentage,
      AgencyId,
      CustomerId,
      _Travel.begin_date    as BeginDate,
      _Travel.end_date      as EndDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      _Travel.booking_fee   as BookingFee,
      
      @Semantics.user.createdBy: true
      _Travel.createdby     as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      _Travel.createdat     as CreatedAt,
      @Semantics.user.lastChangedBy: true
      _Travel.lastchangedby as LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      _Travel.lastchangedat as LastChangedAt,
      /* Associations */
      _Carrier,
      _Connection,
      _Flight,
      _Travel
}
