#!/usr/bin/node
// Mountpoint.
const f = require("./set.json");
// The strings retrieving strings from the JSON file.
let ramdisk = f.baseRAMDISK
let report = f.rc.boot
// Separator.
console.log("Boot is " + report + ".");
console.log("-")
// Separator.
if (!report == true) {
  // If boot is not set to true, prevent the boot.
  console.error("ERROR!!! Booting is not possible because boot in set.json is " + report + ".");
  console.log("Please set boot to true in set.json.");
  // Separator.
} else {
  // The relayed process is right here, only if the report string is true.
  if (ramdisk == 0) {
  console.log("Loading initial RAMDISK.");
  const ramdisk = 100;
  console.log("RAMDISK is charged to " + ramdisk + ".");
  };
  const hostname = f.set.hostname;
  console.log("Hostname set to <" + hostname + ">.");
  console.log("Initializing root instances.");
  require("./bump/root/.usrexec.js");
  require("./.sequence.js");
  require("./prompt.js");
  const mount  = require("./.hostname.json");
  const hostnamecheck = mount.hostnamech;
  if (hostnamecheck == hostname) {
    console.log("Confirmed Hostname <" + hostnamecheck + ">.");
  } else {
    console.error("ERROR!!! " + hostname + " and " + hostnamecheck + " don't seem to match.");
  };
  const mountver = require("./.version.json");
  if (mountver.version == "1.00") {
    // To make sure starting stops here, you know what? We'll just relay the road to this target.
    console.log("Confirmed firmware " + mountver.version + ".");
    console.log("Currently running on Kirk kernel.");
    console.log("Initializing default user instances.");
    require(f.set.hostpath + "home/bump/.usrexec.js");
  } else {
    console.error("ERROR!!! " + mountver.version + " doesn't match the current filter.");
  };
};
// Separator.
console.log("-");
