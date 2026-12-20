-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Moments.MomentsFeedPage
-- Decompile time: 13.09 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Navigation = require(Parent.Navigation)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local RoactUtils = require(Parent.RoactUtils)
local MomentsCommon = require(Parent.MomentsCommon)
local Moments = require(Parent.Moments)
local GenericAbuseReporting = require(Parent.GenericAbuseReporting)
local CentralOverlay = require(Parent.CentralOverlay)
local OpenGameDetails = require(Parent.GameDetail).OpenGameDetails
local useOpenBlockingModal = require(Parent.MomentsCommon.useOpenBlockingModal)
local SharedFlags = require(Parent.SharedFlags)
local FFlagMomentsOptimisticProfilePending = SharedFlags.FFlagMomentsOptimisticProfilePending
local FFlagEnableMomentsCommentReporting = SharedFlags.FFlagEnableMomentsCommentReporting
local FFlagEnableMomentsCommentBlocking = SharedFlags.FFlagEnableMomentsCommentBlocking
local FFlagAbuseReportSubmissionTargetV4 = SharedFlags.FFlagAbuseReportSubmissionTargetV4
local FFlagMomentsServeEDPVideos = SharedFlags.FFlagMomentsServeEDPVideos
local FFlagAbuseReportAttributes = SharedFlags.FFlagAbuseReportAttributes
local FFlagProfileRenderAvatarMoments = SharedFlags.FFlagProfileRenderAvatarMoments
local FFlagProfileMomentsFeedAboveSplitPane = SharedFlags.FFlagProfileMomentsFeedAboveSplitPane
local SplitPaneStore = if not FFlagProfileMomentsFeedAboveSplitPane then
    nil
else
    require(Parent.SplitPane).SplitPaneStore
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local View = Foundation.View
local useScreenSize = RobloxAppHooks.useScreenSize
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local AbuseVector = GenericAbuseReporting.Enums.AbuseVector
local OpenDynamicAbuseReport = GenericAbuseReporting.Thunks.OpenDynamicAbuseReport
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local fireAnalyticsEvent = MomentsCommon.Analytics.fireAnalyticsEvent
local EventNames = MomentsCommon.Analytics.EventNames
local useNavigation = Navigation.useNavigation
local reportEdpVideo = Moments.reportEdpVideo
local MomentsImmersivePresentation = Moments.MomentsImmersivePresentation
local ImmersiveFeedKind = Moments.Constants.ImmersiveFeedKind
local reportMoment = Moments.reportMoment

