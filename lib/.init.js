#!/usr/bin/node
const init = require("../set.json");
const ufw = require("./ufw/ufw.json");
if (init.rc.boot == true){console.log("Started /lib service.");};
if (ufw.ufw == true) { console.log("The firewall is on.") } else { console.log("WARNING: The firewall is disabled!"); console.log("Please set ufw to true in /lib/ufw/ufw.json."); };
