# Power BI version

Everything needed to rebuild the report in Power BI is in this folder. The model reads the CSVs in `/data` straight from this public repo with an anonymous web connection, so there is no private data source and no gateway.

| File | What it is |
|---|---|
| `HourlyCarrier.pq` | Hour x airline x airport (main fact table for KPIs, hour and airline visuals) |
| `MonthlyOrigin.pq` | Month x airport |
| `Daily.pq` | One row per day |
| `KnockOn.pq` | On-time % split by whether the same aircraft's earlier flight that day left late |
| `WeatherImpact.pq` | On-time % by weather at the origin airport in the departure hour |
| `Airlines.pq` | Airline names |
| `model.tmdl` | All six tables with their Power Query partitions, the KPI measures (DAX) and the Airlines relationship |

## Rebuild it

**Fastest (Power BI Desktop, TMDL view):** open a blank report, go to **TMDL view**, paste `model.tmdl`, click **Apply**, choose **Anonymous** for the web source, then **Refresh**.

**Step by step:** create six blank queries, paste each `.pq` file into the Advanced Editor with the same name, load, then add the measures from `model.tmdl` (they are in the `KPIs` display folder).

## Page layout (same as the web version)

- KPI cards: Total flights, On-time %, Departed late %, Avg departure delay (min), Cancelled %, Late arrivals from 3 pm+ %
- Line and clustered column: On-time % and Total flights by HourlyCarrier[Hour]
- Line: Monthly on-time % and Monthly cancelled % by MonthlyOrigin[Month]
- Bar: Share of late arrivals by Airlines[Airline] (top 8)
- Bar: Knock-on on-time % by KnockOn[PrevLeg]
- Clustered column: Weather on-time % and Weather share of late % by WeatherImpact[Weather]
- Line: Daily on-time % by Daily[Date]
- Slicers: HourlyCarrier[Origin], Airlines[Airline]

## Numbers it should show (no filters)

| Measure | Value |
|---|---:|
| Total flights | 336,776 |
| On-time % | 76.3% |
| Departed late % | 21.5% |
| Avg departure delay (min) | 15.4 |
| Cancelled % | 2.5% |
| Late arrivals from 3 pm+ % | 59% |

If your rebuild shows these, the measures are right.
