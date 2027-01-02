// Click a heading to sort the page's table: names A to Z, population largest first, icons by color, best first, and
// newest first within a color, with composites ahead of parcels, then blanks, then fees.
// Attributed lists from CURRENT on are equally good until the 2028 election, so they stay A to Z, after live and posted ones.
const COLORS = ["green", "blue", "orange", "gray"];
const UNITS = { K: 1e3, M: 1e6 };
const ATTRIBUTED = 4;
const CURRENT = 26 * 12 + 10; // 10/26, as date() counts months

function population(cell) {
  const [, number, unit] = cell.textContent.match(/([\d.]+)([KM])/);
  return number * UNITS[unit];
}

function quality(cell) {
  const icon = cell.querySelector("img");
  if (!icon) return 0;
  if (icon.src.endsWith("/fee.svg")) return -1;
  const composite = cell.textContent.includes("Composite") ? 0.5 : 0;
  return COLORS.length - COLORS.findIndex((color) => icon.src.endsWith(`-${color}.svg`)) + composite;
}

// 9/26 and Parcels 2010 have a date; a row without one, such as Live, is current.
function date(cell) {
  const [, month = 0, year] = cell.textContent.match(/(?:(\d+)\/|\b20)(\d\d)\s*$/) ?? [];
  return year ? Number(year) * 12 + Number(month) : Infinity;
}

function posted(cell) {
  return cell.querySelector("img")?.src.includes("/download-") ?? false;
}

function age(cell, column) {
  if (column !== ATTRIBUTED) return date(cell);
  const months = posted(cell) ? Infinity : date(cell);
  return months === Infinity ? months : Math.min(months, CURRENT);
}

function compare(a, b, column) {
  if (column === 1) return population(a) - population(b);
  const [first, second] = [age(a, column), age(b, column)];
  return quality(a) - quality(b) || (first === second ? 0 : first - second);
}

const table = document.querySelector("table");
const headings = [...table.tHead.rows[0].cells];
const body = table.tBodies[0];
const counties = [...body.rows];

function sortBy(column, direction) {
  const sign = direction === "ascending" ? 1 : -1;
  const sorted = [...counties];
  if (column > 0) sorted.sort((a, b) => sign * compare(a.cells[column], b.cells[column], column));
  else if (direction === "descending") sorted.reverse();
  body.append(...sorted);
  headings.forEach((heading) => heading.removeAttribute("aria-sort"));
  headings[column].setAttribute("aria-sort", direction);
}

headings.forEach((heading, column) => {
  const button = document.createElement("button");
  button.type = "button";
  button.append(...heading.childNodes);
  button.addEventListener("click", () => {
    const first = column === 0 ? "ascending" : "descending";
    const other = column === 0 ? "descending" : "ascending";
    sortBy(column, heading.getAttribute("aria-sort") === first ? other : first);
  });
  heading.replaceChildren(button);
});
headings[0].setAttribute("aria-sort", "ascending");
