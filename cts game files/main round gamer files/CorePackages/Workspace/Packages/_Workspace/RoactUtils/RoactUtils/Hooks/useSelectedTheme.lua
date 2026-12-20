-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.useSelectedTheme
-- Decompile time: 1.55 ms

local NotificationService = game:GetService("NotificationService")
local Parent = (script:FindFirstAncestor("RoactUtils")).Parent
local React = require(Parent.React)

return function() -- Line: 13; upvalues: React (val), NotificationService (val)
    local v1, u7 = React.useState(string.lower(NotificationService.SelectedTheme))
    React.useEffect(function() -- Line: 16; upvalues: NotificationService (upval), u7 (val)
        local u8 = (NotificationService:GetPropertyChangedSignal("SelectedTheme")):Connect(function()
            -- Line: 17
            -- upvalues: u7 (upval), NotificationService (upval)
            u7(string.lower(NotificationService.SelectedTheme))
        end)
        return function() -- Line: 21; upvalues: u8 (val)
            u8:Disconnect()
        end
    end)

    return v1
end