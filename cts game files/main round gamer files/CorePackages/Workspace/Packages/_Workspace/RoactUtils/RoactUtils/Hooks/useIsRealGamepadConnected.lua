-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.useIsRealGamepadConnected
-- Decompile time: 2.10 ms

local RoactUtils = script:FindFirstAncestor("RoactUtils")
local Parent = RoactUtils.Parent
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local useExternalEvent = require(script.Parent.useExternalEvent)
local TvRemoteUtils = require(RoactUtils.TvRemoteUtils)

return function()
    -- Line: 17
    -- upvalues: React (val), TvRemoteUtils (val), useExternalEvent (val), UserInputService (val)
    local v1, u5 = React.useState(TvRemoteUtils.isRealGamepadConnected)
    local u10 = React.useCallback(
        function() -- Line: 20; upvalues: u5 (val), TvRemoteUtils (upval)
            u5(TvRemoteUtils.isRealGamepadConnected())
        end,
        {}
    )

    useExternalEvent(UserInputService.GamepadConnected, u10)
    useExternalEvent(UserInputService.GamepadDisconnected, u10)

    local v2 = {u10}
    React.useEffect(
        function() -- Line: 27; upvalues: u10 (val)
            u10()
        end,
        v2
    )

    return v1
end