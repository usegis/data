# UseGIS data

Street ranges and precinct outlines for all 58 California counties, built from each county's public data. With
them, a website can turn a street address into a voter precinct right in the browser, using the
[precinct-lookup](https://www.npmjs.com/package/precinct-lookup) package, without sending the address anywhere. The
[sample app](https://lookup.usegis.org/) shows each precinct on a map.

Two demo counties from other states sit beside California's: Washoe County, Nevada (`nv/counties/`), and Yuma County,
Arizona (`az/counties/`). They're built by the [street-ranges](https://github.com/usegis/street-ranges) sample build
and not checked for accuracy; their disclaimers say so.

## Download a county

Each [release](https://github.com/usegis/data/releases) has a zip for every county, named by its state and county
number (`ca-41.zip`, `nv-31.zip`), plus one with every county in each state (`ca-all.zip`):

| | Address |
| --- | --- |
| The newest San Mateo files | `https://github.com/usegis/data/releases/latest/download/ca-41.zip` |
| San Mateo as of one release | `https://github.com/usegis/data/releases/download/v1/ca-41.zip` |

A zip unpacks into `ca/counties/41/`, with an `index.json` listing just that county, so the folder works on its own.
Each release's notes name the counties that changed. When a county isn't named, its zip is the same as before, with
the same checksum in the release's `SHA256SUMS`.

## Use the files

```js
import { lookup, remoteSource } from 'precinct-lookup'

const source = remoteSource('https://your.site/ca/counties/')
const answer = await lookup('701 Laurel St, Menlo Park, CA 94025', source)
answer.text  // '44013: San Mateo County'
```

To read the files without hosting them, point `remoteSource()` at a release on GitHub's file host, which lets any
site fetch them: `https://raw.githubusercontent.com/usegis/data/v3/ca/counties/`, or `.../v3/nv/counties/` for
Nevada. Name a release there, as `v3`, so the files don't change under you. A copy on your own site is faster, and
any county's zip unpacks into that layout.

Keep each county's `DISCLAIMER.txt` with its files. The disclaimer gives the county's own words, its sources and how
current they are.

## The files

| File | What it holds |
| --- | --- |
| `ca/counties/index.json` | Each county's name and zipcodes |
| `ca/counties/<county>/streets/<zip>.json` | The street ranges for one zipcode |
| `ca/counties/<county>/shapes/<zip>.json` | The outline of each precinct in that zipcode, as GeoJSON with the precinct as each feature's `id` |
| `ca/counties/<county>/shapes/index.json` | A zipcode for each precinct |
| `ca/counties/<county>/DISCLAIMER.txt` | The county's own words, its sources and how current they are, and any license |

A street range is `[low, high, precinct]`, where `low` and `high` are on one side of the street (both odd or both
even), and the precinct number starts with the county's number: `4144013` is San Mateo's precinct 44013.

An address in two precincts has a range of its own with both. Where two towns in a zipcode have the same address, as
Palos Verdes Dr N does in 90274, that street's ranges are inside each town's name, so check for an object in place of
a list:

```json
"PALOS VERDES DR N": {
  "Palos Verdes Estates": [[3717, 3717, "195050012D"]],
  "Rolling Hills Estates": [[3717, 3717, "195730001A"]]
}
```

## Make ranges from a county's addresses

Some counties publish each address with its precinct. From a list like that, ranges take one step: on each side of
each street, sort the house numbers, and start a new range wherever the precinct changes.

```python
import csv
import json
from collections import defaultdict
from itertools import groupby

sides = defaultdict(list)
with open("addresses.csv", newline="") as f:
    for row in csv.DictReader(f):
        number = int(row["number"])
        sides[row["zip"], row["street"], number % 2].append((number, row["precinct"]))

streets = defaultdict(dict)
for (zipcode, street, _), homes in sorted(sides.items()):
    for precinct, run in groupby(sorted(homes), key=lambda home: home[1]):
        run = list(run)
        streets[zipcode].setdefault(street, []).append([run[0][0], run[-1][0], precinct])

for zipcode, ranges in streets.items():
    with open(f"streets/{zipcode}.json", "w") as f:
        json.dump(ranges, f)
```

Here, `addresses.csv` has the columns `number`, `street`, `zip` and `precinct`, with the street written as
`precinct-lookup`'s `normalizeStreet()` writes it (`OAK CT`, not `Oak Court`), so it matches what people type.

A county's election system can write its street ranges out directly, in the format described in
[Street ranges](https://usegis.org/tools/ranges), and
[usegis.org/convert](https://usegis.org/convert) makes that file from a DFM street extract (`SGMJ001`).

Counties that don't publish their addresses this way are built from their precinct maps, their address points and
Census street ranges. Each county's `DISCLAIMER.txt` names the sources behind its files.

## License

The data is [CC BY 4.0](LICENSE), crediting each county's sources, unless a county's `DISCLAIMER.txt` lists its own
license.
