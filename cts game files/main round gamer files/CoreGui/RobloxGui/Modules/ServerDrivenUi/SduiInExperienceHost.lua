-- Script path: game:GetService("CoreGui").RobloxGui.Modules.ServerDrivenUi.SduiInExperienceHost
-- Decompile time: 9.56 ms

local CorePackages = game:GetService("CorePackages")
local EventIngestService = game:GetService("EventIngestService")
local HttpService = game:GetService("HttpService")
local SessionService = game:GetService("SessionService")
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local Signals = require(CorePackages.Packages.Signals)
local Analytics = require(CorePackages.Workspace.Packages.Analytics).Analytics
local EventIngest = require(CorePackages.Workspace.Packages.Analytics).AnalyticsReporters.EventIngest
local requestInternalWrapper = require(CorePackages.Workspace.Packages.Http).NetworkLayers.requestInternalWrapper
local LinkingProtocol = require(CorePackages.Workspace.Packages.LinkingProtocol).LinkingProtocol
local LocalizationRoactContext = require(CorePackages.Workspace.Packages.Localization).LocalizationRoactContext
local ServiceProvider = require(CorePackages.Workspace.Packages.RoactServices).RoactServices.ServiceProvider
local RoactServiceTags = require(CorePackages.Workspace.Packages.RoactServiceTags)
local StoreContext = require(CorePackages.Packages.RoactRodux).StoreContext
local FeedbackManagerInjectionContext = require(CorePackages.Packages.UIBlox).Core.Control.FeedbackManagerInjectionContext
local GetAppPolicyStore = require(CorePackages.Workspace.Packages.UniversalAppPolicy).GetAppPolicyStore
local SduiCoreSystem = require(CorePackages.Workspace.Packages.SduiCoreSystem)
local SduiInstrumentation = SduiCoreSystem.SduiInstrumentation
local SduiLogger = SduiCoreSystem.SduiLogger
local u101 = nil

local function getServices()
    -- Line: 51
    -- upvalues: u101 (ref), Analytics (val), EventIngest (val), EventIngestService (val), requestInternalWrapper (val)
    -- upvalues: HttpService (val), SessionService (val)
    if u101 == nil then
        u101 = {
            appAnalytics = Analytics.new(),
            eventIngest = EventIngest.new(EventIngestService),
            networking = requestInternalWrapper(HttpService),
            sessionService = SessionService,
        }
    end

    return u101
end

local function reportRoduxUnavailable(a1) -- Line: 63; upvalues: SduiLogger (val), SduiCoreSystem (val)
    local reportError = SduiLogger.reportError
    local RoduxUnavailable = SduiCoreSystem.SduiErrors.SduiErrorType.RoduxUnavailable
    local v1 = {message = "Dispatched without a Rodux store"}
    local type = if typeof(a1) ~= "table" then typeof(a1) else a1.type
    v1.name = type

    reportError(RoduxUnavailable, v1, "unknown")
end

local function createUnavailableDependency(a1, a2) -- Line: 71; upvalues: SduiLogger (val); types: a2: string
    return (setmetatable(
        {},
        {
            __index = function(a1_2, a2_2) -- Line: 73; upvalues: SduiLogger (upval), a1 (val), a2 (val)
                return function() -- Line: 74; upvalues: SduiLogger (upval), a1 (upval), a2 (upval), a2_2 (val)
                    SduiLogger.reportError(
                        a1,
                        {
                            message = ("%* is unavailable in experience"):format(a2),
                            name = tostring(a2_2),
                        },
                        "unknown"
                    )
                    return nil
                end
            end,
        }
    ))
end

local u110 = createUnavailableDependency(SduiCoreSystem.SduiErrors.SduiErrorType.NavigationUnavailable, "Navigation")
local u116 = createUnavailableDependency(SduiCoreSystem.SduiErrors.SduiErrorType.GameAnalyticsUnavailable, "GameAnalytics")

local function getNavigation() -- Line: 90; upvalues: u110 (val)
    return u110
end

local function useTriggerFeedback() -- Line: 94; upvalues: React (val), FeedbackManagerInjectionContext (val)
    local v1 = React.useContext(FeedbackManagerInjectionContext)
    local u7 = React.useRef(v1)
    u7.current = v1

    return React.useCallback(
        function(a1, a2, a3, a4) -- Line: 99; upvalues: u7 (val); types: a1: string, a3: string?, a4: table?
            return u7.current(a1, a2, a3, a4)
        end,
        {u7}
    )
end

