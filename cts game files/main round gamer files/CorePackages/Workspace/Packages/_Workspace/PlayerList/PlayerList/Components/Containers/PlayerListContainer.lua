-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Containers.PlayerListContainer
-- Decompile time: 10.07 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Signals = require(Parent_2.Signals)
local SignalsReact = require(Parent_2.SignalsReact)
local ReactFocusNavigation = require(Parent_2.ReactFocusNavigation)

require(Parent_2.LeaderboardStore)

local LocalizationService = game:GetService("LocalizationService")
local InExperienceLocales = require(Parent_2.InExperienceLocales)
local LocalizationProvider = require(Parent_2.Localization).LocalizationProvider
local LeaderboardStoreContext = require(Parent.Common.LeaderboardStoreContext)
local LayoutValuesContext = require(Parent.Common.LayoutValuesContext)
local GameTextTranslatorContext = require(Parent.Common.GameTextTranslatorContext)
local PlayerListVisibilityStore = require(Parent.Common.PlayerListVisibilityStore)
local CreateLayoutValues = require(Parent.Common.CreateLayoutValues)
local PlatformLeaderboardContainer = require(Parent.Components.Containers.PlatformLeaderboardContainer)
local FocusNavigationContext = ReactFocusNavigation.FocusNavigationContext
local FocusNavigationService = ReactFocusNavigation.FocusNavigationService
local FFlagEnablePlayerListExposureEvents = require(Parent.Flags.FFlagEnablePlayerListExposureEvents)
local FFlagPlayerListLocalizeGameText = require(Parent.Flags.FFlagPlayerListLocalizeGameText)
local FFlagPlayerListReskin = require(Parent.Flags.FFlagPlayerListReskin)
local FStringPlayerListIXPLayer = require(Parent.Flags.FStringPlayerListIXPLayer)
local IXPService = game:GetService("IXPService")
local u80 = nil

local function getLeaderboardViewChangeTelemetry() -- Line: 33; upvalues: u80 (ref), Parent (val)
    if u80 == nil then
        u80 = require(Parent.Common.LeaderboardViewChangeTelemetry)
    end

    return u80
end

return (React.memo(function(a1)
    -- Line: 48
    -- upvalues: FFlagPlayerListReskin (val), React (val), CreateLayoutValues (val), FocusNavigationService (val)
    -- upvalues: ReactFocusNavigation (val), SignalsReact (val), FFlagEnablePlayerListExposureEvents (val)
    -- upvalues: IXPService (val), FStringPlayerListIXPLayer (val), FFlagPlayerListLocalizeGameText (val)
    -- upvalues: InExperienceLocales (val), LocalizationService (val), Signals (val), PlayerListVisibilityStore (val)
    -- upvalues: u80 (ref), Parent (val), PlatformLeaderboardContainer (val), LeaderboardStoreContext (val)
    -- upvalues: LayoutValuesContext (val), FocusNavigationContext (val), GameTextTranslatorContext (val)
    -- upvalues: LocalizationProvider (val)
    -- types: a1: table
    local v1, v2

    if not FFlagPlayerListReskin then
        v1 = CreateLayoutValues(a1.isTenFoot or false, a1.TopBarConstants)
        v2 = FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
    else
        local useMemo = React.useMemo
        local v3 = {a1.isTenFoot, a1.TopBarConstants}
        v1 = useMemo(
            function() -- Line: 52; upvalues: CreateLayoutValues (upval), a1 (val)
                return CreateLayoutValues(a1.isTenFoot or false, a1.TopBarConstants)
            end,
            v3
        )
        v2 = React.useMemo(
            function() -- Line: 55; upvalues: FocusNavigationService (upval), ReactFocusNavigation (upval)
                return FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
            end,
            {}
        )
    end

    local v4 = SignalsReact.useSignalState(a1.leaderboardStore)

    if FFlagEnablePlayerListExposureEvents then
        React.useEffect(
            function() -- Line: 65; upvalues: IXPService (upval), FStringPlayerListIXPLayer (upval)
                IXPService:LogFlagLinkedUserLayerExposure(FStringPlayerListIXPLayer)
            end,
            {}
        )
    end

    local v5 = nil

    if FFlagPlayerListLocalizeGameText then
        v5 = React.useMemo(
            function() -- Line: 72; upvalues: InExperienceLocales (upval), LocalizationService (upval)
                return InExperienceLocales.Localization.new(LocalizationService.RobloxLocaleId)
            end,
            {}
        )
    end

    if FFlagPlayerListReskin then
        React.useEffect(
            function()
                -- Line: 80
                -- upvalues: Signals (upval), PlayerListVisibilityStore (upval), u80 (upval), Parent (upval)
                local u0 = false
                return (Signals.createEffect(function(a1)
                    -- Line: 82
                    -- upvalues: PlayerListVisibilityStore (upval), u0 (ref), u80 (upval), Parent (upval)
                    local v1 = PlayerListVisibilityStore.getEffectiveVisible(a1)

                    if not u0 then
                        u0 = true
                        return
                    end

                    if u80 == nil then
                        u80 = require(Parent.Common.LeaderboardViewChangeTelemetry)
                    end

                    u80.logVisibility(v1, true)
                end))
            end,
            {}
        )
    end

    local v6 = React.createElement(
        LeaderboardStoreContext.Provider,
        {value = v4},
        {
            LayoutValuesProvider = React.createElement(
                LayoutValuesContext.Provider,
                {value = v1},
                {
                    FocusNavigationProvider = React.createElement(
                        FocusNavigationContext.Provider,
                        {value = v2},
                        if not FFlagPlayerListReskin then
                            a1.children
                        else
                            React.createElement(
                                PlatformLeaderboardContainer,
                                {},
                                a1.children
                            )
                    ),
                }
            ),
        }
    )
    local v7 = if not FFlagPlayerListLocalizeGameText or not a1.translateGameText then
        v6
    else
        React.createElement(
            GameTextTranslatorContext.Provider,
            {value = a1.translateGameText},
            {LeaderboardStoreProvider = v6}
        )

    if FFlagPlayerListLocalizeGameText then
        return React.createElement(
            LocalizationProvider,
            {localization = v5},
            {LeaderboardTree = v7}
        )
    end

    return v7
end))