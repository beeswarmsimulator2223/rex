-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FoundationFork.TextArea.useComposerKeyboardConnections
-- Decompile time: 3.40 ms

local UserInputService = game:GetService("UserInputService")
local Parent = (game:GetService("CorePackages")).Packages._Index.Foundation.Foundation.Parent
local React = require(Parent.React)

local function isReturnKey(a1) -- Line: 13
    local v1 = true

    if a1 ~= Enum.KeyCode.Return then
        v1 = a1 == Enum.KeyCode.KeypadEnter
    end

    return v1
end

return function(a1) -- Line: 17; upvalues: React (val), UserInputService (val); types: a1: table
    local u4 = React.useRef(false)
    local u8 = React.useRef(nil)
    local u13 = React.useCallback(
        function() -- Line: 21; upvalues: u8 (val), u4 (val)
            if u8.current then
                u8.current:Disconnect()

                u8.current = nil
            end

            u4.current = false
        end,
        {}
    )
    local useCallback_2 = React.useCallback
    local v1 = {a1.enabled, a1.onReturnPressed}
    local v2 = useCallback_2(
        function() -- Line: 29; upvalues: a1 (val), u4 (val), u8 (val), UserInputService (upval)
            if a1.enabled and not u4.current then
                u8.current = UserInputService.InputBegan:Connect(function(a1_2, a2)
                    -- Line: 35
                    -- upvalues: a1 (upval), UserInputService (upval)
                    -- types: a1_2: userdata, a2: boolean
                    local KeyCode = a1_2.KeyCode
                    local v1 = true

                    if KeyCode ~= Enum.KeyCode.Return then
                        v1 = KeyCode == Enum.KeyCode.KeypadEnter
                    end

                    if v1 then
                        a1.onReturnPressed(a2, UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift))
                    end
                end)
                u4.current = true
            end
        end,
        v1
    )
    local v3 = {u13}

    React.useEffect(
        function() -- Line: 48; upvalues: u13 (val)
            return function() -- Line: 49; upvalues: u13 (upval)
                u13()
            end
        end,
        v3
    )

    return {connect = v2, disconnect = u13}
end