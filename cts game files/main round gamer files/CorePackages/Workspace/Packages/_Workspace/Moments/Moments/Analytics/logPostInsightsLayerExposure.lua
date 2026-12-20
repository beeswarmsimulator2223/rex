-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Analytics.logPostInsightsLayerExposure
-- Decompile time: 1.24 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Players = game:GetService("Players")
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

local FStringMomentsPostInsightsIxpLayer = require(Moments.Flags.FStringMomentsPostInsightsIxpLayer)
local RecommendationSource = MomentsCommon.Analytics.RecommendationSource

return function(a1, a2)
    -- Line: 20
    -- upvalues: RecommendationSource (val), Players (val), MomentsCommon (val)
    -- upvalues: FStringMomentsPostInsightsIxpLayer (val)
    -- types: a2: string?
    if a2 ~= RecommendationSource.Profile then
        return
    end

    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer ~= nil and a1.creatorId == LocalPlayer.UserId then
        MomentsCommon.Utils.logMomentsLayerExposure(FStringMomentsPostInsightsIxpLayer)
    end
end