-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Common.useOnScreenKeyboardHeight
-- Decompile time: 2.24 ms

local Parent = (script:FindFirstAncestor("AmpUpsell")).Parent
local React = require(Parent.React)
local UserInputService = game:GetService("UserInputService")
local useEffect = React.useEffect
local useState = React.useState

return function() -- Line: 9; upvalues: useState (val), useEffect (val), UserInputService (val)
    local v1, u3 = useState(0)
    useEffect(
        function() -- Line: 12; upvalues: UserInputService (upval), u3 (val)
            local u8 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible")):Connect(function()
                -- Line: 14
                -- upvalues: u3 (upval), UserInputService (upval)
                u3(UserInputService.OnScreenKeyboardVisible and UserInputService.OnScreenKeyboardSize.Y or 0)
            end)
            return function() -- Line: 19; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        {}
    )

    return v1
end