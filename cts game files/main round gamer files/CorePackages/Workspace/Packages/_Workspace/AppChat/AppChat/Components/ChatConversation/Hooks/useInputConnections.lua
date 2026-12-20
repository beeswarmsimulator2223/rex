-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Hooks.useInputConnections
-- Decompile time: 3.36 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 13; upvalues: React (val); types: a1: table
    local u4 = React.useRef(false)
    local u8 = React.useRef(nil)
    local u12 = React.useRef(nil)
    local u17 = React.useCallback(
        function() -- Line: 18; upvalues: u8 (val), u12 (val), u4 (val)
            if u8.current then
                u8.current:Disconnect()

                u8.current = nil
            end

            if u12.current then
                u12.current:Disconnect()

                u12.current = nil
            end

            u4.current = false
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v1 = {a1.onInputBegan, a1.onInputEnded, u17, a1.onFocusLost}
    local v2 = useCallback_2(
        function(a1_2) -- Line: 32; upvalues: u4 (val), u8 (val), a1 (val), u12 (val), u17 (val)
            if a1_2 and not u4.current then
                u8.current = a1.userInputService.InputBegan:Connect(a1.onInputBegan)
                u12.current = a1.userInputService.InputEnded:Connect(a1.onInputEnded)
                u4.current = true

                return
            end

            if not a1_2 and u4.current then
                u17()

                if a1.onFocusLost then
                    a1.onFocusLost()
                end
            end
        end,
        v1
    )
    local v3 = {u17}

    React.useEffect(
        function() -- Line: 53; upvalues: u4 (val), u17 (val)
            return function() -- Line: 54; upvalues: u4 (upval), u17 (upval)
                if u4.current then
                    u17()
                end
            end
        end,
        v3
    )

    return {focusChanged = v2, disconnectInputConnection = u17}
end