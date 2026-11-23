
local actions = require("conf.actions")

return {
    {
        modes = {
            "normal"
        },
        binds = {
            { "@|~_command_|", actions.set.mode("command") },
            { "@|~_insert_|", actions.set.mode("insert") },
            { "@|~_new_|", actions.open.input.current_tab },
            { "@|~_new_:~-alternate-|", actions.open.input.new_tab },
            { "@|~_new_:~-action-|@|~_insert_|", actions.open.input_url_relative.current_tab },
            { "@|~_new_:~-action-&~-alternate-|@|~_insert_|", actions.open.input_url_relative.new_tab },
            { "@|~_new_:~-action-|@|~_copy_|", actions.open.clipboard.current_tab },
            { "@|~_new_:~-action-&~-alternate-|@|~_copy_|", actions.open.clipboard.new_tab },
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
            { "@|~_zoom_:~-leader-|", actions.zoom.zoom_set },
        }
    }
}
