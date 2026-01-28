@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking'
@Metadata.allowExtensions: true
define view entity ZC_05_Booking2
  as projection on ZR_05_Booking2
{
  key TravelId,
  key BookingId,
      BookingDate,
      
      @Consumption.valueHelpDefinition: [ { entity: { name: 'ZI_01_CustomerVH', element: 'CustomerId' } } ]
      CustomerId,
      CarrierId,
      ConnectionId,
      FlightDate,
      FlightPrice,
      CurrencyCode,
      
      CustomerName,
      
      
      _Flight : redirected to parent ZC_05_Flights2
}
