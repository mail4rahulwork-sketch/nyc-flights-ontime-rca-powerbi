"""Build the dashboard tables from the real 2013 NYC flights data.

Source: nycflights13 (Hadley Wickham), all 336,776 flights that departed
JFK, LGA and EWR in 2013, from the US Bureau of Transportation Statistics.
Licence: CC0. Install with:  pip install nycflights13 pandas
Run from the repo root:      python analysis/build_data.py
"""
import nycflights13 as nf
import pandas as pd

OUT = "data/"
f = nf.flights.copy()
f["Date"] = pd.to_datetime(dict(year=f.year, month=f.month, day=f.day))
f["Cancelled"] = f.dep_time.isna().astype(int)
f["Operated"] = 1 - f["Cancelled"]
op = f.arr_delay.notna()
f["OnTime"] = (op & (f.arr_delay <= 15)).astype(int)          # DOT standard: within 15 min
f["ArrLate"] = (op & (f.arr_delay > 15)).astype(int)
f["DepLate"] = (f.dep_delay > 15).fillna(False).astype(int)
f["DepDelayMin"] = f.dep_delay.clip(lower=0).fillna(0)
f["ArrDelayMin"] = f.arr_delay.clip(lower=0).fillna(0)
f["ArrKnown"] = op.astype(int)

# Knock-on: was the same aircraft's earlier NYC departure that day already late?
f = f.sort_values(["tailnum", "Date", "sched_dep_time"])
prev = f.groupby(["tailnum", "Date"])["DepLate"].shift(1)
f["PrevLegLate"] = prev.map({1: "Earlier flight late", 0: "Earlier flight on time"}).fillna("First flight of the day")
f.loc[f.tailnum.isna(), "PrevLegLate"] = "Unknown aircraft"

# Kept small on purpose: Operated = Flights - Cancelled, ArrLate = ArrKnown - OnTime
agg = dict(Flights=("flight", "size"), Cancelled=("Cancelled", "sum"), ArrKnown=("ArrKnown", "sum"),
           OnTime=("OnTime", "sum"), DepLate=("DepLate", "sum"), DepDelayMin=("DepDelayMin", "sum"))

daily = f.groupby("Date").agg(**agg).reset_index()[["Date", "Flights", "Cancelled", "ArrKnown", "OnTime"]]
daily["Date"] = daily.Date.dt.strftime("%Y-%m-%d")
daily.to_csv(OUT + "daily.csv", index=False)

hourly = f.groupby(["hour", "carrier", "origin"]).agg(**agg).reset_index()
hourly.columns = ["Hour", "Carrier", "Origin"] + list(hourly.columns[3:])
hourly.round(0).astype({c: int for c in agg}).to_csv(OUT + "hourly_carrier.csv", index=False)

monthly = f.groupby(["month", "origin"]).agg(**agg).reset_index()
monthly.columns = ["Month", "Origin"] + list(monthly.columns[2:])
monthly.round(0).astype({c: int for c in agg}).to_csv(OUT + "monthly_origin.csv", index=False)

knock = f.groupby(["PrevLegLate", "hour"]).agg(**agg).reset_index().rename(columns={"PrevLegLate": "PrevLeg", "hour": "Hour"})
knock.round(0).astype({c: int for c in agg}).to_csv(OUT + "knock_on.csv", index=False)

# Weather at the origin airport in the scheduled departure hour
w = nf.weather[["origin", "time_hour", "precip", "visib", "wind_speed"]].copy()
m = f.merge(w, on=["origin", "time_hour"], how="left")
def band(r):
    if pd.isna(r.visib): return "No weather record"
    if r.visib < 1: return "Low visibility (<1 mile)"
    if r.precip > 0: return "Rain or snow"
    if r.wind_speed >= 25: return "Strong wind (25+ mph)"
    return "Clear"
m["Weather"] = m.apply(band, axis=1)
wx = m.groupby("Weather").agg(**agg).reset_index()
wx.round(0).astype({c: int for c in agg}).to_csv(OUT + "weather_impact.csv", index=False)

nf.airlines.rename(columns={"carrier": "Carrier", "name": "Airline"}).to_csv(OUT + "airlines.csv", index=False)
print("done", len(f))
