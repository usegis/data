# UseGIS data

Street ranges and precinct outlines for every California county, built from each county's public data. With them, a website can find the voting precinct for a street address right in the browser, without sending the address anywhere. Try them in the [precinct lookup](https://usegis.org/lookup/).

## California

- [All counties](ca/index.md): where each county's precincts and addresses come from, with a page for each county listing its sources and every precinct.
- [Sources](ca/sources.md): how the files are built, and what a county can share to make them better.

## Demo counties

Two counties from other states, built by the [street-ranges](https://github.com/usegis/street-ranges) sample build to show the approach outside California. They're not checked for accuracy, and each page lists what its build couldn't settle.

- [Washoe County, Nevada](nv/washoe.md)
- [Yuma County, Arizona](az/yuma.md)

## Get the files

Each [release](https://github.com/usegis/data/releases) has a zip for every county, and one with every county. The [precinct-lookup](https://www.npmjs.com/package/precinct-lookup) package reads them, and the [README](https://github.com/usegis/data#readme) shows how, with the layout of the files.

The files are free to use under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), crediting each county's sources. Each county's zip includes its disclaimer, which names those sources and any license of the county's own.

---

[Privacy](privacy.md)
