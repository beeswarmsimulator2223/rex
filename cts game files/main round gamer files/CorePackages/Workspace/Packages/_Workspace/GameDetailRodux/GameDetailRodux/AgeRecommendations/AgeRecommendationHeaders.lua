-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameDetailRodux.GameDetailRodux.AgeRecommendations.AgeRecommendationHeaders
-- Decompile time: 1.52 ms

local GameDetailRodux = script:FindFirstAncestor("GameDetailRodux")
local Parent = GameDetailRodux.Parent
local Cryo = require(Parent.Cryo)
local SetAgeRecommendationHeaders = require(GameDetailRodux.AgeRecommendations.SetAgeRecommendationHeaders)

return function(a1, a2) -- Line: 7; upvalues: SetAgeRecommendationHeaders (val), Cryo (val)
    local v1 = a1 or {}

    if a2.type == SetAgeRecommendationHeaders.name then
        v1 = Cryo.Dictionary.join(
            v1,
            {
                headerDisplayName = a2.headerDisplayName,
                headerDisplayNameShort = a2.headerDisplayNameShort,
            }
        )
    end

    return v1
end