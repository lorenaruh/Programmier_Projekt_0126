@AbapCatalog.viewEnhancementCategory: [ #NONE ]

@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'Booking'

define view entity ZR_05_Booking2
  as select from ZI_05_Booking2
 

  association        to parent ZR_05_Flights2  as _Flight
    on  $projection.CarrierId    = _Flight.CarrierId
    and $projection.ConnectionId = _Flight.ConnectionId
    and $projection.FlightDate   = _Flight.FlightDate

  association [1..1] to        ZI_01_CustomerVH as _CustomerVH
    on $projection.CustomerId = _CustomerVH.CustomerId
  
  association to zdb_05_currency   as _Currency   on $projection.BookingDate = _Currency.date_

{
  key TravelId,
  key BookingId,

      BookingDate,
      
      @ObjectModel.text.element: [ 'CustomerName' ]
      CustomerId,
      CarrierId,
      ConnectionId,
      FlightDate,
      
      @Semantics.amount.currencyCode: 'CurrencyCode'
      FlightPrice,
      CurrencyCode,

      /* Associations */
      _Flight,
      _CustomerVH.CustomerName as CustomerName,
      _Currency
      
      }
