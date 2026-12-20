-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.FeedMuteToggle.FeedMuteToggleContainer
-- Decompile time: 1.62 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local FeedMuteToggleView = require(script.Parent.FeedMuteToggleView)

require(script.Parent.getFeedMuteVariant)

local MomentContext = require(Moments.Components.Feed.Items.Moment.MomentContext)
local useFeedMuteButtonImpression = require(script.Parent.useFeedMuteButtonImpression)
local useFeedMuteToggleViewModel = require(script.Parent.useFeedMuteToggleViewModel)

return function(a1)
    -- Line: 17
    -- upvalues: MomentContext (val), useFeedMuteToggleViewModel (val), useFeedMuteButtonImpression (val), React (val)
    -- upvalues: FeedMuteToggleView (val)
    -- types: a1: table
    local v1 = MomentContext.useMoment()
    local v2 = useFeedMuteToggleViewModel(a1.placement, v1.momentId)

    useFeedMuteButtonImpression(a1.placement, v1.momentId, if a1.placement ~= "UnderMore" then nil else "feedMuteToggle")

    return React.createElement(
        FeedMuteToggleView,
        {
            isMuted = v2.isMuted,
            onActivated = v2.onActivated,
            placement = a1.placement,
            LayoutOrder = a1.LayoutOrder,
        }
    )
end