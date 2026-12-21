# Yuma County, Arizona

Street ranges are generated for Yuma County, Arizona, to match 100.0% of the county's addresses to a precinct using these sources:

- **Precinct map:** Yuma County's public [precinct map](https://arcgis.yumacountyaz.gov/webgis/rest/services/Elections/MapServer/9).
- **Addresses:** the county's public [address list](https://arcgis.yumacountyaz.gov/webgis/rest/services/Voter_Addresses/MapServer/0), each address listed with its precinct.
- **Precinct descriptions:** towns, roads and water from the Census Bureau's [TIGER 2026](https://www.census.gov/geographies/mapping-files/time-series/geo/tiger-line-file.html) maps.

This is a demo county, built by the [street-ranges](https://github.com/usegis/street-ranges) sample build and not checked for accuracy. To be sure of a precinct, ask the county's elections office.

## Build report

- 13 addresses couldn't be read (no house number, street or zipcode). Check the county's read() in its config.
- 3 outlines have no addresses (open land, or a number written differently): 045, 046, 047
- 1 zipcode has fewer than 20 addresses; it may be mostly in the next county or state: 83564 (1)

## Precincts

Yuma County, Arizona, has 44 precincts with addresses, each linked to the lookup's map with the zipcodes it covers:

- [001](https://usegis.org/lookup/#az-27-1): Yuma, near W County 10th St and W Levee Rd (85364)
- [002](https://usegis.org/lookup/#az-27-2): Avenue B and C and Yuma, near W Columbia Ave and S May Ave (85364, 85365)
- [003](https://usegis.org/lookup/#az-27-3): Yuma, near W 3rd St and W Main St (85364)
- [004](https://usegis.org/lookup/#az-27-4): Yuma and Avenue B and C, near W 9th St and W 6th St (85364)
- [005](https://usegis.org/lookup/#az-27-5): Yuma, near Levee Rd and S Levee Rd (85364)
- [006](https://usegis.org/lookup/#az-27-6): Yuma and El Prado Estates, near E Levee Rd and E Burr St (85365)
- [007](https://usegis.org/lookup/#az-27-7): Yuma, near W 10th St and W 13th St (85364, 85365)
- [008](https://usegis.org/lookup/#az-27-8): Yuma, near S Pageant Ave and W 12th St (85364)
- [009](https://usegis.org/lookup/#az-27-9): Yuma and Donovan Estates, near S Apache Ln and S Mohave Ln (85364)
- [010](https://usegis.org/lookup/#az-27-10): Yuma, near S 46th Dr and W 16th St (85364, 85365)
- [011](https://usegis.org/lookup/#az-27-11): Yuma, near 37th Ave and S Naples Ave (85364)
- [012](https://usegis.org/lookup/#az-27-12): Yuma, near W Del Plata Ln and S Pendergast Ave (85364)
- [013](https://usegis.org/lookup/#az-27-13): Yuma, near 11th Ave and W Ridge View Dr (85364)
- [014](https://usegis.org/lookup/#az-27-14): Yuma, near S Redondo Center Dr and E 20th St (85364, 85365)
- [015](https://usegis.org/lookup/#az-27-15): Yuma, near E La Mesa St and S Donna Ave (85365)
- [016](https://usegis.org/lookup/#az-27-16): Yuma, near S James Dr and W 25th St (85364, 85365)
- [017](https://usegis.org/lookup/#az-27-17): Yuma, near W Catalina Dr and S Fern Dr (85364, 85365)
- [018](https://usegis.org/lookup/#az-27-18): Yuma, near W 26th St and W 28th St (85364)
- [019](https://usegis.org/lookup/#az-27-19): Yuma and Padre Ranchitos, near W County 11 1/2 St and W 40th St (85350, 85364, 85365)
- [020](https://usegis.org/lookup/#az-27-20): Yuma, near E County 13th St and S Ordance Loop (85364, 85365)
- [021](https://usegis.org/lookup/#az-27-21): Yuma, near E Palo Verde St and 3 1/2 (85365)
- [022](https://usegis.org/lookup/#az-27-22): Yuma, near Compress Rd and E Gila Ridge Rd (85365)
- [023](https://usegis.org/lookup/#az-27-23): Yuma, near E 26th St and E Olive Ann Ln (85365)
- [024](https://usegis.org/lookup/#az-27-24): Fortuna Foothills and Yuma, near S Ave Compadres and County 10 1/4 St (85365)
- [025](https://usegis.org/lookup/#az-27-25): Fortuna Foothills, near S Cam del Sol and Via Salida (85367)
- [026](https://usegis.org/lookup/#az-27-26): Fortuna Foothills, near S El Camino del Diablo and S Ironwood Dr (85367)
- [027](https://usegis.org/lookup/#az-27-27): Fortuna Foothills, near E 48th St and E 50th Dr (85367)
- [028](https://usegis.org/lookup/#az-27-28): Fortuna Foothills, near S Hunter Ave and S Ave 12 1/2 E (85367)
- [029](https://usegis.org/lookup/#az-27-29): Fortuna Foothills, near E 39th Ln and S Scottsdale Dr (85365, 85367)
- [030](https://usegis.org/lookup/#az-27-30): Yuma and Fortuna Foothills, near S Hinckley Dr and S Ave 8 E (85365)
- [031](https://usegis.org/lookup/#az-27-31): Yuma, near S Boxwood Ave and Mesa Dunes Rd (85365)
- [032](https://usegis.org/lookup/#az-27-32): Yuma, near E County 13th St and S Ave 5 1/2 E (85365)
- [033](https://usegis.org/lookup/#az-27-33): Yuma, near E County 15th St and E County 14 1/2 St (85356, 85365)
- [034](https://usegis.org/lookup/#az-27-34): Yuma, near B Main Lateral and E County 16th St (85350, 85365)
- [035](https://usegis.org/lookup/#az-27-35): San Luis and Yuma, near Border Rd and Highway 195 (85336, 85349, 85350, 85365)
- [036](https://usegis.org/lookup/#az-27-36): Somerton and Rancho Mesa Verde, near W Co 17th St and S Ave D (85350, 85364, 85365)
- [037](https://usegis.org/lookup/#az-27-37): Somerton, near Bingham Ave and Cano St (85350)
- [038](https://usegis.org/lookup/#az-27-38): Somerton and Drysdale, near S Ave G and S Ave H (85350, 85364, 85365)
- [039](https://usegis.org/lookup/#az-27-39): San Luis and Gadsden, near S Ave I and Sality Canal Rd (85336, 85349)
- [040](https://usegis.org/lookup/#az-27-40): San Luis, near Garcia Ln and Julian St (85349)
- [041](https://usegis.org/lookup/#az-27-41): San Luis, near C St and Urtuzuastegu St (85336, 85349)
- [042](https://usegis.org/lookup/#az-27-42): San Luis, near W County 22nd St S and Co 22 1/2 St S (85336, 85349)
- [043](https://usegis.org/lookup/#az-27-43): Martinez Lake and Yuma Proving Ground, near Martinez Lake and Wellton Kofa Rd (85365, 85367)
- [044](https://usegis.org/lookup/#az-27-44): Wellton and Dateland, near Norton To Harquahala Rd and Interstate 8 (83564, 85333, 85347, 85352, 85356, 85365)

---

[Arizona](index.md) · [Privacy](../privacy.md)
