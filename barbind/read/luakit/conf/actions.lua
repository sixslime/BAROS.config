local modes = require("modes")
local window = require("window")
local webview = require("webview")
local taborder = require("taborder")
local settings = require("settings")
local lousy = require("lousy")

-- Util aliases
local join, split = lousy.util.table.join, lousy.util.string.split

-- URI aliases
local split_uri = lousy.uri.split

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
        },
        absolute_percent = {
            desc = "Scroll to `[count]` percent of the document.",
            func = function (w, m) w:scroll{ ypct = m.count } end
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
    },
    open = {
        input = {
            current_tab = {
                desc = "Open URLs. (Overwrite tab)",
                func = function (w) w:enter_cmd(":open ") end,
            },
            new_tab = {
                desc = "Open URLs. (New tab)",
                func = function (w) w:enter_cmd(":tabopen ") end,
            }
        },
        input_url_relative = {
            current_tab = {
                desc = "Open URLs based on current URL. (Overwrite tab)",
                func = function (w) w:enter_cmd(":open " .. (w.view.uri or "")) end
            },
            new_tab = {
                desc = "Open URLs based on current URL. (New tab)",
                func = function (w) w:enter_cmd(":tabopen " .. (w.view.uri or "")) end
            },
        },
        selected = {
            current_tab = {
                desc = "Open URLs based on the current primary selection contents. (Overwrite tab)",
                func = function (w)
                    local uris = split_uri(luakit.selection.primary or "")
                    if #uris == 0 then w:notify("Nothing in primary selection...") return end
                    local uri1 = table.remove(uris, 1)
                    w:navigate(uri1)
                    for _, uri in ipairs(uris) do
                        w:new_tab(uri)
                    end
                end
            },
            new_tab = {
                desc = "Open URLs based on the current primary selection contents. (New tab)",
                func = function (w)
                    local uris = split_uri(luakit.selection.primary or "")
                    if #uris == 0 then w:notify("Nothing in primary selection...") return end
                    for _, uri in ipairs(uris) do
                        w:new_tab(uri)
                    end
                end
            },
        },
        clipboard = {
            current_tab = {
                desc = "Open URLs based on the current clipboard selection contents. (Overwrite tab)",
                func = function (w)
                    local uris = split_uri(luakit.selection.clipboard or "")
                    if #uris == 0 then w:notify("Nothing in clipboard...") return end
                    local uri1 = table.remove(uris, 1)
                    w:navigate(uri1)
                    for _, uri in ipairs(uris) do
                        w:new_tab(uri)
                    end
                end
            },
            new_tab = {
                desc = "Open URLs based on the current clipboard selection contents. (New tab)",
                func = function (w)
                    local uris = split_uri(luakit.selection.clipboard or "")
                    if #uris == 0 then w:notify("Nothing in clipboard...") return end
                    for _, uri in ipairs(uris) do
                        w:new_tab(uri)
                    end
                end
            }
        }
    },
    url = {
        increment_number = {
            desc = "Increment last number in URL.",
            func = function (w, m)
                local uri = w:inc_uri(m.count)
                if uri ~= w.view.uri then
                    w:navigate(uri)
                else
                    w:warning("No number in URL")
                end
            end, {count = 1}
        },
        decrement_number = {
            desc = "Decrement last number in URL.",
            func = function (w, m)
                local uri = w:inc_uri(-m.count)
                if uri ~= w.view.uri then
                    w:navigate(uri)
                else
                    w:warning("No number in URL")
                end
            end, {count = 1}
        },
        back = {
            desc = "Go back in browser history.",
            func = function (w, m) w:back(m.count) end,
        },
        forward = {
            desc = "Go forward in browser history.",
            func = function (w, m) w:forward(m.count) end,
        }
    },
    clipboard = {
        copy = {
            url = {
                desc = "Copy URL to clipboard.",
                func = function (w)
                    local uri = string.gsub(w.view.uri or "", " ", "%%20")
                    luakit.selection.clipboard = uri
                    w:notify("Yanked uri (to clipboard): " .. uri)
                end
            }
        }
    },
    tab = {
        focus = {
            next = {
                desc = "Focus next tab.",
                func = function (w) w:next_tab() end,
            },
            previous = {
                desc = "Focus previous tab.",
                func = function (w) w:prev_tab() end,
            },
            nth = {
                desc = "Focus [count]th tab.",
                func = function (w, m) w:goto_tab(m.count) end,
            },
        },
        close = {
            desc = "Close current tab.",
            func = function (w) w:close_tab() end,
        }
    }
}
