-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.EventReceivers.AuthDeeplinkEventReceiver
-- Decompile time: 6.84 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local React = require(Parent.React)
local useSignalState = require(Parent.SignalsReact).useSignalState
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local RoactServiceTags = require(Parent.RoactServiceTags)
local RoactNetworking = RoactServiceTags.RoactNetworking
local RoactAnalytics = RoactServiceTags.RoactAnalytics
local AppLinking = RoactServiceTags.AppLinking
local AppOmniRecommendationsRequest = RoactServiceTags.AppOmniRecommendationsRequest
local DeepLink = require(Parent.DeepLink)
local LoginStatus = require(Parent.RobloxAppEnums).LoginStatus
local RetrievalStatus = require(Parent.Http).Enum.RetrievalStatus
local useEffect = React.useEffect
local useCallback = React.useCallback
local useState = React.useState
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableDeepLinkHistoryWithModalAPI = SharedFlags.FFlagEnableDeepLinkHistoryWithModalAPI
local FFlagUseSignalsForAuthenticationStatus = SharedFlags.FFlagUseSignalsForAuthenticationStatus
local GetAuthenticationStatusStore = if not FFlagUseSignalsForAuthenticationStatus then
    nil
else
    require(Parent.AuthenticationStatus).GetAuthenticationStatusStore
local FFlagUseSignalsForStartup = SharedFlags.FFlagUseSignalsForStartup
local GetStartupStore = if not FFlagUseSignalsForStartup then
    nil
else
    require(Parent.StartupStore).GetStartupStore
local PostAuthDeepLinkAvailableSignal = require(script.Parent.PostAuthDeepLinkAvailableSignal)
local PostAuthPendingLuaUrlAvailableSignal = require(script.Parent.PostAuthPendingLuaUrlAvailableSignal)
local PreAuthDeepLinkHandler = require(script.Parent.PreAuthDeepLinkHandler)
local PreAuthDeepLinkUrlStore = require(AuthCommon.Stores).PreAuthDeepLinkUrlStore
local FFlagEnablePreAuthDeepLinkHandler = require(AuthCommon.Flags.FFlagEnablePreAuthDeepLinkHandler)

