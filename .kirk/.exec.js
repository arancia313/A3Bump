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
  console.log("kirk: Proceeding.");
  console.log("kirk: Mounting the following machine types..");
  console.log(mountk["machine-types"]);
  const m1=require("./i386-a3/i386-a3.json");
  const m2=require("./i386-efi/i386-efi.json");
  const m3=require("./i386-pc/i386-pc.json");
  const m4=require("./x86_64-a3/x86_64-a3.json");
  const m5=require("./x86_64-efi/x86_64-efi.json");
  console.log("Mounted " + m1.typeia3);
  console.log("Mounted " + m2.typeiefi);
  console.log("Mounted " + m3.typeipc);
  console.log("Mounted " + m4.typexa3);
  console.log("Mounted " + m5.typexefi);
}