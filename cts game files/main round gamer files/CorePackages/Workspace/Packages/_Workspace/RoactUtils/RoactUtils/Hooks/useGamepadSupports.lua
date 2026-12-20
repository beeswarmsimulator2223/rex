-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.useGamepadSupports
-- Decompile time: 2.86 ms

local UserInputService = game:GetService("UserInputService")
local Parent = (script:FindFirstAncestor("RoactUtils")).Parent
local React = require(Parent.React)
local useExternalEvent = require(script.Parent.useExternalEvent)
local doesGamepadSupportKeyCodes = require(script.Parent.doesGamepadSupportKeyCodes)

return function(a1, a2)
    -- Line: 17
    -- upvalues: React (val), doesGamepadSupportKeyCodes (val), UserInputService (val), useExternalEvent (val)
    -- types: a1: table
    local v1 = {a1, a2}
    local u8 = React.useCallback(
        function() -- Line: 18; upvalues: doesGamepadSupportKeyCodes (upval), a1 (val), UserInputService (upval)
            return doesGamepadSupportKeyCodes(a1, UserInputService:GetLastInputType())
        end,
        v1
    )
    local v2, u13 = React.useState(u8)
    local v3 = {u8}
    local u19 = React.useCallback(
        function() -- Line: 24; upvalues: u13 (val), u8 (val)
            u13(u8())
        end,
        v3
    )

    useExternalEvent(UserInputService.GamepadConnected, u19)
    useExternalEvent(UserInputService.GamepadDisconnected, u19)

    local v4 = {u19}
    React.useEffect(
        function() -- Line: 31; upvalues: u19 (val)
            u19()
        end,
        v4
    )

    return v2
end