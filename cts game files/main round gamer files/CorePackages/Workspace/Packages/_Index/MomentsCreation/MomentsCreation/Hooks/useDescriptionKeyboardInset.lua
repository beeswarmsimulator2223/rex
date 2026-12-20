-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Hooks.useDescriptionKeyboardInset
-- Decompile time: 2.91 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local React = require(Parent.React)
local UserInputService = game:GetService("UserInputService")
local computeKeyboardInset = require(MomentsCreation.Utils.computeKeyboardInset)

return function(a1)
    -- Line: 31
    -- upvalues: React (val), computeKeyboardInset (val), UserInputService (val)
    -- types: a1: boolean
    local v1, u5 = React.useBinding(0)
    local u9 = React.useRef(nil)
    local v2 = {a1}
    local u15 = React.useCallback(
        function()
            -- Line: 35
            -- upvalues: u9 (val), computeKeyboardInset (upval), a1 (val), UserInputService (upval), u5 (val)
            local current = u9.current
            local v1 = if current == nil then
                0
            else
                current.AbsolutePosition.Y + current.AbsoluteSize.Y

            u5((computeKeyboardInset(a1, UserInputService.OnScreenKeyboardVisible, UserInputService.OnScreenKeyboardPosition.Y, v1, UserInputService.OnScreenKeyboardSize.Y)))
        end,
        v2
    )
    local v3 = {u15}
    local v4 = React.useCallback(
        function(a1) -- Line: 48; upvalues: u9 (val), u15 (val); types: a1: userdata
            u9.current = a1
            u15()
        end,
        v3
    )
    local v5 = {a1, u15}

    React.useEffect(
        function() -- Line: 53; upvalues: u15 (val), a1 (val), UserInputService (upval)
            u15()

            if not a1 then
                return
            end

            local u3 = {}
            local v1 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible")):Connect(u15)
            local v2 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardPosition")):Connect(u15)
            local PropertyChangedSignal_3 = UserInputService:GetPropertyChangedSignal("OnScreenKeyboardSize")
            u3[1] = v1
            u3[2] = v2
            u3[3] = PropertyChangedSignal_3:Connect(u15)

            return function() -- Line: 65; upvalues: u3 (val)
                for i, j in u3 do
                    j:Disconnect()
                end
            end
        end,
        v5
    )

    return v1, v4
end