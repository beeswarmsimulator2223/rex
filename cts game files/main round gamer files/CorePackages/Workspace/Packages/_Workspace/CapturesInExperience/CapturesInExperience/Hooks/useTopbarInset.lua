-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Hooks.useTopbarInset
-- Decompile time: 1.21 ms

local Parent = script.Parent.Parent.Parent
local ReactUtils = require(Parent.ReactUtils)
local GuiService = game:GetService("GuiService")
local React = require(Parent.React)
local useEventConnection = ReactUtils.useEventConnection

return function() -- Line: 11; upvalues: React (val), GuiService (val), useEventConnection (val)
    local v1, u5 = React.useState(GuiService.TopbarInset)
    useEventConnection(
        GuiService:GetPropertyChangedSignal("TopbarInset"),
        function() -- Line: 14; upvalues: u5 (val), GuiService (upval)
            u5(GuiService.TopbarInset)
        end
    )

    return v1
end