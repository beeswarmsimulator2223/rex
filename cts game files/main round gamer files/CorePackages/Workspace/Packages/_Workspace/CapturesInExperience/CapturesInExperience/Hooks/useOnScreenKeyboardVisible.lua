-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Hooks.useOnScreenKeyboardVisible
-- Decompile time: 1.57 ms

local Parent = script.Parent.Parent.Parent
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local useEffect = React.useEffect
local useState = React.useState

return function() -- Line: 11; upvalues: useState (val), useEffect (val), UserInputService (val)
    local v1, u3 = useState(false)
    useEffect(
        function() -- Line: 14; upvalues: UserInputService (upval), u3 (val)
            local u8 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible")):Connect(function()
                -- Line: 16
                -- upvalues: u3 (upval), UserInputService (upval)
                u3(UserInputService.OnScreenKeyboardVisible)
            end)
            return function() -- Line: 19; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        {}
    )

    return v1
end