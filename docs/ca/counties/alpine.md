# Alpine County

These files show which voting precinct each Alpine County address is in. Try them in the [precinct
lookup](https://lookup.usegis.org/).

## Where the data comes from

The precinct map is the Statewide Database's for the June 2026 primary, made from the precinct information the county
sends the Statewide Database, since the county doesn't publish its own. The Statewide Database adjusts its precinct
shapes to fit Census blocks, so its lines can differ from the county's own along precinct edges. The addresses are site
addresses on the county's public parcel layer, each parcel's middle standing in for the home. A precinct layer next to
the parcels would let the lookup use the county's own lines.

- **Statewide Database precinct map:** [download](https://statewidedatabase.org/pub/data/P26/c003/mprec_003_p26_v01.geojson.zip)
- **County GIS:** https://services1.arcgis.com (AlpineCounty)
- **Precinct map:** available from the county on request
- **Parcels:** [map layer](https://services1.arcgis.com/9z9tEfqo0TExR9C8/arcgis/rest/services/AlpineCountyParcels_Viewer/FeatureServer/0)
- **Road ranges:** [map layer](https://services1.arcgis.com/9z9tEfqo0TExR9C8/arcgis/rest/services/CountyStreets911_22_23/FeatureServer/1)

How well it matches: 99.9% of the county's parcel addresses (all 1,299); on SWDB's map.

## Download

Alpine's files are [`ca-02.zip`](https://github.com/usegis/data/releases/latest/download/ca-02.zip), from the newest [release](https://github.com/usegis/data/releases). They're free to use under
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), crediting Alpine County, and the zip includes the county's disclaimer.

## Precincts

Alpine County has 5 precincts. Each links to the precinct on the map and is described by the town and streets it covers,
from the Census street map (TIGER 2026).

- [1](https://lookup.usegis.org/#02-1): Markleeville, near Lp Canyon Rd and Upper Sunset Lake
- [2](https://lookup.usegis.org/#02-2): Alpine Village, near Blue Lakes Rd and Lost Lakes
- [3](https://lookup.usegis.org/#02-3): Alpine Village, near Old State Hwy 88 and Carson River Rd
- [4](https://lookup.usegis.org/#02-4): Bear Valley and Kirkwood, near Highland Lakes and Lake Alpine
- [5](https://lookup.usegis.org/#02-5): Mesa Vista, near Emigrant Trl and Foothill Rd

---

[All counties](../gis-data.md) · [Privacy](../../privacy.md)
