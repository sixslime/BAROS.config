
-- luakit:
local modes = require("modes")
local window = require("window")
local webview = require("webview")
local taborder = require("taborder")
local settings = require("settings")

-- user config:
local binds = require("conf.binds")
local commands = require("conf.commands")
require("conf.settings_conf")

for _, group in ipairs(binds) do
    modes.add_binds(group.modes, group.binds)
end

modes.add_cmds(commands)