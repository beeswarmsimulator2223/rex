-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.installReducer.Selectors.getPYMKSortedRecommendationIds
-- Decompile time: 1.37 ms

local Parent_3 = script.Parent.Parent.Parent
local dependencies = require(Parent_3.dependencies)
local RoduxFriends = dependencies.RoduxFriends
local llama = dependencies.llama
local RecommendationContextType = RoduxFriends.Enums.RecommendationContextType
local filterOutPYMKRecommendations = require(script.Parent.filterOutPYMKRecommendations)

return function(a1)
    -- Line: 23
    -- upvalues: filterOutPYMKRecommendations (val), RoduxFriends (val), llama (val)
    -- types: a1: string
    return function(a1_2)
        -- Line: 24
        -- upvalues: filterOutPYMKRecommendations (upval), RoduxFriends (upval), a1 (val), llama (upval)
        return llama.List.map(
            filterOutPYMKRecommendations(RoduxFriends.Selectors.getSortedByRankRecommendations(a1_2, a1))(a1_2),
            function(a1, a2) -- Line: 28
                return {
                    id = a1.id,
                    absolutePosition = a2,
                    recommendationRank = a1.rank,
                    recommendationContextType = a1.contextType,
                }
            end
        )
    end
end