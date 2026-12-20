-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Hooks.useOnScreenKeyboardTop
-- Decompile time: 1.87 ms

local Parent = (script:FindFirstAncestor("MomentsCreation")).Parent
local React = require(Parent.React)
local UserInputService = game:GetService("UserInputService")

local function readKeyboardTop() -- Line: 20; upvalues: UserInputService (val)
    if UserInputService.OnScreenKeyboardVisible then
        return UserInputService.OnScreenKeyboardPosition.Y
    end

    return nil
end

return function() -- Line: 24; upvalues: React (val), readKeyboardTop (val), UserInputService (val)
    local v1, u4 = React.useState(readKeyboardTop)
    React.useEffect(
        function() -- Line: 27; upvalues: u4 (val), UserInputService (upval)
            local function update() -- Line: 28; upvalues: u4 (upval), UserInputService (upval)
                u4(if not UserInputService.OnScreenKeyboardVisible then nil else UserInputService.OnScreenKeyboardPosition.Y)
            end

            local u1 = {}
            local v1 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible")):Connect(update)
            local v2 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardPosition")):Connect(update)
            local PropertyChangedSignal_3 = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardSize")
            u1[1] = v1
            u1[2] = v2
            u1[3] = PropertyChangedSignal_3:Connect(update)

            u4(if not UserInputService.OnScreenKeyboardVisible then nil else UserInputService.OnScreenKeyboardPosition.Y)

            return function() -- Line: 37; upvalues: u1 (val)
                for i, j in u1 do
                    j:Disconnect()
                end
            end
        end,
        {}
    )

    return v1
end