local function useGlobalDependencies()
    -- Line: 112
    -- upvalues: React (val), SduiInstrumentation (val), LocalizationRoactContext (val), Foundation (val)
    -- upvalues: useTriggerFeedback (val), getServices (val), reportRoduxUnavailable (val), getNavigation (val)
    -- upvalues: u116 (val), LinkingProtocol (val), SduiLogger (val)
    local u4 = React.useMemo(
        function() -- Line: 113; upvalues: SduiInstrumentation (upval)
            return SduiInstrumentation.new()
        end,
        {}
    )
    local u8 = React.useContext(LocalizationRoactContext)
    local u16 = Foundation.Hooks.useCursor(Foundation.Enums.CursorType.RoundedRect)
    local u18 = useTriggerFeedback()

    return React.useMemo(
        function()
            -- Line: 120
            -- upvalues: getServices (upval), reportRoduxUnavailable (upval), getNavigation (upval), u116 (upval)
            -- upvalues: LinkingProtocol (upval), SduiLogger (upval), u16 (val), u4 (val), u8 (val), u18 (val)
            local v1 = getServices()
            return {
                dispatch = reportRoduxUnavailable,
                getNavigation = getNavigation,
                appAnalytics = v1.appAnalytics,
                gameAnalytics = u116,
                eventIngest = v1.eventIngest,
                sessionService = v1.sessionService,
                linkingProtocol = LinkingProtocol.default,
                logger = SduiLogger,
                cursors = {tileCursor = u16},
                instrumentation = u4,
                localization = u8,
                networking = v1.networking,
                triggerFeedback = u18,
            }
        end,
        {u4, u8, u16, u18}
    )
end

local function useScopedDependencies()
    -- Line: 141
    -- upvalues: React (val), StoreContext (val), reportRoduxUnavailable (val)
    local u3 = React.useContext(StoreContext)
    local v1 = {u3}
    local u9 = React.useCallback(
        function(a1) -- Line: 143; upvalues: u3 (val), reportRoduxUnavailable (upval)
            if u3 then
                u3:dispatch(a1)
                return
            end

            reportRoduxUnavailable(a1)
        end,
        v1
    )

    return React.useMemo(
        function() -- Line: 151; upvalues: u9 (val)
            return {dispatch = u9}
        end,
        {u9}
    )
end

return (React.memo(function(a1)
    -- Line: 156
    -- upvalues: useGlobalDependencies (val), useScopedDependencies (val), React (val), SduiCoreSystem (val)
    -- upvalues: Foundation (val), GetAppPolicyStore (val), Signals (val), getServices (val), ServiceProvider (val)
    -- upvalues: RoactServiceTags (val)
    -- types: a1: table
    local u2 = useGlobalDependencies()
    local u4 = useScopedDependencies()
    local v1, u9 = React.useState(false)
    local useLayoutEffect = React.useLayoutEffect
    local v2 = {u2, u4, a1.surfaceKey}

    useLayoutEffect(
        function() -- Line: 162; upvalues: SduiCoreSystem (upval), u2 (val), a1 (val), u4 (val), u9 (val)
            local v1 = SduiCoreSystem.getSduiServiceDependenciesStore()
            v1.setDependencies(u2)

            local v2 = v1.setScopedDependencies(a1.surfaceKey, u4)
            u9(true)

            return v2
        end,
        v2
    )

    local u21 = Foundation.Hooks.useTokens()
    local v3 = {u21}

    React.useEffect(
        function() -- Line: 171; upvalues: SduiCoreSystem (upval), u21 (val)
            SduiCoreSystem.getSduiTokensStore().setTokens(u21)
        end,
        v3
    )

    React.useEffect(
        function() -- Line: 176; upvalues: GetAppPolicyStore (upval), Signals (upval), SduiCoreSystem (upval)
            local getAppPolicy = (GetAppPolicyStore(false)).getAppPolicy
            return Signals.createEffect(function(a1)
                -- Line: 178
                -- upvalues: SduiCoreSystem (upval), getAppPolicy (val)
                SduiCoreSystem.getSduiPolicyStore().setAppPolicy(getAppPolicy(a1))
            end)
        end,
        {}
    )

    if not v1 then
        return nil
    end

    local v4 = getServices()
    local createElement = React.createElement
    local v5 = {}
    local v6 = {}
    v6[RoactServiceTags.RoactNetworking] = v4.networking
    v6[RoactServiceTags.AppEventIngestService] = v4.eventIngest
    v6[RoactServiceTags.RoactAnalytics] = v4.appAnalytics
    v6[RoactServiceTags.AppSessionService] = v4.sessionService
    v5.services = v6

    return createElement(
        ServiceProvider,
        v5,
        {Children = React.createElement(React.Fragment, nil, a1.children)}
    )
end))