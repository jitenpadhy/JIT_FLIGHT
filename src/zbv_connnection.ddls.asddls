@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Connection basic view'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@Search.searchable: true
define view entity zbv_Connnection
  as select from /dmo/connection
  association [1..*] to zbv_flight  as _Flight  on  $projection.CarrierId    = _Flight.CarrierId
                                                and $projection.ConnectionId = _Flight.ConnectionId
  association [1..1] to zbv_carrier as _Carrier on  $projection.CarrierId = _Carrier.CarrierId
{
      @Search.defaultSearchElement: true
      @ObjectModel.text.association: '_Carrier'
  key carrier_id      as CarrierId,
      @Search.defaultSearchElement: true
  key connection_id   as ConnectionId,
      @UI.selectionField: [{ position: 10 }]
      @Search.defaultSearchElement: true
      @Consumption.valueHelpDefinition: [{ entity.name:  'zbv_airport' , entity.element: 'Name'  }]
      airport_from_id as AirportFromId,
      @Search.defaultSearchElement: true
      @UI.selectionField: [{ position: 20 }]
      @Consumption.valueHelpDefinition: [{ entity.name:  'zbv_airport' , entity.element: 'Name' }
                                           ]
      airport_to_id   as AirportToId,
      departure_time  as DepartureTime,
      arrival_time    as ArrivalTime,
      @Semantics.quantity.unitOfMeasure: 'DistanceUnit'
      distance        as Distance,
      distance_unit   as DistanceUnit,
      @Search.defaultSearchElement: true
      _Flight,
      @Search.defaultSearchElement: true
      _Carrier
}
