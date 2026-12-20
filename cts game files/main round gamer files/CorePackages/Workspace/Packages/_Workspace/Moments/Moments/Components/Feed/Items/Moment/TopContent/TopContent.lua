-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.TopContent.TopContent
-- Decompile time: 2.87 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(Parent.MomentsTypes)

local FFlagMomentsServeEDPVideos = require(Parent.SharedFlags).FFlagMomentsServeEDPVideos
local FFlagMomentsPostFeedbackFeedStatus = require(Parent.SharedFlags).FFlagMomentsPostFeedbackFeedStatus
local FFlagMomentsReactionCountOpensPostInsights = require(Moments.Flags.FFlagMomentsReactionCountOpensPostInsights)
local FFlagMomentsReactionCountAnalytics = require(Moments.Flags.FFlagMomentsReactionCountAnalytics)
local View = Foundation.View
local ActionRail = require(script.Parent.ActionRail)
local MomentContext = require(script.Parent.Parent.MomentContext)
local VideoInfo = require(script.Parent.VideoInfo)

return React.memo(function(a1)
    -- Line: 38
    -- upvalues: FFlagMomentsPostFeedbackFeedStatus (val), MomentContext (val), React (val), View (val), VideoInfo (val)
    -- upvalues: FFlagMomentsServeEDPVideos (val), FFlagMomentsReactionCountOpensPostInsights (val)
    -- upvalues: FFlagMomentsReactionCountAnalytics (val), ActionRail (val)
    -- types: a1: table
    local v1 = if not FFlagMomentsPostFeedbackFeedStatus then
        nil
    else
        MomentContext.useMoment().store.getData(false)
    local v2 = false

    if v1 ~= nil then
        v2 = false

        if v1.kind == "experience" then
            v2 = v1.isPending == true
        end
    end

    local createElement = React.createElement
    local v3 = {
        tag = "row align-x-left align-y-bottom gap-large size-full-0 auto-y",
        LayoutOrder = a1.LayoutOrder,
    }
    local v4 = {
        VideoInfo = React.createElement(
            VideoInfo,
            {
                LayoutOrder = 1,
                moment = if FFlagMomentsServeEDPVideos then
                    a1.moment
                else
                    if FFlagMomentsReactionCountOpensPostInsights then
                        a1.moment
                    else
                        if not FFlagMomentsReactionCountAnalytics then nil else a1.moment,
            }
        ),
    }
    v4.ActionRail = if not v2 then
        React.createElement(
            ActionRail,
            {LayoutOrder = 2, moment = a1.moment, onOpenComments = a1.onOpenComments}
        )
    else
        nil

    return createElement(View, v3, v4)
end)