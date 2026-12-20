-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Hooks.useOpenDisclaimerLinks
-- Decompile time: 4.48 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local AppLinking = require(Parent.RoactServiceTags).AppLinking
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnablePioneerLandingPageLayout = SharedFlags.FFlagEnablePioneerLandingPageLayout
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local AppPage = require(Parent.RobloxAppEnums).AppPage
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local AuthAnalytics = require(Parent.AuthAnalytics)
local authFormInteraction = AuthAnalytics.Events.authFormInteraction
local EventStreamConstants = AuthAnalytics.EventStreamConstants
local OpenExternalBrowser = require(AuthCommon.Thunks.OpenExternalBrowser)
local TransitionAnimation = require(AuthCommon.Enums.TransitionAnimation)

return function(a1)
    -- Line: 50
    -- upvalues: useDispatch (val), useRoactService (val), AppLinking (val), useAppPolicy (val)
    -- upvalues: FFlagEnablePioneerLandingPageLayout (val), OpenExternalBrowser (val), AppPage (val)
    -- upvalues: TransitionAnimation (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val)
    -- upvalues: NavigateDown (val), React (val), authFormInteraction (val), EventStreamConstants (val)
    -- upvalues: UrlBuilder (val)
    -- types: a1: table?
    local u2 = useDispatch()
    local u5 = useRoactService(AppLinking)
    local u8 = useAppPolicy(function(a1) -- Line: 53
        return a1.shouldUseExternalBrowserForDisclaimerLinks()
    end)
    local u13 = nil

    if FFlagEnablePioneerLandingPageLayout then
        u13 = if not a1 then false else a1.disableExternalLinks == true
    end

    local v1 = {u8, u5, u2, if not FFlagEnablePioneerLandingPageLayout then nil else u13}
    local u41 = React.useCallback(
        function(a1, a2)
            -- Line: 61
            -- upvalues: u8 (val), u13 (ref), OpenExternalBrowser (upval), u5 (val), AppPage (upval)
            -- upvalues: TransitionAnimation (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
            -- upvalues: u2 (val), NavigateDown (upval)
            -- types: a1: string, a2: table?
            if u8 and not u13 then
                OpenExternalBrowser(u5, a1)
                return
            end

            local v1 = {name = AppPage.GenericWebPage, detail = a1}
            local v2 = {
                title = if not a2 then "" else if a2.title == nil then "" else a2.title,
            }
            local transitionAnimation = if not a2 then
                TransitionAnimation.SlideInFromRight
            else
                if a2.transitionAnimation == nil then
                    TransitionAnimation.SlideInFromRight
                else
                    a2.transitionAnimation
            v2.transitionAnimation = transitionAnimation
            v1.extraProps = v2

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u2(NavigateDown(v1))
        end,
        v1
    )
    local ctx = if not a1 then nil else a1.ctx
    local state = if not a1 then nil else a1.state
    local origin = if not a1 then nil else a1.origin
    local v2 = {u41, ctx, state, origin}
    local u70 = React.useCallback(
        function()
            -- Line: 98
            -- upvalues: ctx (val), authFormInteraction (upval), EventStreamConstants (upval), state (val), origin (val)
            -- upvalues: u41 (val), UrlBuilder (upval)
            if ctx then
                authFormInteraction(ctx, EventStreamConstants.Field.TermsOfService, state, origin)
            end

            u41(UrlBuilder.static.about.terms())
        end,
        v2
    )
    local v3 = {u41, ctx, state, origin}
    local u79 = React.useCallback(
        function()
            -- Line: 105
            -- upvalues: ctx (val), authFormInteraction (upval), EventStreamConstants (upval), state (val), origin (val)
            -- upvalues: u41 (val), UrlBuilder (upval)
            if ctx then
                authFormInteraction(ctx, EventStreamConstants.Field.PrivacyPolicy, state, origin)
            end

            u41(UrlBuilder.static.about.privacy())
        end,
        v3
    )

    return (React.useMemo(
        function() -- Line: 114; upvalues: u70 (val), u79 (val), u41 (val)
            return {openTerms = u70, openPrivacy = u79, openLink = u41}
        end,
        {u70, u79, u41}
    ))
end