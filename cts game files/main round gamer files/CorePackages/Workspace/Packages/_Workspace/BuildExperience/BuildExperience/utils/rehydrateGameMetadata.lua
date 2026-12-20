-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.rehydrateGameMetadata
-- Decompile time: 1.02 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Game = require(Parent.DataHydration).Game
local refreshPublishEligibility = require(script.Parent.refreshPublishEligibility)
local refreshAdCampaignEligibility = require(script.Parent.refreshAdCampaignEligibility)
local FFlagEnableBuildAdPromotion = require(BuildExperience.Flags.FFlagEnableBuildAdPromotion)

return function(a1)
    -- Line: 9
    -- upvalues: Game (val), refreshPublishEligibility (val), FFlagEnableBuildAdPromotion (val)
    -- upvalues: refreshAdCampaignEligibility (val)
    -- types: a1: number
    local v1 = tostring(a1)
    Game.getGameInfoStore().fetchGameInfo(v1)
    Game.getGameMediaStore().fetchGameMedia(v1)
    refreshPublishEligibility(a1)

    if FFlagEnableBuildAdPromotion then
        refreshAdCampaignEligibility(a1)
    end
end