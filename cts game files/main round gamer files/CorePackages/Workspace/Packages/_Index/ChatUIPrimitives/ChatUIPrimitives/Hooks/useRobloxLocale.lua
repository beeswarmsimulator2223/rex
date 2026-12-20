-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Hooks.useRobloxLocale
-- Decompile time: 0.97 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local useEventConnection = (require(Parent.ReactUtils)).useEventConnection

return function() -- Line: 8; upvalues: React (val), LocalizationService (val), useEventConnection (val)
    local v1, u5 = React.useState(LocalizationService.RobloxLocaleId)
    useEventConnection(
        LocalizationService:GetPropertyChangedSignal("RobloxLocaleId"),
        function() -- Line: 11; upvalues: u5 (val), LocalizationService (upval)
            u5(LocalizationService.RobloxLocaleId)
        end,
        {}
    )

    return v1
end