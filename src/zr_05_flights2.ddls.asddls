@AbapCatalog.viewEnhancementCategory: [ #NONE ]

@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'Flight'

define root view entity ZR_05_Flights2
  as select from ZI_04_Flight1
  association to zdb_05_currency   as _Currency   on $projection.FlightDate = _Currency.date_

  association [1..1] to ZR_05_Connection as _Connection on  $projection.CarrierId    = _Connection.CarrierId
                                                         and $projection.ConnectionId = _Connection.ConnectionId
  

  
  composition [0..*] of ZR_05_Booking2  as _Bookings


{
  key CarrierId,
  key ConnectionId,
  key FlightDate,
  
  cast(Price as abap.dec(15,2)) as Price,
    case lower(CurrencyCode)
        when 'usd' then division(cast(Price as abap.dec(15,2)), _Currency.usd, 2)
        when 'jpy' then division(cast(Price as abap.dec(15,2)), _Currency.jpy, 2)
        when 'sgd' then division(cast(Price as abap.dec(15,2)),  _Currency.sgd, 2)
        else cast(Price as abap.dec(15,2))
    end as PriceEUR,
    
    case lower(CurrencyCode)
        when 'eur' then round(cast(Price as abap.dec(15,2)) * _Currency.usd, 2)
        when 'jpy' then round(cast(Price as abap.dec(15,2)) / _Currency.jpy * _Currency.usd, 2)
        when 'sgd' then round(cast(Price as abap.dec(15,2)) / _Currency.sgd * _Currency.usd, 2)
        else cast(Price as abap.dec(15,2))
    end as PriceUSD,
      CurrencyCode,
      PlaneTypeId,
      SeatsMax,
      SeatsOccupied,

      SeatsMax - SeatsOccupied                                                                    as AvailableSeats,

      case when SeatsMax - SeatsOccupied = 1 then 1
           else 0
      end                                                                                         as AvailabilityCriticality,

      concat(cast(division(SeatsOccupied * 100, SeatsMax, 2) as abap.char(16)), '%')              as OccupancyPercentage,

//      case when division(SeatsOccupied * 100, SeatsMax, 2) > 90 then 1
//                   when division(SeatsOccupied * 100, SeatsMax, 2) > 75 then 2
//                   when division(SeatsOccupied * 100, SeatsMax, 2) > 0 then 3
//                   else 0
//      end                                                                                         as OccupancyCriticality,

      concat_with_space(cast(CarrierId as abap.char(16)), cast(ConnectionId as abap.char(16)), 1) as FlightName,

      /* Association */
      _Bookings,
      _Connection,

      _Connection.AirportFromId                                                                   as AirportFromId,
      _Connection.AirportToId                                                                     as AirportToId,
      _Connection.DepartureTime                                                                   as DepartureTime,
      _Connection.ArrivalTime                                                                     as ArrivalTime,
      _Connection.Distance                                                                        as Distance,
      _Connection.DistanceUnit                                                                    as DistanceUnit,
      _Connection.TotalDistance as TotalDistance

}

where
  FlightDate > $session.system_date
