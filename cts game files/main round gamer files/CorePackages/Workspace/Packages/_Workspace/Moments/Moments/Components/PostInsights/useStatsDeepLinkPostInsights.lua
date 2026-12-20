-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.PostInsights.useStatsDeepLinkPostInsights
-- Decompile time: 2.63 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Parent.MomentsTypes)

local React = require(Parent.React)
local Signals = require(Parent.Signals)
local GetDeepLinkStore = require(Moments.Stores.GetDeepLinkStore)
local VerticalPager = require(Moments.Components.VerticalPager)

require(Moments.Components.Feed.Items.Moment.createMomentStore)

local getPostInsightsPageStore = require(Moments.Components.PostInsights.getPostInsightsPageStore)

return function(a1, a2, a3)
    -- Line: 23
    -- upvalues: VerticalPager (val), React (val), GetDeepLinkStore (val), Signals (val), getPostInsightsPageStore (val)
    -- types: a3: boolean
    local getIsActive = VerticalPager.usePagerItem().getIsActive
    local recommendationMetadata = a1.recommendationMetadata
    local feedItemId = if recommendationMetadata == nil then nil else recommendationMetadata.feedItemId
    local v1 = {a3, a2 or false, feedItemId or false, getIsActive, a1}

    React.useEffect(
        function()
            -- Line: 29
            -- upvalues: a3 (val), a2 (val), feedItemId (val), GetDeepLinkStore (upval), Signals (upval)
            -- upvalues: getIsActive (val), getPostInsightsPageStore (upval), a1 (val)
            if a3 and a2 ~= nil and feedItemId ~= nil and feedItemId ~= "" then
                local u4 = a2
                local u5 = feedItemId
                local u7 = GetDeepLinkStore()

                return Signals.createEffect(function(a1_2)
                    -- Line: 36
                    -- upvalues: u7 (val), u5 (val), getIsActive (upval), getPostInsightsPageStore (upval), a1 (upval)
                    -- upvalues: u4 (val)
                    if (u7.getPendingStatsFeedItemId(a1_2)) == u5 and getIsActive(a1_2) then
                        if u7.takeStatsTarget(u5) then
                            (getPostInsightsPageStore(false)).open({moment = a1, momentStore = u4})
                        end
                    end
                end)
            end

            return nil
        end,
        v1
    )
end