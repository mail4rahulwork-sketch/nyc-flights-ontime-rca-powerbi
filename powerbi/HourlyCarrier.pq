// Power Query (M) for the HourlyCarrier table. Reads the CSV straight from this public repo (anonymous).
let
    Source = Csv.Document(Web.Contents("https://raw.githubusercontent.com/mail4rahulwork-sketch/nyc-flights-ontime-rca-powerbi/main/data/hourly_carrier.csv"), [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
    Typed = Table.TransformColumnTypes(Headers, {{"Month", Int64.Type}, {"Hour", Int64.Type}, {"Carrier", type text}, {"Origin", type text}, {"Flights", type number}, {"Operated", type number}, {"Cancelled", type number}, {"ArrKnown", type number}, {"OnTime", type number}, {"ArrLate", type number}, {"DepLate", type number}, {"DepDelayMin", type number}, {"ArrDelayMin", type number}}, "en-US")
in
    Typed
