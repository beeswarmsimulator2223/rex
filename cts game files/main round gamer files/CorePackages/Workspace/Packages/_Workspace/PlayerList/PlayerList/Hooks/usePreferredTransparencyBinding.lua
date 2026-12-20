-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Hooks.usePreferredTransparencyBinding
-- Decompile time: 1.48 ms

local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Parent_3 = script.Parent.Parent.Parent
local React = require(Parent_3.React)

return function() -- Line: 9; upvalues: React (val), UserGameSettings (val)
    local v1, u5 = React.useBinding(UserGameSettings.PreferredTransparency)
    React.useEffect(
        function() -- Line: 12; upvalues: u5 (val), UserGameSettings (upval)
            u5(UserGameSettings.PreferredTransparency)

            local u12 = (UserGameSettings:GetPropertyChangedSignal("PreferredTransparency")):Connect(function()
                -- Line: 14
                -- upvalues: u5 (upval), UserGameSettings (upval)
                u5(UserGameSettings.PreferredTransparency)
            end)

            return function() -- Line: 17; upvalues: u12 (val)
                u12:Disconnect()
            end
        end,
        {}
    )

    return v1
end