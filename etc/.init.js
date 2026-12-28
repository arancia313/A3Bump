#!/usr/bin/node
const init = require("../set.json");
const tas = require("./targets-and-services-list.json");
if ( init.rc.boot == true)
{
  console.log("Started /etc service.");
}