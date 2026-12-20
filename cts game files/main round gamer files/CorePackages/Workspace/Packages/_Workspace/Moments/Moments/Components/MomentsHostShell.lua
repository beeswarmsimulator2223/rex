-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.MomentsHostShell
-- Decompile time: 8.43 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local MomentsSessionContext = require(Moments.Stores.GetMomentsStore.MomentsSessionContext)
local MomentsHostContext = require(Moments.MomentsHostContext)

require(Moments.Stores.GetMomentsStore.createMomentsStore)

local ExperienceDetailsSheet = require(Moments.ExperienceDetailsSheet).ExperienceDetailsSheet
local getExperienceDetailsSheetStore = require(Moments.ExperienceDetailsSheet.Sheet.getExperienceDetailsSheetStore)
local ToastOverlay = require(Moments.Components.ToastOverlay)

local function getPostStatusCardContainer() -- Line: 32; upvalues: Moments (val)
    return require(Moments.Components.PostFeedback.PostStatusCard.PostStatusCardContainer)
end

local useIsTopMomentsShell = require(Moments.Hooks.useIsTopMomentsShell)
local FFlagMomentsCreateAvatarPosts = SharedFlags.FFlagMomentsCreateAvatarPosts
local FFlagMomentsOverlaysInTopShellOnly = require(Moments.Flags.FFlagMomentsOverlaysInTopShellOnly)
local FFlagMomentsToastOverlayAboveSheets = require(Moments.Flags.FFlagMomentsToastOverlayAboveSheets)
local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local FFlagMomentsAvatarLookTryOn = SharedFlags.FFlagMomentsAvatarLookTryOn
local FFlagProfileRenderAvatarMoments = SharedFlags.FFlagProfileRenderAvatarMoments
local FFlagMomentsPostFeedbackResultCards = SharedFlags.FFlagMomentsPostFeedbackResultCards
local Sheet = if not FFlagMomentsComments then
    nil
else
    require(Moments.Components.Comments.Sheet)
local FFlagMomentsCreatorAnalytics = require(Moments.Flags.FFlagMomentsCreatorAnalytics)
local PostInsights = if not FFlagMomentsCreatorAnalytics then
    nil
else
    require(Moments.Components.PostInsights)
local FFlagMomentsEngagementToasts = require(Moments.Flags.FFlagMomentsEngagementToasts)
local activitySubscription = if not FFlagMomentsEngagementToasts then
    nil
else
    require(Moments.Engagement.activitySubscription)
local GetNextToastCoordinator = if not FFlagMomentsEngagementToasts then
    nil
else
    require(Moments.Engagement.GetNextToastCoordinator)
local EngagementToastPresenter = if not FFlagMomentsEngagementToasts then
    nil
else
    require(Moments.Engagement.EngagementToastPresenter)

local function closeSheets(a1)
    -- Line: 62
    -- upvalues: getExperienceDetailsSheetStore (val), Sheet (val), PostInsights (val)
    getExperienceDetailsSheetStore(false).close()

    if Sheet ~= nil then
        local v1 = Sheet.getCommentsSheetStore(false)

        if v1.getIsOpen(false) then
            v1.close(if a1 ~= "popped" then "navigation_hidden" else "unmounted")
        end
    end

    if PostInsights ~= nil then
        PostInsights.getPostInsightsPageStore(false).close()
    end
end

local function ignoreTopShellChange(a1) -- Line: 75
end

