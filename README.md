# Space-weather forecasts, as they were issued

`fetch.sh` saves the current forecasts from NOAA's Space Weather Prediction
Center, one file per issue, as `NAME/YEAR/ISSUETIME.txt` (UTC). To judge how
well something could have been predicted, one must know what the forecast said
at the time, and old forecasts are hard to find.

| folder | contents | issued |
|---|---|---|
| `sgarf` | the joint USAF/NOAA report (RSGA): F10.7 and Ap for 3 days | daily, 22:00 |
| `3-day-forecast` | Kp for each 3 hours, 3 days ahead | twice a day |
| `3-day-geomag-forecast` | Ap and Kp, 3 days ahead | daily |
| `27-day-outlook` | F10.7, Ap and largest Kp, 27 days ahead | weekly |
| `45-day-forecast` | F10.7 and Ap, 45 days ahead | daily |

`.github/workflows/save.yml` runs it every evening and morning. The forecasts
are public domain, from <https://services.swpc.noaa.gov/text/>.
