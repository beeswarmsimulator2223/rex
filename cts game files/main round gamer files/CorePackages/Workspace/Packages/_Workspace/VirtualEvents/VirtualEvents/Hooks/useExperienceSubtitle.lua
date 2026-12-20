-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Hooks.useExperienceSubtitle
-- Decompile time: 1.66 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local RoactUtils = require(VirtualEvents.Parent.RoactUtils)
local LuaSocialLibrariesDeps = require(VirtualEvents.Parent.LuaSocialLibrariesDeps)
local useLocalization = require(VirtualEvents.Parent.Localization).Hooks.useLocalization
local getDeepValue = (LuaSocialLibrariesDeps.SocialLibraries.config({})).Dictionary.getDeepValue
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector

return function(a1)
    -- Line: 9
    -- upvalues: useSelector (val), getDeepValue (val), useLocalization (val)
    -- types: a1: string
    local v1 = useSelector(function(a1_2) -- Line: 10; upvalues: getDeepValue (upval), a1 (val)
        local v1 = getDeepValue(a1_2, "GameVotes." .. a1 .. ".upVotes")
        local v2 = getDeepValue(a1_2, "GameVotes." .. a1 .. ".downVotes")

        if v1 and v2 then
            return (math.round(100 * v1 / (v1 + v2)))
        end

        return nil
    end)

    if not (v1 ~= v1) and v1 then
        return useLocalization({ratingPercentage = {"Feature.VirtualEvents.Label.Rating", rating = tostring(v1)}}).ratingPercentage
    end

    local v2 = useSelector(function(a1_2) -- Line: 24; upvalues: a1 (val)
        return a1_2.AgeRecommendations and a1_2.AgeRecommendations[a1]
    end)
    local summary = v2 and v2.summary and v2.summary.ageRecommendation

    return summary and summary.displayNameWithHeaderShort
end