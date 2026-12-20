-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAvailability.DiscoveryAvailability.useClientCacheFallbackBannerConfig
-- Decompile time: 5.14 ms

local DiscoveryAvailability = script:FindFirstAncestor("DiscoveryAvailability")
local Parent = DiscoveryAvailability.Parent
local React = require(Parent.React)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local NavigationRodux = require(Parent.NavigationRodux)
local selectCurrentRoactNavigationRoute = NavigationRodux.Selectors.selectCurrentRoactNavigationRoute
local GetLegacyNavigationStore = NavigationRodux.GetLegacyNavigationStore
local SharedFlags = require(Parent.SharedFlags)
local FFlagSignalsNavP3fGameDetails = SharedFlags.FFlagSignalsNavP3fGameDetails
local FFlagUseSignalsForStartup = SharedFlags.FFlagUseSignalsForStartup
local FFlagLuaAppEnableSduiHomePage = SharedFlags.FFlagLuaAppEnableSduiHomePage
local GetStartupStore = if not FFlagUseSignalsForStartup then
    nil
else
    require(Parent.StartupStore).GetStartupStore
local AppPage = require(Parent.RobloxAppEnums).AppPage
local RetrievalStatus = require(Parent.Http).Enum.RetrievalStatus
local RobloxAppHooks = require(Parent.RobloxAppHooks)

require(Parent.LuauPolyfill)

local Promise = require(Parent.Promise)
local SignalsReact = require(Parent.SignalsReact)
local Signals = require(Parent.Signals)
local Signals_2 = require(DiscoveryAvailability.Signals)
local useRoactService = RobloxAppHooks.useRoactService
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local AppOmniRecommendationsRequest = require(Parent.RoactServiceTags).AppOmniRecommendationsRequest
local AppLogging = require(Parent.RoactServiceTags).AppLogging
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local OmniFeedConstants = (require(Parent.DiscoveryTypes)).OmniFeedConstants

return function(a1, a2)
    -- Line: 45
    -- upvalues: useDispatch (val), FFlagSignalsNavP3fGameDetails (val), React (val), Signals (val)
    -- upvalues: GetLegacyNavigationStore (val), AppPage (val), Signals_2 (val), SignalsReact (val), useSelector (val)
    -- upvalues: selectCurrentRoactNavigationRoute (val), useRoactService (val), RoactNetworking (val)
    -- upvalues: AppOmniRecommendationsRequest (val), AppLogging (val), FFlagUseSignalsForStartup (val)
    -- upvalues: GetStartupStore (val), RetrievalStatus (val), FFlagLuaAppEnableSduiHomePage (val)
    -- upvalues: DiscoveryEventErrorLogger (val), Promise (val), OmniFeedConstants (val)
    -- types: a1: function, a2: function
    local v1
    local u3 = useDispatch()
    local routeName = nil
    local v2 = nil

    if not FFlagSignalsNavP3fGameDetails then
        local v3 = useSelector(selectCurrentRoactNavigationRoute)
        routeName = if not v3 then AppPage.Home else v3.routeName
    else
        v2 = SignalsReact.useSignalState(
            (React.useMemo(
                function()
                    -- Line: 53
                    -- upvalues: Signals (upval), GetLegacyNavigationStore (upval), AppPage (upval), Signals_2 (upval)
                    return Signals.createComputed(function(a1)
                        -- Line: 54
                        -- upvalues: GetLegacyNavigationStore (upval), AppPage (upval), Signals_2 (upval)
                        local v1 = GetLegacyNavigationStore(false).getCurrentRoute(a1)
                        local routeName = if not v1 then AppPage.Home else v1.routeName
                        local v2 = Signals_2.getCacheStore().getHomePageDataSource(a1)
                        local v3 = false

                        if routeName == AppPage.Home then
                            v3 = v2 == "Cache"
                        end

                        return v3
                    end)
                end,
                {}
            ))
        )
    end

    local u25 = useRoactService(RoactNetworking)
    local u28 = useRoactService(AppOmniRecommendationsRequest)
    local u31 = useRoactService(AppLogging)
    local v4 = if not FFlagUseSignalsForStartup then
        useSelector(function(a1) -- Line: 73
            return a1.Startup.HomePageDataStatus
        end)
    else
        SignalsReact.useSignalState(GetStartupStore(false).getHomePageDataStatus)
    local v5 = SignalsReact.useSignalState(Signals_2.getCacheStore().getHomePageDataSource)

    if not FFlagSignalsNavP3fGameDetails then
        v1 = false

        if routeName == AppPage.Home then
            v1 = false

            if v4 == RetrievalStatus.Done then
                v1 = v5 == "Cache"
            end
        end
    else
        v1 = v2 and v4 == RetrievalStatus.Done
    end

    local useCallback = React.useCallback
    local v6 = {}
    local v7 = routeName
    v6[1] = u3
    v6[2] = u25
    v6[3] = u28
    v6[4] = u31
    v6[5] = v7
    v6[6] = if not FFlagLuaAppEnableSduiHomePage then nil else a1
    v6[7] = if not FFlagLuaAppEnableSduiHomePage then nil else a2

    return {
        shouldShowBanner = v1,
        onRefreshButtonClick = useCallback(
            function()
                -- Line: 87
                -- upvalues: FFlagSignalsNavP3fGameDetails (upval), GetLegacyNavigationStore (upval), AppPage (upval)
                -- upvalues: routeName (ref), FFlagLuaAppEnableSduiHomePage (upval), a2 (val)
                -- upvalues: DiscoveryEventErrorLogger (upval), Promise (upval), u3 (val), a1 (val), u25 (val)
                -- upvalues: u28 (val), OmniFeedConstants (upval), u31 (val)
                local v1, v2

                if not FFlagSignalsNavP3fGameDetails then
                    v1 = routeName == AppPage.Home
                else
                    v2 = GetLegacyNavigationStore(false).getCurrentRoute(false)
                    local routeName_2 = if not v2 then AppPage.Home else v2.routeName
                    v1 = routeName_2 == AppPage.Home
                end

                if not v1 then
                    DiscoveryEventErrorLogger.reportError("ClientCacheFallbackBannerRefreshError", "Current page is not the home page")
                    return Promise.reject()
                end

                if not FFlagLuaAppEnableSduiHomePage then
                    return (u3((a1(u25, u28, AppPage.Home, nil, nil, OmniFeedConstants.OmniRecommendationsRequestIntent.ManualRefresh, u31)))):catch(function(a1)
                        -- Line: 122
                        -- upvalues: DiscoveryEventErrorLogger (upval), Promise (upval)
                        DiscoveryEventErrorLogger.reportError("ClientCacheFallbackBannerRefreshError", "Error refreshing omni recommendations")
                        return Promise.reject(a1)
                    end)
                end

                v2 = a2()

                if v2 then
                    return v2:catch(function(a1)
                        -- Line: 102
                        -- upvalues: DiscoveryEventErrorLogger (upval), Promise (upval)
                        DiscoveryEventErrorLogger.reportError("ClientCacheFallbackBannerRefreshError", "Error refreshing SDUI home page")
                        return Promise.reject(a1)
                    end)
                end

                return Promise.resolve()
            end,
            v6
        ),
    }
end