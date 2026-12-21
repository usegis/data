# Mono County

These files show which voting precinct each Mono County address is in. Try them in the [precinct
lookup](https://lookup.usegis.org/).

## Where the data comes from

Both the precinct map and the addresses come from the county's own public map layers, which the lookup reads again each
time it's rebuilt. When the county updates either layer, the lookup follows without anyone sending a file.

- **County GIS:** https://gis.mono.ca.gov
- **Precinct map:** [map layer](https://gis.mono.ca.gov/webgis/rest/services/OpenData/Districts/MapServer/22) (6/24)
- **Addresses:** [map layer](https://gis.mono.ca.gov/webgis/rest/services/OpenData/e911/MapServer/2)

How well it matches: 99.9% of the county's address points (9,150 of 9,152).

## Download

Mono's files are [`ca-26.zip`](https://github.com/usegis/data/releases/latest/download/ca-26.zip), from the newest [release](https://github.com/usegis/data/releases). They're free to use under
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), crediting Mono County, and the zip includes the county's disclaimer.

## Precincts

Mono County has 12 precincts. Each links to the precinct on the map and is described by the town and streets it covers,
from the Census street map (TIGER 2026).

- [1](https://lookup.usegis.org/#26-1): Coleville and Topaz, near Mill Canyon Rd and Topaz Lake
- [3](https://lookup.usegis.org/#26-3): Bridgeport and Twin Lakes, near Twin Lakes Rd and Twin Lakes
- [4](https://lookup.usegis.org/#26-4): Benton and Chalfant, near Highway 6 and Fish Slough Rd
- [5](https://lookup.usegis.org/#26-5): June Lake, near 2S10 and Waugh Lake
- [6](https://lookup.usegis.org/#26-6): Mono City and Lee Vining, near Mc Pherson Grade and Conness Lakes
- [7](https://lookup.usegis.org/#26-7): McGee Creek and Aspen Springs, near Hilton Creek Lakes and Owens Gorge Rd
- [8](https://lookup.usegis.org/#26-8): Mammoth Lakes, near 1517 and Adobe Lake
- [9](https://lookup.usegis.org/#26-9): Mammoth Lakes, near 3S89 Rd and Canyon Blvd
- [10](https://lookup.usegis.org/#26-10): Mammoth Lakes, near Old Mammoth Rd and Meridian Blvd
- [11](https://lookup.usegis.org/#26-11): Paradise and Swall Meadows, near Lower Rock Creek Rd and Gorge Rd
- [12](https://lookup.usegis.org/#26-12): Mammoth Lakes, near Dry Creek Rd and Forest Trl
- [13](https://lookup.usegis.org/#26-13): Mammoth Lakes, near Hot Creek Hatchery Rd and Sherwin Lakes

---

[All counties](../gis-data.md) · [Privacy](../../privacy.md)
