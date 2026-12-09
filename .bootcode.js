#!/usr/bin/node
console.log("Starting bootcode.");
console.log("------------------");
const mountboot = require("./set.json");
if (mountboot.sequence.bootmenu == 1) {
  console.log("***********************************************");
  console.log("* Boot menu   ****   Arancia 3 Bump boot menu *");
  console.log("***********************************************");
  console.log("* Arancia 3 Bump                              *");
  console.log("* Advanced options for Arancia 3 Bump         *");
  console.log("***********************************************");
  console.log("");
  console.log("Use the Up or Down keys to select which entry is highlighted.");
  console.log("Press ENTER to boot the selected OS.");
} else {
  require("./bump/.kirk/.exec.js");
  require("./.boot.js");
}
