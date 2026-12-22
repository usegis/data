// Click a heading to sort the page's table: names A to Z, population largest first, icons by color, best first,
// then blanks, then fees.
const COLORS = ["green", "blue", "orange", "gray"];
const UNITS = { K: 1e3, M: 1e6 };

function population(cell) {
  const [, number, unit] = cell.textContent.match(/([\d.]+)([KM])/);
  return number * UNITS[unit];
}

function quality(cell) {
  const icon = cell.querySelector("img");
  if (!icon) return 0;
  if (icon.src.endsWith("/fee.svg")) return -1;
  return COLORS.length - COLORS.findIndex((color) => icon.src.endsWith(`-${color}.svg`));
}

const table = document.querySelector("table");
const headings = [...table.tHead.rows[0].cells];
const body = table.tBodies[0];
const counties = [...body.rows];

function sortBy(column, direction) {
  const value = column === 1 ? population : quality;
  const sign = direction === "ascending" ? 1 : -1;
  const sorted = [...counties];
  if (column > 0) sorted.sort((a, b) => sign * (value(a.cells[column]) - value(b.cells[column])));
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
