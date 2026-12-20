-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.FocusNavigation.SduiHoldToPlay
-- Decompile time: 11.69 ms

local GuiService = game:GetService("GuiService")
local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local GetInputModeStore = Responsive.GetInputModeStore
local Constants = (require(Parent.HoldToPlay)).Constants
local AppShortcutBarContext = require(Parent.AppShortcutBar).AppShortcutBarContext
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useButtonHold = FocusNavigationUtils.useButtonHold
local ButtonHoldStateEnum = FocusNavigationUtils.ButtonHoldStateEnum
local GamePlayButton = require(Parent.GamePlayButton)
local useOnPlayButtonCallback = GamePlayButton.useOnPlayButtonCallback
local usePlayButtonState = GamePlayButton.usePlayButtonState
local PlayButtonStates = GamePlayButton.PlayButtonStates
local RobloxAppSessionization = require(Parent.RobloxAppSessionization)
local SetGamePlaySession = RobloxAppSessionization.SetGamePlaySession
local SessionType = RobloxAppSessionization.SessionType
local HoldToPlayLauncher = require(Parent.DiscoveryAnalytics).Constants.Context.HoldToPlayLauncher

require(Parent.SduiCoreSystem)

local SduiFocusNavActions = require(ServerDrivenUi.FocusNavigation.SduiFocusNavActions)
local useSduiReportExperienceLaunched = (require(Parent.SduiSharedContent)).useSduiReportExperienceLaunched
local FFlagLuaAppSduiGameTileLaunchData = (require(Parent.SharedFlags)).FFlagLuaAppSduiGameTileLaunchData

return React.memo(function(a1)
    -- Line: 54
    -- upvalues: React (val), useButtonHold (val), Constants (val), ButtonHoldStateEnum (val)
    -- upvalues: AppShortcutBarContext (val), GuiService (val), GetInputModeStore (val), Responsive (val)
    -- upvalues: FocusNavigationEventNameEnum (val), usePlayButtonState (val), useOnPlayButtonCallback (val)
    -- upvalues: HoldToPlayLauncher (val), FFlagLuaAppSduiGameTileLaunchData (val)
    -- upvalues: useSduiReportExperienceLaunched (val), SetGamePlaySession (val), SessionType (val)
    -- upvalues: PlayButtonStates (val), SduiFocusNavActions (val)
    -- types: a1: table
    local dependencies = a1.sduiContext.dependencies
    local networking = dependencies.networking
    local sessionService = dependencies.sessionService
    local u8 = React.useRef(nil)
    local u14 = useButtonHold(Constants.SIGNAL_HOLD_INTENT_SECONDS, Constants.SIGNAL_HOLD_COMPLETE_SECONDS)
    local u27 = true

    if u14.holdState ~= ButtonHoldStateEnum.HOLDING then
        u27 = true

        if u14.holdState ~= ButtonHoldStateEnum.JUST_PRESSED then
            u27 = u14.holdState == ButtonHoldStateEnum.COMPLETED
        end
    end

    local u33 = u14.holdState == ButtonHoldStateEnum.COMPLETED
    local u36 = AppShortcutBarContext.useDispatchButtonHoldStarted()
    local u39 = AppShortcutBarContext.useDispatchButtonHoldEnded()
    local useMemo = React.useMemo
    local v1 = {a1.guiObject}
    local v2 = useMemo(
        function() -- Line: 69; upvalues: a1 (val), GuiService (upval)
            if a1.guiObject then
                return a1.guiObject
            end

            return GuiService.SelectedCoreObject
        end,
        v1
    )
    local u57 = true

    if u14.holdState ~= ButtonHoldStateEnum.HOLDING then
        u57 = u14.holdState == ButtonHoldStateEnum.COMPLETED
    end

    local useEffect = React.useEffect
    local v3 = {u57, a1.setDisabledForHold}

    useEffect(
        function() -- Line: 80; upvalues: u57 (val), GetInputModeStore (upval), a1 (val), Responsive (upval)
            if u57 then
                local v1 = GetInputModeStore(false).getLastInputType(false)

                if a1.setDisabledForHold and v1 == Responsive.Input.Directional then
                    a1.setDisabledForHold(true)
                end
            end

            return function() -- Line: 88; upvalues: a1 (upval)
                if a1.setDisabledForHold then
                    a1.setDisabledForHold(false)
                end
            end
        end,
        v3
    )

    local useEffect_2 = React.useEffect
    v3 = {u27, u14.holdProgress, u36, u39}

    useEffect_2(
        function()
            -- Line: 100
            -- upvalues: u8 (val), u27 (val), u36 (val), FocusNavigationEventNameEnum (upval), u14 (val), u39 (val)
            if not u8.current and u27 then
                u8.current = true
                u36(FocusNavigationEventNameEnum.HoldToPlay, u14.holdProgress)

                return
            end

            if u8.current and not u27 then
                u39(FocusNavigationEventNameEnum.HoldToPlay)

                u8.current = false
            end
        end,
        v3
    )

    local u91 = usePlayButtonState(networking, a1.universeId)
    local u120 = useOnPlayButtonCallback(a1.universeId, nil, HoldToPlayLauncher, nil, nil, if not FFlagLuaAppSduiGameTileLaunchData then nil else a1.experienceJoinData, if not FFlagLuaAppSduiGameTileLaunchData then nil else a1.placeIdOverride)
    local u179 = useSduiReportExperienceLaunched(a1.sduiContext, a1.analyticsContext, a1.universeId, if not FFlagLuaAppSduiGameTileLaunchData then a1.placeId else if not a1.placeIdOverride then a1.placeId else a1.placeIdOverride, if not FFlagLuaAppSduiGameTileLaunchData then nil else if not a1.placeIdOverride then nil else a1.placeId, nil, if not FFlagLuaAppSduiGameTileLaunchData then nil else if not a1.experienceJoinData then nil else a1.experienceJoinData.launchData)
    local useEffect_3 = React.useEffect
    local v4 = {u33, u14.cancelHold, u91.playButtonState, sessionService, u179, u120}

    useEffect_3(
        function()
            -- Line: 133
            -- upvalues: u33 (val), u91 (val), SetGamePlaySession (upval), sessionService (val), SessionType (upval)
            -- upvalues: u120 (val), u179 (val), u14 (val), PlayButtonStates (upval)
            if u33 then
                local playButtonState = u91.playButtonState
                SetGamePlaySession(sessionService, SessionType.StructuralIdentifier.GamePlayFromHoldToPlay, true)
                u120(playButtonState, u179)

                if u14.cancelHold and playButtonState == PlayButtonStates.Playable then
                    u14.cancelHold()
                end
            end
        end,
        v4
    )

    return React.createElement(
        SduiFocusNavActions,
        {
            focusNavActions = React.useMemo(
                function() -- Line: 153; upvalues: FocusNavigationEventNameEnum (upval), u14 (val)
                    local v1 = {}
                    local v2 = {}
                    v2[Enum.KeyCode.ButtonA] = FocusNavigationEventNameEnum.HoldToPlay
                    v1.keys = v2
                    v2 = {}
                    v2[FocusNavigationEventNameEnum.HoldToPlay] = {handler = u14.eventHandler}
                    v1.events = v2

                    return v1
                end,
                {u14.eventHandler}
            ),
            guiObject = v2,
        }
    )
end)