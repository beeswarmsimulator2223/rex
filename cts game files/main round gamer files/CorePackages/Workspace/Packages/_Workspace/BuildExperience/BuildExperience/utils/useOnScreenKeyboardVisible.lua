-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.useOnScreenKeyboardVisible
-- Decompile time: 1.16 ms

local UserInputService = game:GetService("UserInputService")
local React = require(script:FindFirstAncestor("BuildExperience").Parent.React)

return function() -- Line: 5; upvalues: React (val), UserInputService (val)
    local v1, u5 = React.useState(UserInputService.OnScreenKeyboardVisible)
    React.useEffect(
        function() -- Line: 8; upvalues: UserInputService (upval), u5 (val)
            local u8 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible")):Connect(function()
                -- Line: 9
                -- upvalues: u5 (upval), UserInputService (upval)
                u5(UserInputService.OnScreenKeyboardVisible)
            end)
            return function() -- Line: 13; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        {}
    )

    return v1
end