# Siskiyou County

These files show which voting precinct each Siskiyou County address is in. Try them in the [precinct
lookup](https://lookup.usegis.org/).

## Where the data comes from

The precinct map is the county's own Election Precincts 2022 layer, with pieces of the Statewide Database's map for the
June 2026 primary in three precincts that map doesn't have, 1028 (Panther Meadows), 1030 (Edgewood 1) and 3028
(Haystack), which hold almost no addresses. The Statewide Database adjusts its precinct shapes to fit Census blocks, so
its lines can differ from the county's own along precinct edges. The street ranges come from the Registrar's street
guide, which lists each street range with its precinct; the county's public address points and the map fill in streets
the guide doesn't list. The layer shows Dunsmuir and Weed as areas with no precinct number. Where the street guide puts
most of a Census block's addresses in another precinct, the outline follows the guide, which is how Dunsmuir's 2101 and
2102 and Weed's 3111 and 3112 are drawn. Those numbers in the layer would let it stand on its own.

- **Statewide Database precinct map:** [download](https://statewidedatabase.org/pub/data/P26/c093/mprec_093_p26_v01.geojson.zip)
- **County GIS:** https://services3.arcgis.com (siskiyou)
- **Precinct map:** [map layer](https://services3.arcgis.com/JmPiYilyU1x5zuxM/arcgis/rest/services/ElectionPrecincts2022/FeatureServer/108) (June 2022, patched with SWDB's pieces)
- **Street guide:** a file from the county (Registrar, street guide), December 2026; used to build the lookup, not posted
- **Addresses:** [map layer](https://services3.arcgis.com/JmPiYilyU1x5zuxM/arcgis/rest/services/Siskiyou_County_Public_Address_Points/FeatureServer/0)

How well it matches: 99.81%, against the Registrar's street guide (20,008 of 20,046 address points on its streets).

## Download

Siskiyou's files are [`ca-47.zip`](https://github.com/usegis/data/releases/latest/download/ca-47.zip), from the newest [release](https://github.com/usegis/data/releases). They're free to use under
[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), crediting Siskiyou County, and the zip includes the county's disclaimer.

## Precincts

Siskiyou County has 85 precincts. Each links to the precinct on the map, with its name from the county in bold, and is
described by the town and streets it covers, from the Census street map (TIGER 2026).

- [1001](https://lookup.usegis.org/#47-1001): **Bogus**, Ager Beswick Rd, Copco Lake and Patricia Ave
- [1002](https://lookup.usegis.org/#47-1002): **Montague 2**, Airport Willow Creek Rd, Muttoon Gulch and Paradise Craggy Mountain Rd
- [1003](https://lookup.usegis.org/#47-1003): **Willow Creek**, York Rd, Ager Rd and Montague Ager Rd
- [1004](https://lookup.usegis.org/#47-1004): **Copco**, Iron Gate Lake Rd, Copco Rd and Fall Creek Rd
- [1005](https://lookup.usegis.org/#47-1005): **Iron Gate**, Lakeview Rd, Desavado Rd and Lake Cove Rd
- [1006](https://lookup.usegis.org/#47-1006): **Hawkinsville 1**, Anderson Grade Rd and Yreka Ager Rd
- [1007](https://lookup.usegis.org/#47-1007): **Dorris 2**, Highway 161, Dorris Brownell Rd and Lower Klamath Lake
- [1008](https://lookup.usegis.org/#47-1008): **Grass Lake**, Antelope Creek Lakes, Rainbow Lake and Usfs 42 N16
- [1009](https://lookup.usegis.org/#47-1009): **Macdoel**, Mount Hebron and Macdoel, near Gillem Lakes and Usfs 44 N 01
- [1010](https://lookup.usegis.org/#47-1010): **McCloud 1**, McCloud, near Delphic Rd and Scala Ln S
- [1011](https://lookup.usegis.org/#47-1011): **McCloud 2**, McCloud, near Timber Country Ranch Rd and E Colombero Dr
- [1014](https://lookup.usegis.org/#47-1014): **Pondosa**, Whitehorse Flat Reservoir, Old Camp Two Rd and White Deer Lake
- [1015](https://lookup.usegis.org/#47-1015): **McCloud 3**, McCloud, near Wintu Glacier and Highway 89
- [1020](https://lookup.usegis.org/#47-1020): **Tulelake 2**, Highway 139, Tule Lake Sump and Hill Rd
- [1021](https://lookup.usegis.org/#47-1021): **Klamathon**, Anderson Grade, Klamathon Rd and Cougar St
- [1022](https://lookup.usegis.org/#47-1022): **Tennant**, Tennant, near Usfs 43 N06 and Usfs 43 N33
- [1023](https://lookup.usegis.org/#47-1023): **Little Shasta A**, Ball Mountain Little Shasta Rd, Cedar Lake and Harry Cash Rd
- [1024](https://lookup.usegis.org/#47-1024): **Shasta River 2**, Montague Grenada Rd, Bowen Centers Rd and De Soza Ln
- [1026](https://lookup.usegis.org/#47-1026): **Big Springs**, Barton Lake, Salt Lake and Big Springs Lake
- [1027](https://lookup.usegis.org/#47-1027): **Montague 4**, Gregory Mountain Rd, Holcomb Rd and Montague Grenada Rd
- [1032](https://lookup.usegis.org/#47-1032): **Greenhorn 6**, Yreka, near S Phillipe Ln and Fiock Rd
- [1105](https://lookup.usegis.org/#47-1105): **Dorris 1**, Dorris, near W 3rd St and W 1st St
- [1110](https://lookup.usegis.org/#47-1110): **Montague 1**, Montague, near Webb St and S 4th St
- [1117](https://lookup.usegis.org/#47-1117): **Tulelake 1**, Tulelake, near G St and E St
- [2001](https://lookup.usegis.org/#47-2001): **Butteville**, Eddy Creek Rd, Little Crater Lake and Dobkins Lake
- [2002](https://lookup.usegis.org/#47-2002): **Hammond**, Elderberry Dr, Black Bear Loop and Fuller Dr
- [2003](https://lookup.usegis.org/#47-2003): **Springs**, Stewart Springs Rd, Red Fir Loop and Shepherd's Way
- [2009](https://lookup.usegis.org/#47-2009): **Dunsmuir 3**, Dunsmuir, near Soda Creek Rd and Castle Lake
- [2014](https://lookup.usegis.org/#47-2014): **Mt Shasta 3**, Dunsmuir, near W A Barr Rd and Toad Lake
- [2015](https://lookup.usegis.org/#47-2015): **Mt Shasta 5**, Dunsmuir, near Everitt Memorial Hwy and Ski Park Hwy
- [2017](https://lookup.usegis.org/#47-2017): **Black Butte**, Whitney Glacier, Black Butte Lookout Rd and Clarence King Lake
- [2019](https://lookup.usegis.org/#47-2019): **Kinstrey**, Pine Grove Dr, Abrams Lake and Davis Place Rd
- [2101](https://lookup.usegis.org/#47-2101): Dunsmuir, near Dunsmuir Ave and Upper Soda Rd
- [2102](https://lookup.usegis.org/#47-2102): **City of Dunsmuir**, Dunsmuir, near Mott Airport Rd and Butterfly Ave
- [2110](https://lookup.usegis.org/#47-2110): **Mt Shasta 1**, Mount Shasta, near Spring Hill Dr and N Mount Shasta Blvd
- [2111](https://lookup.usegis.org/#47-2111): **Mt Shasta 2**, Mount Shasta, near N Adams Dr and N Washington Dr
- [2115](https://lookup.usegis.org/#47-2115): **Mt Shasta 4**, Mount Shasta, near S Mount Shasta Blvd and Old McCloud Rd
- [3001](https://lookup.usegis.org/#47-3001): **Edgewood**, Edgewood and Lake Shastina, near Sewage Disposal Pond and Old Hwy 99
- [3002](https://lookup.usegis.org/#47-3002): **Gazelle**, Gazelle, near Big Lake and Freeway Lake
- [3004](https://lookup.usegis.org/#47-3004): **Grenada**, Grenada, near Old Hwy 99 S and Cram Gulch Rd
- [3006](https://lookup.usegis.org/#47-3006): **Lake Shastina M**, Lake Shastina, near Mountain Wood Dr and Archer Rd
- [3007](https://lookup.usegis.org/#47-3007): **Lake Shastina E**, Lake Shastina, near Hogan Dr and Palmer Dr
- [3008](https://lookup.usegis.org/#47-3008): **Little Shasta B**, Steamboat Lake, Bass Lake and Trout Lake
- [3009](https://lookup.usegis.org/#47-3009): **Mayten**, Lake Shastina, near E Louie Rd and Little Spring Creek
- [3013](https://lookup.usegis.org/#47-3013): **Warren**, Weed and Edgewood, near Hoy Rd and Mill Pond
- [3014](https://lookup.usegis.org/#47-3014): **Sisson**, Deetz Rd, Summit Dr and N Old Stage Rd
- [3021](https://lookup.usegis.org/#47-3021): **Weed 3**, N Old Stage Rd, College Ave and Rancho Pio Rd
- [3026](https://lookup.usegis.org/#47-3026): **Montague 3**, Bass Lake and River Ranch Rd
- [3111](https://lookup.usegis.org/#47-3111): **City of Weed**, Weed, near Black Butte Lookout Dr and Hillside Dr
- [3112](https://lookup.usegis.org/#47-3112): Weed, near Highway 265 and Shastina Dr
- [4028](https://lookup.usegis.org/#47-4028): **Yreka U**, Near Anderson Grade Rd
- [4030](https://lookup.usegis.org/#47-4030): **Forest Mountain**, Yreka, near Schulmeyer Rd and Walters Ln
- [4110](https://lookup.usegis.org/#47-4110): **Yreka 1**, Yreka, near N Foothill Dr and Juniper Dr
- [4112](https://lookup.usegis.org/#47-4112): **Yreka 2**, Yreka, near Yama St and W Miner St
- [4115](https://lookup.usegis.org/#47-4115): **Yreka 3**, Yreka, near Apsuun Rd and Greenhorn Reservoir
- [4116](https://lookup.usegis.org/#47-4116): **Yreka 4**, Yreka, near South St and Lane St
- [4118](https://lookup.usegis.org/#47-4118): **Yreka 5**, Yreka, near Meadowlark Ln and Turre St
- [4121](https://lookup.usegis.org/#47-4121): **Yreka 6**, Yreka, near Osgood Mine Rd and Northridge Dr
- [5001](https://lookup.usegis.org/#47-5001): **Callahan**, Jackson Lake, East Boulder Lake and Eaton Lakes
- [5002](https://lookup.usegis.org/#47-5002): **Cecilville**, Lower Caribou Lake, Russian Lake and Caribou Lake
- [5003](https://lookup.usegis.org/#47-5003): **Greenview**, Greenview, near Oro Fino Pond and Quartz Valley Rd
- [5005](https://lookup.usegis.org/#47-5005): **Etna 2**, Etna, near Taylor Lake and Smith Lake
- [5007](https://lookup.usegis.org/#47-5007): **Forks of Salmon**, Yellow Jacket Rd, Godfrey Ranch Rd and Forest Hwy 93
- [5008](https://lookup.usegis.org/#47-5008): **Fort Jones 2**, Turk Lake, McAdams Creek Rd and Tyler Gulch Rd
- [5009](https://lookup.usegis.org/#47-5009): **Klamath River**, Dutch Creek Rd, Empire Creek Rd and 48 N 24
- [5010](https://lookup.usegis.org/#47-5010): **Horse Creek**, 12 Rd, Horse Creek Rd and 46N53
- [5011](https://lookup.usegis.org/#47-5011): **Happy Camp**, Happy Camp, near Elk Creek Rd and Devils Punchbowl
- [5012](https://lookup.usegis.org/#47-5012): **Hornbrook**, Hornbrook, near Copco Rd and Iron Gate Lake Rd
- [5013](https://lookup.usegis.org/#47-5013): **Hilt**, Hilt-Hungry Rd, Trestle Rd and Beaver Creek Rd
- [5015](https://lookup.usegis.org/#47-5015): **Quartz Valley**, Lower Wright Lake, Emigrant Creek Rd and Campbell Lake
- [5016](https://lookup.usegis.org/#47-5016): **Sawyers Bar**, Big Blue Lake, Hancock Lake and Paynes Lake
- [5017](https://lookup.usegis.org/#47-5017): **Scott Bar**, Scott River Rd, Mill Creek Rd and FS Rd 45N63
- [5018](https://lookup.usegis.org/#47-5018): **Seiad**, 1040 Rd, 1055 Rd and 1035 Rd
- [5019](https://lookup.usegis.org/#47-5019): **Somes Bar**, Highway 96, FS Rd 14N01 and Cuddihy Lakes
- [5024](https://lookup.usegis.org/#47-5024): **Hamburg**, Ladd Rd
- [5025](https://lookup.usegis.org/#47-5025): **Walker 5**, McKinney Creek Rd, Barkhouse Creek Rd and 46N40
- [5026](https://lookup.usegis.org/#47-5026): **Cottonwood A**, Ash Creek Rd, Ditch Creek Rd and CCC Rd
- [5028](https://lookup.usegis.org/#47-5028): **Hawkinsville 4**, Hawkinsville Humbug Rd, Old Shasta River Rd and Long Gulch Rd
- [5030](https://lookup.usegis.org/#47-5030): **Oak Knoll**, Klamath River Rd, Dead End Rd and Yreka Walker Rd
- [5032](https://lookup.usegis.org/#47-5032): **Gottville**, Klamath River Rd, Klamath River and Humbug Creek Rd
- [5034](https://lookup.usegis.org/#47-5034): **Cottonwood B**, Hudson Rd, Klamath River and Anderson Grade Rd
- [5036](https://lookup.usegis.org/#47-5036): **Humbug**, Humbug Creek Rd, FS Rd 45N91 and Yreka Walker Rd
- [5038](https://lookup.usegis.org/#47-5038): **Greenhorn 5**, Ridge Rd, Greenhorn Rd and Humbug Rd
- [5103](https://lookup.usegis.org/#47-5103): **Etna 1**, Etna, near Howell Ave and Collier Way
- [5107](https://lookup.usegis.org/#47-5107): **Fort Jones 1**, Fort Jones, near Marble View Ave and Newton St

---

[All counties](../gis-data.md) · [Privacy](../../privacy.md)
