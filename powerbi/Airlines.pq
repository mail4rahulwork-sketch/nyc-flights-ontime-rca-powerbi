// Power Query (M) for the Airlines table. Reads airlines.csv straight from this public repo (anonymous).
let
    Source = Csv.Document(Web.Contents("https://raw.githubusercontent.com/mail4rahulwork-sketch/nyc-flights-ontime-rca-powerbi/main/data/airlines.csv"), [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
    Typed = Table.TransformColumnTypes(Headers, {{"Carrier", type text}, {"Airline", type text}}, "en-US")
in
    Typed
