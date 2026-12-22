# Street ranges from an election system

A lookup needs only five things about each street: its name, its house numbers, which side of the street they're on,
its zipcode and its precinct. Election systems already keep these, and can write them out as one small spreadsheet,
with nothing about voters in it. A county that shares this file gets a lookup that gives its own answer for every
address.

## The format

A CSV file with eight columns, one row for each run of house numbers on one side of a street in one precinct:

```
Street,Type,Direction,Zip,From,To,Side,Precinct
LAUREL,ST,--,94025,701,799,O,44013
```

| Column | What it holds |
| --- | --- |
| `Street` | The street's name, without its type or direction |
| `Type` | Its type, as `ST`, `AVE` or `RD`, or blank |
| `Direction` | The direction before the name, then `--`, then the one after it: `N--` is N Main St, `--W` is Civic Center Dr W |
| `Zip` | The five-digit zipcode |
| `From`, `To` | The first and last house numbers in the run |
| `Side` | `O` for odd numbers, `E` for even, `B` for both |
| `Precinct` | The precinct number |

An address on a precinct line can appear twice, once for each precinct, and the lookup says it may be in either.

## Making the file

- **DIMS:** the Street Detail Full report (300.11) has all eight columns, so a CSV or Excel copy of the report works as
  it is.
- **DFM:** the street extract (`SGMJ001`) lists every address with its precinct, plus many columns a lookup doesn't
  use. Open [usegis.org/convert](https://usegis.org/convert) and choose the extract to turn it into this file, leaving
  every other column out. It runs in the browser, so the extract stays on your own computer. With Node.js, this command
  does the same:

  ```
  npx sgmj001-to-dims SGMJ001_StreetExtract.TXT
  ```

- **Any other system:** a street guide or street index report with the same columns works, in any order and with
  other names.

---

[Sources](ca/sources.md) · [Privacy](privacy.md)
