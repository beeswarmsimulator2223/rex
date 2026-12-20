-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Hooks.useTopbarInsetHeight
-- Decompile time: 1.23 ms

local Parent = script.Parent.Parent.Parent
local GuiService = game:GetService("GuiService")
local React = require(Parent.React)

return function() -- Line: 8; upvalues: React (val), GuiService (val)
    local v1, u6 = React.useState(GuiService.TopbarInset.Height)
    React.useEffect(
        function() -- Line: 11; upvalues: GuiService (upval), u6 (val)
            local u8 = (GuiService:GetPropertyChangedSignal("TopbarInset")):Connect(function()
                -- Line: 13
                -- upvalues: u6 (upval), GuiService (upval)
                u6(GuiService.TopbarInset.Height)
            end)
            return function() -- Line: 17; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        {}
    )

    return v1
end