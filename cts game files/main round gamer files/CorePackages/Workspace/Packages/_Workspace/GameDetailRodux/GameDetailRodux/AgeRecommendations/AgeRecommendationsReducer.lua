-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux.AgeRecommendations.AgeRecommendationsReducer
-- Decompile time: 1.85 ms

local GameDetailRodux = script:FindFirstAncestor("GameDetailRodux")
local Parent = GameDetailRodux.Parent
local Cryo = require(Parent.Cryo)
local SetAgeRecommendation = require(GameDetailRodux.AgeRecommendations.SetAgeRecommendation)

return function(a1, a2) -- Line: 7; upvalues: SetAgeRecommendation (val), Cryo (val)
    local v1 = a1 or {}

    if a2.type == SetAgeRecommendation.name then
        v1 = Cryo.Dictionary.join(
            v1,
            {[a2.universeId] = a2.ageRecommendationDetails}
        )
    end

    return v1
end