return function()
    -- Line: 67
    -- upvalues: useNavigation (val), FFlagMomentsOptimisticProfilePending (val), React (val), fireAnalyticsEvent (val)
    -- upvalues: EventNames (val), useDispatch (val), FFlagMomentsServeEDPVideos (val), CloseCentralOverlay (val)
    -- upvalues: OpenGameDetails (val), OpenDynamicAbuseReport (val), AbuseVector (val)
    -- upvalues: FFlagAbuseReportAttributes (val), reportEdpVideo (val), reportMoment (val)
    -- upvalues: FFlagAbuseReportSubmissionTargetV4 (val), FFlagEnableMomentsCommentReporting (val)
    -- upvalues: FFlagEnableMomentsCommentBlocking (val), useOpenBlockingModal (val), useScreenSize (val)
    -- upvalues: FFlagProfileMomentsFeedAboveSplitPane (val), useSignalState (val), SplitPaneStore (val), View (val)
    -- upvalues: FFlagProfileRenderAvatarMoments (val), MomentsImmersivePresentation (val), ImmersiveFeedKind (val)
    local v1
    local u1 = useNavigation()
    local extraProps = u1.getParam("extraProps")
    local targetUserId = if not extraProps then
        0
    else
        if not extraProps.targetUserId then 0 else extraProps.targetUserId
    local initialIndex = if not extraProps then
        1
    else
        if not extraProps.initialIndex then 1 else extraProps.initialIndex
    local initialMomentId = if not FFlagMomentsOptimisticProfilePending then
        nil
    else
        if extraProps == nil then nil else extraProps.initialMomentId
    local useCallback = React.useCallback
    local v2 = {u1.goBack, targetUserId}
    local v3 = useCallback(
        function() -- Line: 77; upvalues: fireAnalyticsEvent (upval), EventNames (upval), targetUserId (val), u1 (val)
            fireAnalyticsEvent(
                EventNames.ProfileClosePressed,
                {userId = tostring(targetUserId)}
            )

            u1.goBack()
        end,
        v2
    )
    local u37 = useDispatch()
    local v4 = {u37, if not FFlagMomentsServeEDPVideos then false else u1}
    v2 = React.useCallback(
        function(a1)
            -- Line: 87
            -- upvalues: FFlagMomentsServeEDPVideos (upval), u37 (val), CloseCentralOverlay (upval)
            -- upvalues: OpenGameDetails (upval), u1 (val), OpenDynamicAbuseReport (upval), AbuseVector (upval)
            -- upvalues: FFlagAbuseReportAttributes (upval), reportEdpVideo (upval), reportMoment (upval)
            -- upvalues: FFlagAbuseReportSubmissionTargetV4 (upval)
            -- types: a1: table
            local v1, v2

            if FFlagMomentsServeEDPVideos and a1.isEdpVideo then
                local u3 = false
                v1 = u37
                v2 = {
                    abuseVector = AbuseVector.MomentsFeed,
                    targetId = if not FFlagAbuseReportAttributes then a1.feedItemId else nil,
                    attributes = if not FFlagAbuseReportAttributes then
                        nil
                    else
                        {isEdpVideo = true, targetId = a1.feedItemId},
                    analyticsTargetId = if not FFlagAbuseReportAttributes then nil else a1.feedItemId,
                    onSubmit = function() -- Line: 123; upvalues: u3 (ref), a1 (val)
                        if u3 then
                            return
                        end

                        a1.onSubmit()
                    end,
                    onClose = function() -- Line: 130; upvalues: a1 (val), u37 (upval), CloseCentralOverlay (upval)
                        a1.onClose()
                        u37(CloseCentralOverlay())
                    end,
                    clientActionHandlers = {
                        ["moments-edp-video"] = reportEdpVideo,
                        ["moments-edp-video-ip"] = function(a1_2)
                            -- Line: 99
                            -- upvalues: u3 (ref), a1 (val), u37 (upval), CloseCentralOverlay (upval)
                            -- upvalues: OpenGameDetails (upval), u1 (upval)
                            u3 = true
                            a1.onClose()
                            u37(CloseCentralOverlay())

                            if a1.onEdpVideoIpReport then
                                a1.onEdpVideoIpReport(function()
                                    -- Line: 104
                                    -- upvalues: u37 (upval), OpenGameDetails (upval), a1 (upval), u1 (upval)
                                    u37(
                                        OpenGameDetails(
                                            a1.universeId,
                                            u1,
                                            {mountAsFullView = true, showBackButton = true}
                                        )
                                    )
                                end)
                            end

                            return {}
                        end,
                    },
                }

                v1(OpenDynamicAbuseReport(v2))

                return
            end

            local u47 = false

            local function submitMomentsIp(a1_2)
                -- Line: 146
                -- upvalues: u47 (ref), a1 (val), u37 (upval), CloseCentralOverlay (upval), reportMoment (upval)
                u47 = true

                local function showConfirmation(a1_2)
                    -- Line: 152
                    -- upvalues: a1 (upval), u37 (upval), CloseCentralOverlay (upval)
                    -- types: a1_2: string?
                    a1.onClose()
                    u37(CloseCentralOverlay())

                    if a1.onIpReportCode then
                        a1.onIpReportCode(a1_2)
                    end
                end

                return (reportMoment(a1.feedItemId, "IntellectualProperty")):andThen(
                    function(a1_2) -- Line: 159; upvalues: a1 (upval), u37 (upval), CloseCentralOverlay (upval)
                        local reportCode = a1_2.reportCode
                        a1.onClose()
                        u37(CloseCentralOverlay())

                        if a1.onIpReportCode then
                            a1.onIpReportCode(reportCode)
                        end

                        return a1_2
                    end,
                    function() -- Line: 162; upvalues: a1 (upval), u37 (upval), CloseCentralOverlay (upval)
                        a1.onClose()
                        u37(CloseCentralOverlay())

                        if a1.onIpReportCode then
                            a1.onIpReportCode(nil)
                        end
                    end
                )
            end

            v1 = u37
            v2 = {
                abuseVector = AbuseVector.MomentsFeed,
                targetId = a1.feedItemId,
                onSubmit = function() -- Line: 169; upvalues: u47 (ref), a1 (val)
                    if u47 then
                        return
                    end

                    a1.onSubmit()
                end,
                onClose = function() -- Line: 175; upvalues: a1 (val), u37 (upval), CloseCentralOverlay (upval)
                    a1.onClose()
                    u37(CloseCentralOverlay())
                end,
                onCustomSubmit = if FFlagAbuseReportSubmissionTargetV4 then
                    nil
                else
                    function(a1) -- Line: 180; upvalues: submitMomentsIp (val)
                        if a1.endpoint ~= "moments-ip" then
                            return nil
                        end

                        return submitMomentsIp(a1)
                    end,
                clientActionHandlers = if not FFlagAbuseReportSubmissionTargetV4 then nil else {["moments-ip"] = submitMomentsIp},
            }

            v1(OpenDynamicAbuseReport(v2))
        end,
        v4
    )
    local v5 = nil

    if FFlagEnableMomentsCommentReporting then
        v1 = {u37}
        v5 = React.useCallback(
            function(a1)
                -- Line: 197
                -- upvalues: u37 (val), OpenDynamicAbuseReport (upval), AbuseVector (upval), CloseCentralOverlay (upval)
                -- types: a1: table
                local v1 = {
                    targetId = a1.commentId,
                    channelId = a1.channelId,
                    reportedUserId = a1.reportedUserId,
                }
                u37(
                    OpenDynamicAbuseReport({
                        abuseVector = AbuseVector.MomentComment,
                        attributes = v1,
                        analyticsTargetId = a1.commentId,
                        onClose = function() -- Line: 213; upvalues: u37 (upval), CloseCentralOverlay (upval)
                            u37(CloseCentralOverlay())
                        end,
                    })
                )
            end,
            v1
        )
    end

    v4 = nil

    if FFlagEnableMomentsCommentBlocking then
        v4 = useOpenBlockingModal(u1)
    end

    local v6 = useScreenSize()
    v1 = if not FFlagProfileMomentsFeedAboveSplitPane then
        false
    else
        useSignalState(SplitPaneStore.getStore().getIsSplitPaneActive)
    local createElement = React.createElement
    local v7 = {}
    local v8 = if not v1 then
        UDim2.fromOffset(v6.X, v6.Y)
    else
        UDim2.fromScale(1, 1)
    v7.Size = v8
    v7.backgroundStyle = if not FFlagProfileRenderAvatarMoments then nil else {Transparency = 1}
    v7.tag = {["bg-surface-0"] = not FFlagProfileRenderAvatarMoments}

    return createElement(
        View,
        v7,
        {
            Presentation = React.createElement(
                MomentsImmersivePresentation,
                {
                    sessionSource = "profile",
                    feedKind = ImmersiveFeedKind.User,
                    targetUserId = targetUserId,
                    initialIndex = initialIndex,
                    initialMomentId = initialMomentId,
                    onBack = v3,
                    openMomentsFeedReport = v2,
                    openMomentCommentReport = v5,
                    openBlockUser = v4,
                }
            ),
        }
    )
end