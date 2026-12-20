-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.Video.getVideoEventParamsValidator
-- Decompile time: 0.96 ms

local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local DiscoveryTypes = require(Parent.DiscoveryTypes)
local GameCollectionItemType = DiscoveryTypes.GameCollectionItemTypes.GameCollectionItemType
local OmniRecommendationsContentType = DiscoveryTypes.OmniRecommendationsContentType
local VideoEventInterfaceKey = require(script.Parent.VideoEventInterfaceKey)
local FFlagLuaAppEnableNxMRoduxApportioning = require(Parent.SharedFlags).FFlagLuaAppEnableNxMRoduxApportioning

return function(a1)
    -- Line: 12
    -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (val), GameCollectionItemType (val), VideoEventInterfaceKey (val)
    -- upvalues: OmniRecommendationsContentType (val)
    -- types: a1: table
    if not FFlagLuaAppEnableNxMRoduxApportioning
        or not (a1.tileType == GameCollectionItemType.OneByTwoTile) then
        return VideoEventInterfaceKey.DefaultGameTile
    end

    if a1.contentType == OmniRecommendationsContentType.AdLink then
        return VideoEventInterfaceKey.OneByTwoTileAdLink
    end

    return VideoEventInterfaceKey.OneByTwoTileGame
end