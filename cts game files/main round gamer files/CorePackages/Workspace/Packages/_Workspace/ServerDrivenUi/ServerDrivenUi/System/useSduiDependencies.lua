-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.System.useSduiDependencies
-- Decompile time: 7.82 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)
local LinkingProtocol = require(Parent.LinkingProtocol).LinkingProtocol
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local LocalizationRoactContext = (require(Parent.Localization)).LocalizationRoactContext
local useNavigation = require(Parent.Navigation).useNavigation
local Foundation = require(Parent.Foundation)
local useCursor = Foundation.Hooks.useCursor
local FeedbackManagerInjectionContext = require(Parent.UIBlox).Core.Control.FeedbackManagerInjectionContext
local useRoactService = (require(Parent.RobloxAppHooks)).useRoactService
local RoactServiceTags = require(Parent.RoactServiceTags)
local AppEventIngestService = RoactServiceTags.AppEventIngestService
local AppSessionService = RoactServiceTags.AppSessionService
local RoactAnalyticsCommonGameEvents = RoactServiceTags.RoactAnalyticsCommonGameEvents
local RoactAnalytics = RoactServiceTags.RoactAnalytics
local RoactNetworking = RoactServiceTags.RoactNetworking
local SduiLogger = (require(Parent.SduiCoreSystem)).SduiLogger
local FFlagLuaAppSduiGameTileFeedback = (require(Parent.SharedFlags)).FFlagLuaAppSduiGameTileFeedback

return function(a1)
    -- Line: 32
    -- upvalues: useDispatch (val), useNavigation (val), useRoactService (val), RoactAnalytics (val)
    -- upvalues: RoactAnalyticsCommonGameEvents (val), AppEventIngestService (val), AppSessionService (val), React (val)
    -- upvalues: RoactNetworking (val), LocalizationRoactContext (val), useCursor (val), Foundation (val)
    -- upvalues: FFlagLuaAppSduiGameTileFeedback (val), FeedbackManagerInjectionContext (val), LinkingProtocol (val)
    -- upvalues: SduiLogger (val)
    local u2 = useDispatch()
    local v1 = useNavigation()
    local u7 = useRoactService(RoactAnalytics)
    local u10 = useRoactService(RoactAnalyticsCommonGameEvents)
    local u13 = useRoactService(AppEventIngestService)
    local u16 = useRoactService(AppSessionService)
    local u20 = React.useRef(v1)
    u20.current = v1
    local v2 = {u20}
    local u26 = React.useCallback(
        function() -- Line: 43; upvalues: u20 (val)
            return u20.current
        end,
        v2
    )
    local u29 = useRoactService(RoactNetworking)
    local u33 = React.useContext(LocalizationRoactContext)
    local u39 = useCursor(Foundation.Enums.CursorType.RoundedRect)
    local v3 = {u39}
    local u45 = React.useMemo(
        function() -- Line: 50; upvalues: u39 (val)
            return {tileCursor = u39}
        end,
        v3
    )
    local u62 = nil

    if FFlagLuaAppSduiGameTileFeedback then
        v3 = React.useContext(FeedbackManagerInjectionContext)
        local u55 = React.useRef(v3)
        u55.current = v3
        local v4 = {u55}
        u62 = React.useCallback(
            function(a1, a2, a3, a4) -- Line: 63; upvalues: u55 (val); types: a1: string, a3: string?, a4: table?
                return u55.current(a1, a2, a3, a4)
            end,
            v4
        )
    end

    return (React.useMemo(
        function()
            -- Line: 76
            -- upvalues: u2 (val), u26 (val), u7 (val), u10 (val), u13 (val), u16 (val), LinkingProtocol (upval)
            -- upvalues: SduiLogger (upval), u45 (val), a1 (val), u33 (val), u29 (val)
            -- upvalues: FFlagLuaAppSduiGameTileFeedback (upval), u62 (ref)
            return {
                dispatch = u2,
                getNavigation = u26,
                appAnalytics = u7,
                gameAnalytics = u10,
                eventIngest = u13,
                sessionService = u16,
                linkingProtocol = LinkingProtocol.default,
                logger = SduiLogger,
                cursors = u45,
                instrumentation = a1,
                localization = u33,
                networking = u29,
                triggerFeedback = if not FFlagLuaAppSduiGameTileFeedback then nil else u62,
            }
        end,
        {
            u2,
            u26,
            u7,
            u10,
            u13,
            a1,
            u16,
            u33,
            u29,
            u45,
            if not FFlagLuaAppSduiGameTileFeedback then nil else u62,
        }
    ))
end