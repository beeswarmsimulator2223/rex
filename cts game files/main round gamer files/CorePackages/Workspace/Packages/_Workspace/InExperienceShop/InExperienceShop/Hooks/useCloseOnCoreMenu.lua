-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Hooks.useCloseOnCoreMenu
-- Decompile time: 1.35 ms

local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
local React = require(Parent.React)
local GuiService = game:GetService("GuiService")

return function(a1) -- Line: 11; upvalues: React (val), GuiService (val); types: a1: function
    local v1 = {a1}
    React.useEffect(
        function() -- Line: 12; upvalues: GuiService (upval), a1 (val)
            local u5 = GuiService.MenuOpened:Connect(a1)
            return function() -- Line: 14; upvalues: u5 (val)
                u5:Disconnect()
            end
        end,
        v1
    )
end