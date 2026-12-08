import fs from "fs";

function solution(): number {
  const file = fs.readFileSync("./data.txt", "utf8");
  const data = file.toString().split("");
  const UP = "(";
  const DOWN = ")";
  let acc = 0;
  let idx;
  for (let i = 0; i < data.length; i++) {
    const curr = data[i];
    if (curr === UP) {
      acc++;
    }
    if (curr === DOWN) {
      acc--;
    }
    if (acc === -1) {
      idx = i + 1;
      break;
    }
  }
  return idx;
}

function main() {
  const ans = solution();
  console.info(ans);
}

main();
