-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.HoldToPlay.HoldToPlay.HoldToPlayLauncher
-- Decompile time: 1.96 ms

local HoldToPlay = script:FindFirstAncestor("HoldToPlay")
local Parent = HoldToPlay.Parent
local React = require(Parent.React)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local ButtonHoldStateEnum = FocusNavigationUtils.ButtonHoldStateEnum
local AppShortcutBarContext = require(Parent.AppShortcutBar).AppShortcutBarContext
local HoldToPlayLoader = require(HoldToPlay.HoldToPlayLoader)

return function(a1)
    -- Line: 37
    -- upvalues: AppShortcutBarContext (val), React (val), ButtonHoldStateEnum (val), FocusNavigationEventNameEnum (val)
    -- upvalues: HoldToPlayLoader (val)
    -- types: a1: table
    local u3 = AppShortcutBarContext.useDispatchButtonHoldStarted()
    local u6 = AppShortcutBarContext.useDispatchButtonHoldEnded()
    local useEffect = React.useEffect
    local v1 = {a1.holdState, a1.holdProgress, u3, u6}

    useEffect(
        function()
            -- Line: 41
            -- upvalues: a1 (val), ButtonHoldStateEnum (upval), u3 (val), FocusNavigationEventNameEnum (upval), u6 (val)
            if a1.holdState == ButtonHoldStateEnum.JUST_PRESSED then
                u3(FocusNavigationEventNameEnum.HoldToPlay, a1.holdProgress)
                return
            end

            if a1.holdState == ButtonHoldStateEnum.NOT_HELD then
                u6(FocusNavigationEventNameEnum.HoldToPlay)
            end
        end,
        v1
    )

    local useCallback = React.useCallback
    v1 = {
        a1.reportExperienceLaunched,
        a1.selectedEntry,
        a1.referralSource,
        a1.selectedIndex,
        a1.launchContext,
    }
    local v2 = useCallback(
        function(a1_2) -- Line: 50; upvalues: a1 (val); types: a1_2: string?
            a1.reportExperienceLaunched(a1.selectedEntry, a1.referralSource, nil, a1.launchContext, a1.selectedIndex, a1_2)
        end,
        v1
    )
    local selectedNavigationUniverseId = a1.selectedNavigationUniverseId
        or a1.selectedEntry and a1.selectedEntry.universeId or nil

    if not selectedNavigationUniverseId then
        return nil
    end

    if a1.holdState ~= ButtonHoldStateEnum.HOLDING
        and a1.holdState ~= ButtonHoldStateEnum.COMPLETED then
        return nil
    end

    return React.createElement(
        HoldToPlayLoader,
        {
            universeId = selectedNavigationUniverseId,
            shouldAttemptLaunch = a1.holdState == ButtonHoldStateEnum.COMPLETED,
            reportExperienceLaunched = v2,
            onLaunched = a1.cancelHold,
        }
    )
end