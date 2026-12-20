-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Hooks.usePreferredInput
-- Decompile time: 1.09 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)

return function() -- Line: 18; upvalues: React (val), UserInputService (val)
    local v1, u5 = React.useState(UserInputService.PreferredInput)
    React.useEffect(
        function() -- Line: 21; upvalues: UserInputService (upval), u5 (val)
            local u8 = (UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
                -- Line: 24
                -- upvalues: u5 (upval), UserInputService (upval)
                u5(UserInputService.PreferredInput)
            end)
            return function() -- Line: 28; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        {}
    )

    return v1
end