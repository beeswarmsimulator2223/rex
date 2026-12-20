-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SearchResults.SearchResults.isInContextRecommendationsEnabled
-- Decompile time: 1.73 ms

local Parent = script:FindFirstAncestor("SearchResults").Parent
require(Parent.UniversalAppPolicy)

local FFlagSduiConditionalPropsAppPolicyCondition = (require(Parent.SharedFlags)).FFlagSduiConditionalPropsAppPolicyCondition
local v1 = {
    SearchOmnisearchExperiences = "SearchOmnisearchExperiences",
    SearchPowerSearch = "SearchPowerSearch",
    SearchMarketplace = "SearchMarketplace",
    SearchOmnisearchGameItems = "SearchOmnisearchGameItems",
    HomeRecommendedForYou = "HomeRecommendedForYou",
}
local u14 = {}

u14[v1.SearchOmnisearchExperiences] = function(a1) -- Line: 38
    return a1.getShowInContextPersonalizedRecommendationsSearchOmnisearchExperiences()
end

u14[v1.SearchPowerSearch] = function(a1) -- Line: 41
    return a1.getShowInContextPersonalizedRecommendationsSearchPowerSearch()
end

u14[v1.SearchMarketplace] = function(a1) -- Line: 44
    return a1.getShowInContextPersonalizedRecommendationsSearchMarketplace()
end

u14[v1.SearchOmnisearchGameItems] = function(a1) -- Line: 47
    return a1.getShowInContextPersonalizedRecommendationsSearchOmnisearchGameItems()
end

u14[v1.HomeRecommendedForYou] = function(a1) -- Line: 50
    return a1.getShowInContextPersonalizedRecommendationsHomeRecommendedForYou()
end

return {
    Surface = v1,
    isInContextRecommendationsEnabled = function(a1, a2)
        -- Line: 55
        -- upvalues: u14 (val), FFlagSduiConditionalPropsAppPolicyCondition (val)
        -- types: a2: string
        local v1 = u14[a2]

        if v1 == nil then
            return false
        end

        return FFlagSduiConditionalPropsAppPolicyCondition
            and a1.getShowInContextPersonalizedRecommendationsSettings() and v1(a1)
            or false
    end,
}