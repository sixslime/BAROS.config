
-- luakit:
local modes = require("modes")
local window = require("window")
local webview = require("webview")
local taborder = require("taborder")
local settings = require("settings")

-- user config:
local binds = require("conf.binds")

for _, group in ipairs(binds) do
    modes.add_binds(group.modes, group.binds)
end

-- I think this is how this works?
modes.add_cmds({
    "normal"
}, {
    {
        "COMMAND",
        "DESC",
        function()
        end
    }
});