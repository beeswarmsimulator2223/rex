-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.AvatarMoment
-- Decompile time: 1.43 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local AvatarMomentContainer = require(script.AvatarMomentContainer)
local DeferredAvatarMomentContainer = require(script.DeferredAvatarMomentContainer)

require(Moments.Components.Feed.FeedTypes)

local makeRecommendationAttribution = require(Moments.Analytics.makeRecommendationAttribution)
local FFlagMomentsDeferAvatarPostsHydration = (require(Parent.SharedFlags)).FFlagMomentsDeferAvatarPostsHydration

return {
    {
        kind = "avatarMoment",
        getKey = function(a1) -- Line: 20
            local feedItemId = a1.moment.recommendationMetadata.feedItemId

            if feedItemId ~= nil and feedItemId ~= "" then
                return feedItemId
            end

            return a1.moment.momentId
        end,
        getAttribution = function(a1) -- Line: 27; upvalues: makeRecommendationAttribution (val)
            local moment = a1.moment
            return makeRecommendationAttribution(moment.recommendationMetadata, moment, "Avatar")
        end,
        render = function(a1, a2)
            -- Line: 32
            -- upvalues: FFlagMomentsDeferAvatarPostsHydration (val), React (val), DeferredAvatarMomentContainer (val)
            -- upvalues: AvatarMomentContainer (val)
            -- types: a2: number
            if FFlagMomentsDeferAvatarPostsHydration and a1.deferred ~= nil then
                return React.createElement(
                    DeferredAvatarMomentContainer,
                    {index = a2, item = a1}
                )
            end

            return React.createElement(
                AvatarMomentContainer,
                {index = a2, item = a1}
            )
        end,
    },
}