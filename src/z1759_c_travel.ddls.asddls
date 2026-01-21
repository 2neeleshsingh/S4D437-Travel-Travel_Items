@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Flight Travel (Projection)'
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
@Metadata.allowExtensions: true
define root view entity Z1759_C_TRAVEL
  provider contract transactional_query
  as projection on Z1759_R_TRAVEL
{
  key AgencyId,
  key TravelId,
      @Search.defaultSearchElement: true
      Description,
      @Search.defaultSearchElement: true
      @Consumption.valueHelpDefinition: [
          {  entity: { name:    '/DMO/I_Customer_StdVH',
                      element: 'CustomerID' }     } ]
      CustomerId,
      BeginDate,
      EndDate,
      @EndUserText.label: 'Duration (days)'
      duration,
      Status,
      ChangedAt,
      ChangedBy,
      LocChangedAt,

      _TravelItem : redirected to composition child Z1759_C_TravelItem
}
