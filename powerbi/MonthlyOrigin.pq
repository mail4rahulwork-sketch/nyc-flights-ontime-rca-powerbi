// Power Query (M) for the MonthlyOrigin table. Reads monthly_origin.csv straight from this public repo (anonymous).
let
    Source = Csv.Document(Web.Contents("https://raw.githubusercontent.com/mail4rahulwork-sketch/nyc-flights-ontime-rca-powerbi/main/data/monthly_origin.csv"), [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
    Typed = Table.TransformColumnTypes(Headers, {{"Month", Int64.Type}, {"Origin", type text}, {"Flights", Int64.Type}, {"Cancelled", Int64.Type}, {"ArrKnown", Int64.Type}, {"OnTime", Int64.Type}, {"DepLate", Int64.Type}, {"DepDelayMin", Int64.Type}}, "en-US")
in
    Typed
