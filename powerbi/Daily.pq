// Power Query (M) for the Daily table. Reads daily.csv straight from this public repo (anonymous).
let
    Source = Csv.Document(Web.Contents("https://raw.githubusercontent.com/mail4rahulwork-sketch/nyc-flights-ontime-rca-powerbi/main/data/daily.csv"), [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
    Typed = Table.TransformColumnTypes(Headers, {{"Date", type date}, {"Flights", Int64.Type}, {"Cancelled", Int64.Type}, {"ArrKnown", Int64.Type}, {"OnTime", Int64.Type}}, "en-US")
in
    Typed
