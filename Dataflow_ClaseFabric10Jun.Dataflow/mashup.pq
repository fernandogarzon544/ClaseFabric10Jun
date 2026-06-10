[StagingDefinition = [Kind = "FastCopy"]]
section Section1;
shared DimChannel = let
  Origen = Lakehouse.Contents(null),
  Navegación = Origen{[workspaceId = "f09ffd03-a10f-4e52-a566-436a2274c223"]}[Data],
  #"Navegación 1" = Navegación{[lakehouseId = "58a8dbfa-9603-401d-b477-9bccaa31790c"]}[Data],
  #"Navegación 2" = #"Navegación 1"{[Id = "DimChannel", ItemKind = "Table"]}[Data],
  #"Encabezados promovidos" = Table.PromoteHeaders(#"Navegación 2", [PromoteAllScalars = true]),
  #"Tipo de columna cambiado" = Table.TransformColumnTypes(#"Encabezados promovidos", {{"ChannelKey", Int64.Type}}, "es"),
  #"Filas en blanco quitadas" = Table.SelectRows(#"Tipo de columna cambiado", each not List.IsEmpty(List.RemoveMatchingItems(Record.FieldValues(_), {"", null})))
in
  #"Filas en blanco quitadas";
