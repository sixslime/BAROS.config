
local modes = require "modes";

modes.add_binds({
    "normal"
}, {
    {
        "BINDING",
        "DESC",
        function ()
        end
    }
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