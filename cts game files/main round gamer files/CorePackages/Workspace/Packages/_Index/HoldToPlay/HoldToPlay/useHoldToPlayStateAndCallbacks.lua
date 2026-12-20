-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.HoldToPlay.HoldToPlay.useHoldToPlayStateAndCallbacks
-- Decompile time: 1.65 ms

local HoldToPlay = script:FindFirstAncestor("HoldToPlay")
local Parent = HoldToPlay.Parent
local React = require(Parent.React)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local useButtonHold = FocusNavigationUtils.useButtonHold
local Constants = require(HoldToPlay.Constants)
local ButtonHoldStateEnum = FocusNavigationUtils.ButtonHoldStateEnum

return function(a1, a2)
    -- Line: 13
    -- upvalues: useButtonHold (val), Constants (val), React (val), ButtonHoldStateEnum (val)
    -- types: a1: number?, a2: number?
    local v1 = useButtonHold(a1 or Constants.SIGNAL_HOLD_INTENT_SECONDS, a2 or Constants.SIGNAL_HOLD_COMPLETE_SECONDS)
    local v2, u20 = React.useState(nil)
    local u24, u25 = React.useState(nil)
    local v3, u30 = React.useState(nil)
    local v4 = React.useCallback(
        function(a1, a2, a3) -- Line: 24; upvalues: u30 (val), u25 (val), u20 (val)
            u30(a1)
            u25(a2)
            u20(a3)
        end,
        {}
    )
    local v5 = React.useCallback(
        function() -- Line: 30; upvalues: u20 (val), u25 (val), u30 (val)
            u20(nil)
            u25(nil)
            u30(nil)
        end,
        {}
    )
    local u49 = true

    if v1.holdState ~= ButtonHoldStateEnum.HOLDING then
        u49 = v1.holdState == ButtonHoldStateEnum.COMPLETED
    end

    local v6 = {u49, u24}
    local v7 = React.useCallback(
        function(a1) -- Line: 38; upvalues: u49 (val), u24 (val); types: a1: number
            return u49 and u24 and a1 == u24
        end,
        v6
    )

    return {
        selectedEntry = v3,
        selectedIndex = u24,
        selectedNavigationUniverseId = v2,
        onHoldableFocused = v4,
        onHoldableUnfocused = v5,
        shouldRenderHoldToPlayLauncher = v3 ~= nil,
        shouldDisableHoldable = v7,
        holdState = v1.holdState,
        holdProgress = v1.holdProgress,
        cancelHold = v1.cancelHold,
        holdToPlayEventHandler = v1.eventHandler,
    }
end