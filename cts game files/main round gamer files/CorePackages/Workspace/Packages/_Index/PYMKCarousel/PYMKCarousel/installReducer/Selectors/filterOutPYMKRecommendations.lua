-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.installReducer.Selectors.filterOutPYMKRecommendations
-- Decompile time: 1.00 ms

local Parent = script.Parent.Parent.Parent
local dependencies = require(Parent.dependencies)
local getDeepValue = dependencies.SocialLibraries.Dictionary.getDeepValue
local llama = dependencies.llama
local Constants = require(Parent.Common.Constants)

require(Parent.Common.ModelTypes)

local RecommendationSourceEnum = dependencies.SocialCommon.Enums.RecommendationSourceEnum

return function(a1)
    -- Line: 18
    -- upvalues: getDeepValue (val), Constants (val), RecommendationSourceEnum (val), llama (val)
    -- types: a1: table
    return function(a1_2)
        -- Line: 19
        -- upvalues: getDeepValue (upval), Constants (upval), RecommendationSourceEnum (upval), llama (upval), a1 (val)
        local u11 = getDeepValue(a1_2, string.format("%s.Friends.recommendations.bySource.%s", Constants.RODUX_KEY, RecommendationSourceEnum.HomepagePYMKCarousel))

        if not u11 then
            u11 = {}
        end

        return llama.List.filter(
            a1,
            function(a1) -- Line: 29; upvalues: u11 (val)
                return u11[a1.id]
            end
        )
    end
end