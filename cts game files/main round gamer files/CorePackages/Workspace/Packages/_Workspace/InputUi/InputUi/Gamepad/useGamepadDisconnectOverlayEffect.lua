-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InputUi.InputUi.Gamepad.useGamepadDisconnectOverlayEffect
-- Decompile time: 2.65 ms

local Parent = script:FindFirstAncestor("InputUi").Parent
local React = require(Parent.React)
local useInputType = require(Parent.RoactUtils).Hooks.useInputType
local InputTypeConstants = require(Parent.InputType).InputTypeConstants
local useIsGamepad = require(Parent.RoactUtils).Hooks.useIsGamepad
local useGamepadConnectedEvent = require(script.Parent.useGamepadConnectedEvent)
local u33 = game:DefineFastFlag("EnableGamepadHookForCorescriptGlobalEffects", false)

return function(a1, a2, a3, a4)
    -- Line: 11
    -- upvalues: u33 (val), useIsGamepad (val), useInputType (val), InputTypeConstants (val), React (val)
    -- upvalues: useGamepadConnectedEvent (val)
    -- types: a1: function, a2: function, a4: string?
    local u14 = if not u33 then useInputType() == InputTypeConstants.Gamepad else useIsGamepad()
    local u18 = React.useRef(false)
    local v1 = {a2}
    local v2 = {u14, a1}

    useGamepadConnectedEvent(
        React.useCallback(
            function() -- Line: 26; upvalues: u18 (val), a3 (val), a4 (val), a2 (val)
                if u18.current then
                    a3:sendEventDeferred(
                        a4 or "",
                        "gamepadConnectionEvent",
                        {connectionEvent = "gamepadReconnected"}
                    )

                    u18.current = false
                    a2()
                end
            end,
            v1
        ),
        (React.useCallback(
            function() -- Line: 38; upvalues: u14 (ref), u18 (val), a3 (val), a4 (val), a1 (val)
                if not u14 then
                    return
                end

                if not u18.current then
                    a3:sendEventDeferred(
                        a4 or "",
                        "gamepadConnectionEvent",
                        {connectionEvent = "gamepadDisconnected"}
                    )

                    u18.current = true
                    a1()
                end
            end,
            v2
        ))
    )
end