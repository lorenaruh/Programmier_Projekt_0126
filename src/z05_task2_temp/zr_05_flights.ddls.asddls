@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'cds view'

define view entity ZR_05_FLIGHTS as select from ZI_05_FLIGHTS
{
    key CarrierId,
    key ConnectionId,
    key FlightDate,
    
    
    Price,
    CurrencyCode,
    PlaneTypeId,
    SeatsMax,
    SeatsOccupied,
    OccupancyPercentage
}
