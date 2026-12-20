-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Hooks.useTopbarInsetHeight
-- Decompile time: 0.86 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local React = require(CorePackages.Packages.React)

return function() -- Line: 6; upvalues: React (val), GuiService (val)
    local v1, u6 = React.useState(GuiService.TopbarInset.Height)
    React.useEffect(
        function() -- Line: 9; upvalues: GuiService (upval), u6 (val)
            local u8 = (GuiService:GetPropertyChangedSignal("TopbarInset")):Connect(function()
                -- Line: 10
                -- upvalues: u6 (upval), GuiService (upval)
                u6(GuiService.TopbarInset.Height)
            end)
            return function() -- Line: 14; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        {}
    )

    return v1
end