-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Hooks.useKeyboardEnabled
-- Decompile time: 1.25 ms

local Parent = script.Parent.Parent.Parent
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local useEffect = React.useEffect
local useState = React.useState

return function() -- Line: 11; upvalues: useState (val), UserInputService (val), useEffect (val)
    local v1, u4 = useState(UserInputService.KeyboardEnabled)
    useEffect(
        function() -- Line: 14; upvalues: UserInputService (upval), u4 (val)
            local u8 = (UserInputService:GetPropertyChangedSignal("KeyboardEnabled")):Connect(function()
                -- Line: 15
                -- upvalues: u4 (upval), UserInputService (upval)
                u4(UserInputService.KeyboardEnabled)
            end)
            return function() -- Line: 19; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        {}
    )

    return v1
end