-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.useOnScreenKeyboardHeight
-- Decompile time: 1.94 ms

local UserInputService = game:GetService("UserInputService")
local React = require(script:FindFirstAncestor("BuildExperience").Parent.React)

return function() -- Line: 8; upvalues: UserInputService (val), React (val)
    local v1, u5 = React.useState(function() -- Line: 9; upvalues: UserInputService (upval)
        if UserInputService.OnScreenKeyboardVisible then
            return UserInputService.OnScreenKeyboardSize.Y
        end

        return 0
    end)
    React.useEffect(
        function() -- Line: 18; upvalues: u5 (val), UserInputService (upval)
            local function update() -- Line: 19; upvalues: u5 (upval), UserInputService (upval)
                u5(if not UserInputService.OnScreenKeyboardVisible then 0 else UserInputService.OnScreenKeyboardSize.Y)
            end

            local u9 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible")):Connect(update)
            local u18 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardSize")):Connect(update)

            u5(if not UserInputService.OnScreenKeyboardVisible then 0 else UserInputService.OnScreenKeyboardSize.Y)

            return function() -- Line: 27; upvalues: u9 (val), u18 (val)
                u9:Disconnect()
                u18:Disconnect()
            end
        end,
        {}
    )

    return v1
end