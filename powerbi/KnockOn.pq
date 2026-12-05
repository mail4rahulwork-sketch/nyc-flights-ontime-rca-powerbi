// Power Query (M) for the KnockOn table. Reads the CSV straight from this public repo (anonymous).
let
    Source = Csv.Document(Web.Contents("https://raw.githubusercontent.com/mail4rahulwork-sketch/nyc-flights-ontime-rca-powerbi/main/data/knock_on.csv"), [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
    Typed = Table.TransformColumnTypes(Headers, {{"PrevLeg", type text}, {"Hour", Int64.Type}, {"Flights", type number}, {"Operated", type number}, {"Cancelled", type number}, {"ArrKnown", type number}, {"OnTime", type number}, {"ArrLate", type number}, {"DepLate", type number}, {"DepDelayMin", type number}, {"ArrDelayMin", type number}}, "en-US")
in
    Typed
