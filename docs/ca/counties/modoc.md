# Modoc County

These files show which voting precinct each Modoc County address is in. Try them in the [precinct
lookup](https://lookup.usegis.org/).

## Where the data comes from

The precinct map is the county's public layer. The addresses are the site addresses the Assessor's Office sent, November
2026, placed on its 2010 parcel map, which it sent in December 2026. The lookup uses both but doesn't post them. About
99.9% of the addresses with a house number are found. A parcel number the 2010 map doesn't have takes the precinct of
the Assessor's block around it, when that block is all in one precinct.

- **County GIS:** https://services6.arcgis.com (modocca)
- **Precinct map:** [map layer](https://services6.arcgis.com/MIuDOWgDqUpHjCEg/arcgis/rest/services/Voting_Precincts___10_14_25_WFL1/FeatureServer/13) (10/25)
- **Addresses:** a file from the county (Assessor's Office), November 2026; used to build the lookup, not posted
- **Parcels:** a file from the county (Assessor's Office), June 2010; used to build the lookup, not posted

How well it matches: 99.9% of the county's site addresses (4,497 of 4,503).

## Download

Modoc's files are [`ca-25.zip`](https://github.com/usegis/data/releases/latest/download/ca-25.zip), from the newest [release](https://github.com/usegis/data/releases). They're free to use under
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), crediting Modoc County, and the zip includes the county's disclaimer.

## Precincts

Modoc County has 23 precincts. Each links to the precinct on the map and is described by the town and streets it covers,
from the Census street map (TIGER 2026).

- [2001](https://lookup.usegis.org/#25-2001): Fort Bidwell, near Twin Lakes and Fee Reservoir
- [4001](https://lookup.usegis.org/#25-4001): Lake City, near Co Rd 15A and Co Rd 15
- [6001](https://lookup.usegis.org/#25-6001): Cedarville, near Middle Alkali Lake and Co Rd 25
- [8001](https://lookup.usegis.org/#25-8001): Eagleville, near Snake Lake and Sworinger Reservoir
- [10001](https://lookup.usegis.org/#25-10001): Parker Creek Rd, Co Rd 58B and Porter Reservoir
- [14001](https://lookup.usegis.org/#25-14001): New Pine Creek, near Cave Lake and Lily Lake
- [16001](https://lookup.usegis.org/#25-16001): Scammon Reservoir, Briles Reservoir and Co Rd 11
- [18001](https://lookup.usegis.org/#25-18001): Daphnedale Park and Alturas, near Householder Reservoir and Enquist Reservoir
- [20001](https://lookup.usegis.org/#25-20001): Alturas, near Smith St and N Warner St
- [26001](https://lookup.usegis.org/#25-26001): Alturas, near W 19th St and N Court St
- [32001](https://lookup.usegis.org/#25-32001): Alturas, near N West C St and W C St
- [32002](https://lookup.usegis.org/#25-32002): Alturas, near Josephine St and E 8th St
- [36001](https://lookup.usegis.org/#25-36001): Co Rd 57, French Reservoir and Pine Creek Reservoir
- [38001](https://lookup.usegis.org/#25-38001): Likely, near Westside Cnl and Warner Mountain Rdg
- [40001](https://lookup.usegis.org/#25-40001): Alturas, near N West St and Co Rd 75
- [41001](https://lookup.usegis.org/#25-41001): California Pines, near Graves Reservoir and Ballard Reservoir
- [42001](https://lookup.usegis.org/#25-42001): Canby, near 46N10 Rd and Hager Basin
- [43001](https://lookup.usegis.org/#25-43001): Overland Rd, Co Rd 71 and California Pines Blvd
- [44001](https://lookup.usegis.org/#25-44001): Adin, near Co Rd 85 and 42N35 Rd
- [46001](https://lookup.usegis.org/#25-46001): Lookout, near Lookout Hackamore Rd and Kramer Reservoir
- [48001](https://lookup.usegis.org/#25-48001): Whitehorse Flat Reservoir, Day Rd and Lorenzo Ranch Rd
- [50001](https://lookup.usegis.org/#25-50001): Newell, near Co Rd 111 and Co Rd 120
- [50002](https://lookup.usegis.org/#25-50002): Co Rd 97, Hackamore Reservoir and Kowolowski Rd

---

[All counties](../gis-data.md) · [Privacy](../../privacy.md)
