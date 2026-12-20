-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Hooks.useSystemMenuDetection
-- Decompile time: 0.98 ms

local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent.Parent
local React = require(Parent.React)
local useEventConnection = (require(Parent.ReactUtils)).useEventConnection
local useState = React.useState

return function() -- Line: 12; upvalues: useState (val), useEventConnection (val), GuiService (val)
    local v1, u3 = useState(false)
    useEventConnection(
        GuiService.MenuOpened,
        function() -- Line: 15; upvalues: u3 (val)
            u3(true)
        end
    )

    useEventConnection(
        GuiService.MenuClosed,
        function() -- Line: 19; upvalues: u3 (val)
            u3(false)
        end
    )

    return v1
end