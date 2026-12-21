# Yuma County, Arizona

Street ranges are generated for Yuma County, Arizona, to match 100.0% of the county's addresses to a precinct using these sources:

- **Precinct map:** Yuma County's public [precinct map](https://arcgis.yumacountyaz.gov/webgis/rest/services/Elections/MapServer/9).
- **Addresses:** the county's public [address list](https://arcgis.yumacountyaz.gov/webgis/rest/services/Voter_Addresses/MapServer/0), each address listed with its precinct.

This is a demo county, built by the [street-ranges](https://github.com/usegis/street-ranges) sample build and not checked for accuracy. To be sure of a precinct, ask the county's elections office.

## Build report

- 13 addresses couldn't be read (no house number, street or zipcode). Check the county's read() in its config.
- 3 outlines have no addresses (open land, or a number written differently): 045, 046, 047
- 1 zipcode has fewer than 20 addresses; it may be mostly in the next county or state: 83564 (1)

## Precincts

Yuma County, Arizona, has 44 precincts with addresses, each linked to the lookup's map with the zipcodes it covers:

- [001](https://usegis.org/lookup/#az-27-1): 85364
- [002](https://usegis.org/lookup/#az-27-2): 85364, 85365
- [003](https://usegis.org/lookup/#az-27-3): 85364
- [004](https://usegis.org/lookup/#az-27-4): 85364
- [005](https://usegis.org/lookup/#az-27-5): 85364
- [006](https://usegis.org/lookup/#az-27-6): 85365
- [007](https://usegis.org/lookup/#az-27-7): 85364, 85365
- [008](https://usegis.org/lookup/#az-27-8): 85364
- [009](https://usegis.org/lookup/#az-27-9): 85364
- [010](https://usegis.org/lookup/#az-27-10): 85364, 85365
- [011](https://usegis.org/lookup/#az-27-11): 85364
- [012](https://usegis.org/lookup/#az-27-12): 85364
- [013](https://usegis.org/lookup/#az-27-13): 85364
- [014](https://usegis.org/lookup/#az-27-14): 85364, 85365
- [015](https://usegis.org/lookup/#az-27-15): 85365
- [016](https://usegis.org/lookup/#az-27-16): 85364, 85365
- [017](https://usegis.org/lookup/#az-27-17): 85364, 85365
- [018](https://usegis.org/lookup/#az-27-18): 85364
- [019](https://usegis.org/lookup/#az-27-19): 85350, 85364, 85365
- [020](https://usegis.org/lookup/#az-27-20): 85364, 85365
- [021](https://usegis.org/lookup/#az-27-21): 85365
- [022](https://usegis.org/lookup/#az-27-22): 85365
- [023](https://usegis.org/lookup/#az-27-23): 85365
- [024](https://usegis.org/lookup/#az-27-24): 85365
- [025](https://usegis.org/lookup/#az-27-25): 85367
- [026](https://usegis.org/lookup/#az-27-26): 85367
- [027](https://usegis.org/lookup/#az-27-27): 85367
- [028](https://usegis.org/lookup/#az-27-28): 85367
- [029](https://usegis.org/lookup/#az-27-29): 85365, 85367
- [030](https://usegis.org/lookup/#az-27-30): 85365
- [031](https://usegis.org/lookup/#az-27-31): 85365
- [032](https://usegis.org/lookup/#az-27-32): 85365
- [033](https://usegis.org/lookup/#az-27-33): 85356, 85365
- [034](https://usegis.org/lookup/#az-27-34): 85350, 85365
- [035](https://usegis.org/lookup/#az-27-35): 85336, 85349, 85350, 85365
- [036](https://usegis.org/lookup/#az-27-36): 85350, 85364, 85365
- [037](https://usegis.org/lookup/#az-27-37): 85350
- [038](https://usegis.org/lookup/#az-27-38): 85350, 85364, 85365
- [039](https://usegis.org/lookup/#az-27-39): 85336, 85349
- [040](https://usegis.org/lookup/#az-27-40): 85349
- [041](https://usegis.org/lookup/#az-27-41): 85336, 85349
- [042](https://usegis.org/lookup/#az-27-42): 85336, 85349
- [043](https://usegis.org/lookup/#az-27-43): 85365, 85367
- [044](https://usegis.org/lookup/#az-27-44): 83564, 85333, 85347, 85352, 85356, 85365

---

[Arizona](index.md) · [Privacy](../privacy.md)
