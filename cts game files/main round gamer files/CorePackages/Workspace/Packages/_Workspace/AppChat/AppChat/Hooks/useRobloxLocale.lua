-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useRobloxLocale
-- Decompile time: 1.52 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent = (script:FindFirstAncestor("AppChat")).Parent
local React = require(Parent.React)

return function() -- Line: 7; upvalues: React (val), LocalizationService (val)
    local v1, u5 = React.useState(LocalizationService.RobloxLocaleId)
    React.useEffect(
        function() -- Line: 10; upvalues: LocalizationService (upval), u5 (val)
            local u8 = (LocalizationService:GetPropertyChangedSignal("RobloxLocaleId")):Connect(function()
                -- Line: 11
                -- upvalues: u5 (upval), LocalizationService (upval)
                u5(LocalizationService.RobloxLocaleId)
            end)
            return function() -- Line: 15; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        {}
    )

    return v1
end