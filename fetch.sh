#!/bin/sh
# Save today's space-weather forecasts from NOAA's Space Weather Prediction
# Center, which keeps only the latest of each at this address. Files are named
# by their own issue time, so running again adds nothing that is already there.
B=https://services.swpc.noaa.gov/text
cd "$(dirname "$0")" || exit 1
failed=0
for name in sgarf 3-day-forecast 3-day-geomag-forecast 27-day-outlook 45-day-forecast; do
  new=$(mktemp)
  if ! curl -sf --retry 3 --max-time 60 -o "$new" "$B/$name.txt" || [ ! -s "$new" ]; then
    echo "could not get $name"; failed=1; rm -f "$new"; continue
  fi
  # ":Issued: 2026 Dec 18 2200 UTC" becomes 2026-12-18T2200
  issued=$(sed -n 's/^:Issued: *\([0-9]\{4\}\) \([A-Z][a-z][a-z]\) *\([0-9]*\) *\([0-9]*\).*/\1 \2 \3 \4/p' "$new" | head -n 1 |
    awk '{m = (index("JanFebMarAprMayJunJulAugSepOctNovDec", $2) + 2) / 3; printf "%d-%02d-%02dT%04d", $1, m, $3, $4}')
  [ -n "$issued" ] || { echo "$name: no issue time, using the clock"; issued=$(date -u +%Y-%m-%dT%H%M); }
  to=$name/$(echo "$issued" | cut -c1-4)/$issued.txt
  mkdir -p "$(dirname "$to")"
  if [ -f "$to" ]; then rm -f "$new"; else mv "$new" "$to"; chmod 644 "$to"; echo "saved $to"; fi
done
exit $failed
