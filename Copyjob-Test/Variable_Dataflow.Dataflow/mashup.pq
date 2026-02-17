[StagingDefinition = [Kind = "FastCopy"]]
section Section1;
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "holidaydatacontainer_DataDestination", IsNewTarget = true], Settings = [Kind = "Manual", AllowCreation = true, ColumnSettings = [Mappings = {[SourceColumnName = "countryOrRegion", DestinationColumnName = "countryOrRegion"], [SourceColumnName = "holidayName", DestinationColumnName = "holidayName"], [SourceColumnName = "normalizeHolidayName", DestinationColumnName = "normalizeHolidayName"], [SourceColumnName = "isPaidTimeOff", DestinationColumnName = "isPaidTimeOff"], [SourceColumnName = "countryRegionCode", DestinationColumnName = "countryRegionCode"], [SourceColumnName = "date", DestinationColumnName = "date"]}], DynamicSchema = false, UpdateMethod = [Kind = "Replace"], TypeSettings = [Kind = "Table"]]]}]
shared holidaydatacontainer = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "25687c1a-1c6a-4711-858c-bf717c84e11d"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "3c33e586-e1ad-4edf-973d-581590ecadc6"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "holidaydatacontainer", ItemKind = "Table"]}[Data],
  #"Filtered rows" = Table.SelectRows(#"Navigation 2", each [countryOrRegion] = Region)
in
  #"Filtered rows";
shared WorkspaceId = let
  Source = Variable.ValueOrDefault("$(/**/dataflow-Variables/WorkspaceId)", "25687c1a-1c6a-4711-858c-bf717c84e11d")
in
Source;
shared LakehouseID = let
Source =
  Variable.ValueOrDefault("$(/\*\*/dataflow-Variables/LakehouseID)",
"3c33e586-e1ad-4edf-973d-581590ecadc6")
in
Source;
shared Region = let
  Source = Variable.ValueOrDefault("$(/**/dataflow-Variables/Region)", "Sweden")
  in
  Source;
shared holidaydatacontainer_DataDestination = let
  Pattern = Fabric.Warehouse([HierarchicalNavigation = null, CreateNavigationProperties = false]),
  Navigation_1 = Pattern{[workspaceId = "25687c1a-1c6a-4711-858c-bf717c84e11d"]}[Data],
  Navigation_2 = Navigation_1{[warehouseId = "5d85e7ed-e5c8-491c-a24a-e794f717bd7c"]}[Data],
  TableNavigation = Navigation_2{[Item = "holidaydatacontainer", Schema = "dbo"]}?[Data]?
in
  TableNavigation;
