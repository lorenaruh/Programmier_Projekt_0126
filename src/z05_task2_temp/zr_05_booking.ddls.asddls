@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'zr booking'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZR_05_BOOKING as select from ZI_05_Booking
association to zdb_05_currency   as _Currency   on $projection.BookingDate = _Currency.date_
{
    key booking_id,
    key TravelId,
    CarrierId,
    CarrierName,
    ConnectionId,
    FlightDate,
    @Semantics.amount.currencyCode: 'CurrencyCode' 
    cast(Price as abap.dec(15,2)) as Price,
    case lower(CurrencyCode)
        when 'usd' then division(cast(Price as abap.dec(15,2)), _Currency.usd, 2)
        when 'jpy' then division(cast(Price as abap.dec(15,2)), _Currency.jpy, 2)
        when 'sgd' then division(cast(Price as abap.dec(15,2)),  _Currency.sgd, 2)
        else cast(Price as abap.dec(15,2))
    end as PriceEUR,
    case lower(CurrencyCode)
        when 'eur' then cast(Price as abap.dec(15,2)) * _Currency.usd
        when 'jpy' then cast(Price as abap.dec(15,2)) / _Currency.jpy * _Currency.usd
        when 'sgd' then cast(Price as abap.dec(15,2)) / _Currency.sgd * _Currency.usd
        else cast(Price as abap.dec(15,2))
    end as PriceUSD,
    CurrencyCode,
    PlaneTypeId,
    SeatsMax,
    SeatsOccupied,
    SeatsFree,
    OccupancyPercentage,
    AgencyId,
    CustomerId,
    BookingDate,
    _Currency.usd as usd,
    _Currency.jpy as jpy,
    _Currency.sgd as sgd,
    /* Associations */
    _Carrier,
    _Connection,
    _Flight,
    _Travel,
    _Currency
}
