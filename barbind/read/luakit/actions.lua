local modes = require("modes")
local window = require("window")
local webview = require("webview")
local taborder = require("taborder")
local settings = require("settings")

return {
    scroll = {
        up = {
            desc = "Scroll the current page up.",
            func = function(w, m) w:scroll { yrel = -settings.get_setting("window.scroll_step") * (m.count or 1) } end,
        },
        down = {
            desc = "Scroll the current page down.",
            func = function(w, m) w:scroll { yrel = settings.get_setting("window.scroll_step") * (m.count or 1) } end,
        },
        left = {
            desc = "Scroll the current page left.",
            func = function(w, m) w:scroll { xrel = -settings.get_setting("window.scroll_step") * (m.count or 1) } end,
        },
        right = {
            desc = "Scroll the current page right.",
            func = function(w, m) w:scroll { xrel = settings.get_setting("window.scroll_step") * (m.count or 1) } end,
        },
        page_up_halfie = {
            desc = "Scroll the current page up a full screen.",
            func = function(w, m) w:scroll { ypagerel = -(m.count or 0.5) } end,
        },
        page_down_halfie = {
            desc = "Scroll the current page down a full screen.",
            func = function(w, m) w:scroll { ypagerel = (m.count or 0.5) } end,
        },
        top = {
            desc = "Scroll to the top of the document.",
            func = function (w) w:scroll{ y =  0 } end,
        },
        bottom = {
            desc = "Scroll to the bottom of the document.",
            func = function (w) w:scroll{ y =  -1 } end,
        }
    },
    zoom = {
        zoom_in = {
            desc = "Zoom in to the current page.",
            func = function(w, m) w:zoom_in(settings.get_setting("window.zoom_step") * (m.count or 1)) end,
        },
        zoom_out = {
            desc = "Zoom out from the current page.",
            func = function(w, m) w:zoom_out(settings.get_setting("window.zoom_step") * (m.count or 1)) end,
        },
        zoom_set = {
            desc = "Zoom to a specific percentage when specifying a count, and reset the page zoom otherwise.",
            func = function(w, m)
                local zoom_level = m.count or settings.get_setting_for_view(w.view, "webview.zoom_level")
                w:zoom_set(zoom_level / 100)
            end,
        },
    },
    set = {
        mode = function(mode_name)
            return {
                desc = string.format("Enter `%s` mode.", mode_name),
                func = function (w) w:set_mode(mode_name) end,
            }
        end
    }
}
