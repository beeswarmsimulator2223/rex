-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.TopContent.VideoInfo.VideoInfo
-- Decompile time: 4.20 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

local SignalsReact = require(Parent.SignalsReact)
local MomentContext = require(script.Parent.Parent.Parent.MomentContext)
local FFlagMomentsServeEDPVideos = require(Parent.SharedFlags).FFlagMomentsServeEDPVideos
local FFlagMomentsRenderAvatarPostsInFeed = require(Parent.SharedFlags).FFlagMomentsRenderAvatarPostsInFeed
local FFlagMomentsReactionCountOpensPostInsights = require(Moments.Flags.FFlagMomentsReactionCountOpensPostInsights)
local FFlagMomentsReactionCountAnalytics = require(Moments.Flags.FFlagMomentsReactionCountAnalytics)
local CreatorAttribution = require(script.Parent.CreatorAttribution)
local DebugInfo = require(script.Parent.DebugInfo)
local Description = require(script.Parent.Description)
local Reactions = require(script.Parent.Reactions)
local StatusChip = require(script.Parent.StatusChip)
local useMomentsSession = (require(Moments.Stores.GetMomentsStore.MomentsSessionContext)).useMomentsSession
local View = Foundation.View
local GetMomentsCapabilities = MomentsCommon.Stores.GetMomentsCapabilities
local useSignalState = SignalsReact.useSignalState

return React.memo(function(a1)
    -- Line: 47
    -- upvalues: MomentContext (val), useSignalState (val), FFlagMomentsRenderAvatarPostsInFeed (val)
    -- upvalues: FFlagMomentsServeEDPVideos (val), GetMomentsCapabilities (val), useMomentsSession (val), React (val)
    -- upvalues: DebugInfo (val), CreatorAttribution (val), Description (val), Reactions (val)
    -- upvalues: FFlagMomentsReactionCountOpensPostInsights (val), FFlagMomentsReactionCountAnalytics (val)
    -- upvalues: StatusChip (val), View (val)
    -- types: a1: table
    local v1
    local kind = useSignalState(MomentContext.useMoment().store.getData).kind
    local v2 = true

    if kind ~= "experience" then
        v2 = FFlagMomentsRenderAvatarPostsInFeed and kind == "avatar"
    end

    if not FFlagMomentsServeEDPVideos then
        v1 = nil
    else
        v1 = false

        if a1.moment ~= nil then
            v1 = a1.moment.entityType == "edpVideo"
        end
    end

    local v3 = useSignalState(GetMomentsCapabilities(false).getIsEngagementMetricsEnabled)
    local v4 = {}

    if not (useSignalState(useMomentsSession().getHideDetails)) then
        v4.DebugInfo = React.createElement(
            DebugInfo,
            {LayoutOrder = 0}
        )
        v4.CreatorAttribution = if not v2 then
            nil
        else
            if not FFlagMomentsServeEDPVideos then
                React.createElement(
                    CreatorAttribution,
                    {LayoutOrder = 1}
                )
            else
                if v1 then nil else React.createElement(
                    CreatorAttribution,
                    {LayoutOrder = 1}
                )
        v4.Description = React.createElement(
            Description,
            {LayoutOrder = 2}
        )
        v4.Reactions = if not v2 or not v3 then
            nil
        else
            React.createElement(
                Reactions,
                {
                    LayoutOrder = 3,
                    moment = if FFlagMomentsReactionCountOpensPostInsights then
                        a1.moment
                    else
                        if not FFlagMomentsReactionCountAnalytics then nil else a1.moment,
                }
            )
        v4.StatusChip = React.createElement(
            StatusChip,
            {LayoutOrder = 4}
        )
    end

    return React.createElement(
        View,
        {
            tag = "col align-x-left align-y-bottom grow gap-small auto-y",
            LayoutOrder = a1.LayoutOrder,
        },
        v4
    )
end)