#!/usr/bin/env node
// KacongCode: thin shim over the opencode CLI loader. Keeps the binary name
// "kacongcode" on PATH, forwards to the normal cached launcher.
require("./opencode.cjs")
