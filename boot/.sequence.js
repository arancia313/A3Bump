#!/usr/bin/node
const mnt = require("../set.json");
const def = mnt.sequence.default
if (def == 0) {
    console.log("Starting...");
}