# Why are NYC flights late? On-time performance root cause (Power BI)

![Data](https://img.shields.io/badge/data-real%20public%20data-2ea44f) ![Power BI](https://img.shields.io/badge/Power%20BI-DAX%20%7C%20TMDL-F2C811?logo=powerbi&logoColor=black) ![Python](https://img.shields.io/badge/Python-pandas-3776AB?logo=python&logoColor=white) ![License](https://img.shields.io/badge/license-MIT-blue)

**Live dashboard:** https://mail4rahulwork-sketch.github.io/nyc-flights-ontime-rca-powerbi/

![Dashboard](dashboard.png)

## The business question

Only 3 in 4 flights leaving New York in 2013 arrived on time. An operations head would ask: **is it the weather, the airports, the airlines, or something we can actually fix?**

This is the same question I deal with in delivery and support operations when an SLA slips: before anyone fixes anything, find out where the misses really come from.

## Data

All **336,776 flights** that departed JFK, LaGuardia and Newark in 2013, with hourly weather at each airport. Real data from the US Bureau of Transportation Statistics, packaged as [nycflights13](https://pypi.org/project/nycflights13/) (CC0).

KPI definitions (agreed before building anything):

| KPI | Definition |
|---|---|
| On-time % | Arrived within 15 minutes of schedule (US DOT standard), out of flights with a recorded arrival |
| Departed late % | Left the gate 15+ minutes late, out of flights that operated |
| Cancelled % | No departure time recorded, out of scheduled flights |
| Knock-on | Same aircraft, same day: was its earlier departure from NYC already late? |

## What I found

| | Value |
|---|---:|
| On-time arrival | 76.3% |
| 6 to 7 am departures on time | 89% |
| 9 pm departures on time | 63% |
| Late arrivals that had already left the gate late | 73% |
| On time when the aircraft's earlier flight left late | 39% (vs 73% when it left on time) |
| Late arrivals that happened in clear weather | 84% |
| Late arrivals from flights after 3 pm (43% of flights) | 59% |
| Share of late flights on the 10 worst days | 7% |

1. **Delay builds through the day.** Morning flights are fine. On-time drops almost every hour after 8 am.
2. **The problem starts at the gate, not in the air.** Most late arrivals were late before take-off.
3. **Delays carry over.** One late departure makes the same aircraft's next flight far more likely to be late.
4. **Weather hurts, but it's not the main cause.** Rain or snow cuts on-time to 53%, but bad weather hours are rare. Most late flights happen on clear days.
5. **It's a daily pattern, not a few bad days.** The 10 worst days explain only 7% of late flights.
6. **Three airlines carry over half the late flights.** ExpressJet, JetBlue and United together account for 55% of late arrivals.

## Recommendation

- Treat **afternoon departure punctuality** as the KPI to manage, not just arrival on-time %.
- Add **turnaround buffer** to aircraft rotations that run into the 3 to 9 pm window, where knock-on delays pile up.
- Track a **knock-on rate** (late departures caused by a late earlier leg) by airline every week, and start with the three airlines that carry most of the late flights.
- Don't let weather be the default explanation. It explains a small part of the miss.

The same thinking works for any operation with a daily schedule: courier first-mile pickups, warehouse dispatch waves, support queues. Protect the first wave, and stop delays from carrying into the next one.

## Files

```
├── index.html               # web version of the dashboard (Chart.js, GitHub Pages)
├── dashboard.png            # screenshot
├── powerbi/                 # Power Query (M), TMDL model and DAX measures, rebuild guide
├── analysis/build_data.py   # rebuilds every CSV from the raw nycflights13 data
└── data/
    ├── hourly_carrier.csv   # hour x airline x airport
    ├── monthly_origin.csv   # month x airport
    ├── daily.csv            # one row per day
    ├── knock_on.csv         # earlier-leg status x hour
    ├── weather_impact.csv   # weather band at departure
    └── airlines.csv
```

Reproduce: `pip install nycflights13 pandas` then `python analysis/build_data.py`.

---
Built by Rahul, Business Analyst. [LinkedIn](https://www.linkedin.com/in/rahul-219543159/) · [GitHub](https://github.com/mail4rahulwork-sketch)
