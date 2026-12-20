-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Hooks.useOnScreenKeyboardHeight
-- Decompile time: 1.13 ms

local Parent = (script:FindFirstAncestor("MomentsCreationFlow")).Parent
local React = require(Parent.React)
local UserInputService = game:GetService("UserInputService")
local useEffect = React.useEffect
local useState = React.useState

return function() -- Line: 10; upvalues: useState (val), useEffect (val), UserInputService (val)
    local v1, u3 = useState(0)
    useEffect(
        function() -- Line: 13; upvalues: UserInputService (upval), u3 (val)
            local u8 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible")):Connect(function()
                -- Line: 15
                -- upvalues: u3 (upval), UserInputService (upval)
                u3(UserInputService.OnScreenKeyboardVisible and UserInputService.OnScreenKeyboardSize.Y or 0)
            end)
            return function() -- Line: 20; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        {}
    )

    return v1
end