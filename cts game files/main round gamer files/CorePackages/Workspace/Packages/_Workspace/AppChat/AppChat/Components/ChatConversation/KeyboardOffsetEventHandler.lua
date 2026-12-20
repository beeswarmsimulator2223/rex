-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.KeyboardOffsetEventHandler
-- Decompile time: 4.53 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local UserInputService = game:GetService("UserInputService")
local usePositionOffsetForVirtualKeyboard = require(AppChat.Hooks.usePositionOffsetForVirtualKeyboard)
local React = require(Parent.React)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector

return function(a1)
    -- Line: 16
    -- upvalues: useSelector (val), usePositionOffsetForVirtualKeyboard (val), React (val), UserInputService (val)
    -- types: a1: table
    local u3 = useSelector(function(a1) -- Line: 17
        if a1.GlobalGuiInset then
            return a1.GlobalGuiInset.top
        end

        return 0
    end)
    local current = if not a1.parentViewRef then nil else a1.parentViewRef.current
    local u10 = usePositionOffsetForVirtualKeyboard({isNearBottomOfScreen = true})
    local useCallback = React.useCallback
    local v1 = {u10, u3, a1.onKeyboardOffsetChanged, current}
    local u22 = useCallback(
        function() -- Line: 23; upvalues: UserInputService (upval), u10 (val), current (val), u3 (val), a1 (val)
            local v1 = 0

            if UserInputService.OnScreenKeyboardVisible then
                if u10 ~= nil then
                    v1 = u10
                elseif current then
                    v1 = current.AbsolutePosition.Y + current.AbsoluteSize.Y
                        - (UserInputService.OnScreenKeyboardPosition.Y - u3)
                end
            end

            if a1.onKeyboardOffsetChanged then
                a1.onKeyboardOffsetChanged(v1)
            end
        end,
        v1
    )
    local v2 = {u22, current}

    React.useEffect(
        function() -- Line: 40; upvalues: u22 (val), UserInputService (upval), current (val)
            u22()

            local u10 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardVisible")):Connect(u22)
            local u19 = (UserInputService:GetPropertyChangedSignal("OnScreenKeyboardPosition")):Connect(u22)
            local u31 = nil

            if current then
                u31 = (current:GetPropertyChangedSignal("AbsoluteSize")):Connect(u22)
            end

            return function() -- Line: 53; upvalues: u10 (val), u19 (val), u31 (ref)
                if u10 then
                    u10:Disconnect()
                end

                if u19 then
                    u19:Disconnect()
                end

                if u31 then
                    u31:Disconnect()
                end
            end
        end,
        v2
    )

    return nil
end