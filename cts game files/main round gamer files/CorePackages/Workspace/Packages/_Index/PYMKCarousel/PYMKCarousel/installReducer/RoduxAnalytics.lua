-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.installReducer.RoduxAnalytics
-- Decompile time: 1.86 ms

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local dependencies = require(PYMKCarousel.dependencies)

require(PYMKCarousel.Common.OmniTypes)

local transformOmniRecommendationsToActions = require(script.Parent.transformOmniRecommendationsToActions)
local RECOMMENDATION_SESSION_ID_KEY = require(PYMKCarousel.Common.Constants).RECOMMENDATION_SESSION_ID_KEY
local convertActions = dependencies.convertActions
local RoduxAnalytics = dependencies.RoduxAnalytics
local u25 = RoduxAnalytics.installReducer()

local function u26(a1, a2) -- Line: 12; upvalues: RoduxAnalytics (val), RECOMMENDATION_SESSION_ID_KEY (val)
    local recommendationRequestId = nil

    if a1
        and a1.recommendations
        and #a1.recommendations > 0
        and a1.recommendations[1]
        and a1.recommendations[1].contentMetadata then
        local contentMetadata = a1.recommendations[1].contentMetadata
        recommendationRequestId = if not contentMetadata then
            nil
        else
            contentMetadata.recommendationRequestId
    end

    return RoduxAnalytics.Actions.SessionIdUpdated({sessionKey = RECOMMENDATION_SESSION_ID_KEY, sessionId = recommendationRequestId})
end

local function v1(a1) -- Line: 34; upvalues: transformOmniRecommendationsToActions (val), u26 (val)
    return {
        AddOmniRecommendations = function(a1_2) -- Line: 36; upvalues: transformOmniRecommendationsToActions (upval), a1 (val), u26 (upval)
            return transformOmniRecommendationsToActions(
                a1_2.recommendations or {},
                a1,
                nil,
                u26
            )
        end,
    }
end

return function(a1)
    -- Line: 42
    -- upvalues: convertActions (val), u25 (val), transformOmniRecommendationsToActions (val), u26 (val)
    return convertActions(
        u25,
        {
            AddOmniRecommendations = function(a1_2) -- Line: 36; upvalues: transformOmniRecommendationsToActions (upval), a1 (val), u26 (upval)
                return transformOmniRecommendationsToActions(
                    a1_2.recommendations or {},
                    a1,
                    nil,
                    u26
                )
            end,
        },
        {}
    )
end