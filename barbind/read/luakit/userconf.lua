
-- luakit:
local modes = require("modes")
local window = require("window")
local webview = require("webview")
local taborder = require("taborder")
local settings = require("settings")

-- user config:
local actions = require("actions")

modes.add_binds({
    "normal"
}, {
    { "@|~_command_|", actions.set.mode("command") },
    { "@|~_down_|", actions.scroll.down },
    { "@|~_up_|", actions.scroll.up },
    { "@|~_left_|", actions.scroll.left },
    { "@|~_right_|", actions.scroll.right },
    { "@|~_down_:~-leader-|", actions.scroll.page_down_halfie },
    { "@|~_up_:~-leader-|", actions.scroll.page_up_halfie },
    { "@|~_down_:~-alternate-|", actions.scroll.bottom },
    { "@|~_up_:~-alternate-|", actions.scroll.top },
    { "@|~_down_:~-aux-|", actions.scroll.absolute_percent },
    { "@|~_zoom_|", actions.zoom.zoom_in },
    { "@|~_zoom_:~-alternate-|", actions.zoom.zoom_out },
    { "@|~_zoom_:~-leader-|", actions.zoom.zoom_set },
    {
        "@|~_insert_|",
        "Open one or more URLs.",
        function (w) w:enter_cmd(":open ") end
    },
    {
        "@|~_new_|",
        "Open one or more URLs in a new tab.",
        function (w) w:enter_cmd(":tabopen ") end
    },
    {
        "@|~_insert_:~-alternate-|",
        "Open one or more URLs based on the current location.",
        function (w) w:enter_cmd(":open " .. (w.view.uri or "")) end
    },
    {
        "@|~_new_:~-alternate-|",
        "Open one or more URLs based on the current location in a new tab.",
        function (w) w:enter_cmd(":tabopen " .. (w.view.uri or "")) end
    },
});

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