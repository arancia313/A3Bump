#!/usr/bin/node
const kirk = 1111;
const mountk = require("./.kirk.json");
// Genius, isn't it?!
const mountk2 = require(mountk.rc["set-json"]);
let name = mountk.name
let version = mountk.version
console.log("Reached kirk-start target: " + mountk.targets["kirk-start"])
console.log("Started Bump with kirk value: " + kirk);
console.log("Arancia 3 " + name + ", version " + version + ".");
if (!mountk2.rc.boot == true) {
  console.log("kirk: We are hanging there.");
} else if (mountk2.rc.boot == true) {
  console.log("kirk: Loading filesystems.");
}