return function(a1)
    -- Line: 105
    -- upvalues: FFlagMomentsOverlaysInTopShellOnly (val), FFlagProfileRenderAvatarMoments (val)
    -- upvalues: FFlagMomentsToastOverlayAboveSheets (val), useIsTopMomentsShell (val), closeSheets (val)
    -- upvalues: ignoreTopShellChange (val), React (val), FFlagMomentsCreateAvatarPosts (val)
    -- upvalues: FFlagMomentsAvatarLookTryOn (val), FFlagMomentsEngagementToasts (val), activitySubscription (val)
    -- upvalues: GetNextToastCoordinator (val), MomentsSessionContext (val), MomentsHostContext (val)
    -- upvalues: ExperienceDetailsSheet (val), FFlagMomentsComments (val), Sheet (val)
    -- upvalues: FFlagMomentsCreatorAnalytics (val), PostInsights (val), FFlagMomentsPostFeedbackResultCards (val)
    -- upvalues: getPostStatusCardContainer (val), ToastOverlay (val), EngagementToastPresenter (val)
    -- types: a1: table
    local v1
    local u12 = true

    if FFlagMomentsOverlaysInTopShellOnly
        or FFlagProfileRenderAvatarMoments
        or FFlagMomentsToastOverlayAboveSheets then
        u12 = useIsTopMomentsShell(if not FFlagMomentsOverlaysInTopShellOnly then ignoreTopShellChange else closeSheets)
    end

    local useMemo = React.useMemo
    local v2 = {
        if not FFlagProfileRenderAvatarMoments then nil else u12,
        a1.openProfile,
        a1.openOwnMoments,
        if not FFlagMomentsCreateAvatarPosts then nil else a1.openAvatarMomentsCreation,
        a1.openMomentsFeedReport,
        a1.openMomentCommentReport,
        a1.openBlockUser,
        if not FFlagMomentsAvatarLookTryOn then nil else a1.openAvatarLookTryOn,
    }
    local v3 = useMemo(
        function()
            -- Line: 114
            -- upvalues: FFlagProfileRenderAvatarMoments (upval), u12 (ref), a1 (val)
            -- upvalues: FFlagMomentsCreateAvatarPosts (upval), FFlagMomentsAvatarLookTryOn (upval)
            return {
                isTopShell = if not FFlagProfileRenderAvatarMoments then nil else u12,
                openProfile = a1.openProfile,
                openOwnMoments = a1.openOwnMoments,
                openAvatarMomentsCreation = if not FFlagMomentsCreateAvatarPosts then nil else a1.openAvatarMomentsCreation,
                openMomentsFeedReport = a1.openMomentsFeedReport,
                openAvatarLookTryOn = if not FFlagMomentsAvatarLookTryOn then nil else a1.openAvatarLookTryOn,
                openMomentCommentReport = a1.openMomentCommentReport,
                openBlockUser = a1.openBlockUser,
            }
        end,
        v2
    )

    if FFlagMomentsEngagementToasts and activitySubscription ~= nil and GetNextToastCoordinator ~= nil then
        local subscribe = activitySubscription.subscribe
        local u65 = GetNextToastCoordinator

        React.useEffect(
            function() -- Line: 146; upvalues: u65 (val), subscribe (val)
                local u2 = u65(false)
                subscribe({
                    onActivityPing = u2.ping,
                    onReconnected = function() -- Line: 150; upvalues: u2 (val)
                        u2.request("live")
                    end,
                })
            end,
            {}
        )
    end

    local v4 = not FFlagMomentsOverlaysInTopShellOnly or u12
    local createElement = React.createElement
    local Provider = MomentsSessionContext.MomentsSessionContext.Provider
    local v5 = {value = a1.sessionStore}
    local v6 = {}
    local createElement_2 = React.createElement
    local Provider_2 = MomentsHostContext.MomentsHostContext.Provider
    local v7 = {}
    local createElement_3 = React.createElement
    local Fragment = React.Fragment
    local children = a1.children
    local v8 = if not FFlagMomentsComments then
        nil
    else
        if Sheet == nil then
            nil
        else
            if not v4 then nil else React.createElement(Sheet.CommentsSheetContainer)
    local v9 = if not FFlagMomentsCreatorAnalytics then
        nil
    else
        if PostInsights == nil then
            nil
        else
            if not v4 then nil else React.createElement(PostInsights.PostInsightsPageContainer)
    local v10 = if not FFlagMomentsPostFeedbackResultCards then
        nil
    else
        if not v4 then nil else React.createElement(getPostStatusCardContainer())

    if not v4 then
        v1 = nil
    else
        v1 = React.createElement(
            ToastOverlay,
            if not FFlagMomentsToastOverlayAboveSheets then nil else {isTopShell = u12}
        )
    end

    local v11 = if not FFlagMomentsEngagementToasts then
        nil
    else
        if EngagementToastPresenter == nil then
            nil
        else
            if not v4 then nil else React.createElement(EngagementToastPresenter)
    v7.Content = createElement_3(Fragment, nil, children, if not v4 then nil else React.createElement(ExperienceDetailsSheet), v8, v9, v10, v1, v11)
    v6.Host = createElement_2(
        Provider_2,
        {value = v3},
        v7
    )

    return (createElement(Provider, v5, v6))
end