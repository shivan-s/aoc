import fs from "fs";

function solution(): number {
  const file = fs.readFileSync("./data.txt", "utf8");
  const data = file.toString().split("");
  const UP = "(";
  const DOWN = ")";
  const ups = data.filter((x) => x === UP).length;
  const downs = data.filter((x) => x === DOWN).length;
  const floor = ups - downs;
  return floor;
}

function main() {
  const ans = solution();
  console.info(ans);
}

main();
