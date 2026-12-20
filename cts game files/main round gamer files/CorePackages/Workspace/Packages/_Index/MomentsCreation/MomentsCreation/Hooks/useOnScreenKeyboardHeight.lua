-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Hooks.useOnScreenKeyboardHeight
-- Decompile time: 1.01 ms

local Parent = (script:FindFirstAncestor("MomentsCreation")).Parent
local React = require(Parent.React)
local UserInputService = game:GetService("UserInputService")

return function() -- Line: 15; upvalues: React (val), UserInputService (val)
    local v1, u4 = React.useState(0)
    React.useEffect(
        function() -- Line: 18; upvalues: UserInputService (upval), u4 (val)
            local u8 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible")):Connect(function()
                -- Line: 19
                -- upvalues: u4 (upval), UserInputService (upval)
                u4(if not UserInputService.OnScreenKeyboardVisible then 0 else UserInputService.OnScreenKeyboardSize.Y)
            end)
            return function() -- Line: 25; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        {}
    )

    return v1
end