return function(a1)
    -- Line: 47
    -- upvalues: useRoactService (val), AppLinking (val), RoactNetworking (val), useDispatch (val)
    -- upvalues: AppOmniRecommendationsRequest (val), RoactAnalytics (val), useAppPolicy (val), useState (val)
    -- upvalues: FFlagUseSignalsForAuthenticationStatus (val), useSignalState (val), GetAuthenticationStatusStore (val)
    -- upvalues: LoginStatus (val), useSelector (val), FFlagUseSignalsForStartup (val), GetStartupStore (val)
    -- upvalues: RetrievalStatus (val), FFlagEnableDeepLinkHistoryWithModalAPI (val), DeepLink (val), useCallback (val)
    -- upvalues: PreAuthDeepLinkUrlStore (val), PostAuthDeepLinkAvailableSignal (val)
    -- upvalues: PostAuthPendingLuaUrlAvailableSignal (val), FFlagEnablePreAuthDeepLinkHandler (val)
    -- upvalues: PreAuthDeepLinkHandler (val), useEffect (val)
    local u3 = useRoactService(AppLinking)
    local monoDeps = a1.monoDeps
    local LaunchApp = monoDeps.LaunchApp
    local ResetAppState = monoDeps.ResetAppState
    local u21 = {
        networking = useRoactService(RoactNetworking),
        launchApp = LaunchApp,
        dispatch = useDispatch(),
        omniRecommendationsRequest = useRoactService(AppOmniRecommendationsRequest),
        analytics = useRoactService(RoactAnalytics),
        appPolicy = useAppPolicy(function(a1) -- Line: 59
            return a1
        end),
        resetAppState = ResetAppState,
    }
    local u24, u25 = useState({})
    local u28, u29 = useState({hasPendingUrl = false})
    local u40 = if not FFlagUseSignalsForAuthenticationStatus then
        useSelector(function(a1) -- Line: 95; upvalues: LoginStatus (upval)
            return a1.AuthenticationStatus.status == LoginStatus.LOGGED_OUT
        end)
    else
        (useSignalState(GetAuthenticationStatusStore(false).getStatus)) == LoginStatus.LOGGED_OUT
    local u53 = if not FFlagUseSignalsForStartup then
        useSelector(function(a1) -- Line: 101; upvalues: RetrievalStatus (upval)
            return a1.Startup.AppDataStatus ~= RetrievalStatus.NotStarted
        end)
    else
        useSignalState(GetStartupStore(false).getAppLoadingStarted)
    local u60 = nil

    if FFlagEnableDeepLinkHistoryWithModalAPI then
        u60 = DeepLink.DeepLinkLuaReceiverStatusStore(false)
    end

    local v1 = {u3, u40, u53, PostAuthDeepLinkAvailableSignal, u24, u28}
    local u101 = useCallback(
        function()
            -- Line: 110
            -- upvalues: u3 (val), u40 (val), u53 (val), PreAuthDeepLinkUrlStore (upval)
            -- upvalues: FFlagEnableDeepLinkHistoryWithModalAPI (upval), u60 (ref), DeepLink (upval), u24 (val)
            -- upvalues: PostAuthDeepLinkAvailableSignal (upval), u25 (val), u28 (val)
            -- upvalues: PostAuthPendingLuaUrlAvailableSignal (upval), u29 (val)
            -- upvalues: FFlagEnablePreAuthDeepLinkHandler (upval), PreAuthDeepLinkHandler (upval), u21 (val)
            if not u3 then
                return
            end

            local u3_2 = not u40

            if u3_2 then
                u3_2 = u53
            end

            if u3_2 then
                PreAuthDeepLinkUrlStore.setUrl(nil)

                if FFlagEnableDeepLinkHistoryWithModalAPI then
                    u60.setDeepLinkLuaPostAuthReceiverStatus(DeepLink.DeepLinkLuaPostAuthReceiverStatus.Ready, u24 and u24.url)
                end

                if u24 and u24.url then
                    PostAuthDeepLinkAvailableSignal:fire(u24)
                    u25({})
                end

                if u28 and u28.hasPendingUrl then
                    PostAuthPendingLuaUrlAvailableSignal:fire(u28)
                    u29({hasPendingUrl = false})
                end
            elseif FFlagEnableDeepLinkHistoryWithModalAPI then
                u60.setDeepLinkLuaPostAuthReceiverStatus(DeepLink.DeepLinkLuaPostAuthReceiverStatus.Disconnected, nil)
            end

            ;(u3:getAndClearLastPendingURL()):andThen(function(a1)
                -- Line: 152
                -- upvalues: u3_2 (val), PreAuthDeepLinkUrlStore (upval), u29 (upval)
                -- upvalues: PostAuthPendingLuaUrlAvailableSignal (upval)
                -- types: a1: table
                if a1 and a1.hasPendingUrl then
                    if u3_2 then
                        PostAuthPendingLuaUrlAvailableSignal:fire(a1)
                        return
                    end

                    PreAuthDeepLinkUrlStore.setUrl(a1.url)
                    u29(a1)
                end
            end)

            u3:listenForLuaURLs(function(a1, a2)
                -- Line: 169
                -- upvalues: FFlagEnablePreAuthDeepLinkHandler (upval), PreAuthDeepLinkHandler (upval), u21 (upval)
                -- upvalues: u3_2 (val), PreAuthDeepLinkUrlStore (upval), u25 (upval)
                -- upvalues: PostAuthDeepLinkAvailableSignal (upval)
                if FFlagEnablePreAuthDeepLinkHandler and PreAuthDeepLinkHandler.isPreauthDeeplink(a1) then
                    PreAuthDeepLinkHandler.firePreauthDeeplink(a1, u21)
                    return
                end

                if u3_2 then
                    PostAuthDeepLinkAvailableSignal:fire({url = a1, attributionUrl = a2})
                    return
                end

                PreAuthDeepLinkUrlStore.setUrl(a1)
                u25({url = a1, attributionUrl = a2})
            end)
        end,
        v1
    )
    local v2 = {u101}

    useEffect(
        function() -- Line: 202; upvalues: u101 (val), u3 (val)
            u101()
            return function() -- Line: 206; upvalues: u3 (upval)
                if u3 then
                    u3:stopListeningForLuaURLs()
                end
            end
        end,
        v2
    )

    return nil
end