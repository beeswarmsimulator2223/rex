-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.getAvailableGameTileOverflowMenuItems
-- Decompile time: 1.35 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local GameTileConstants = require(GameTile.GameTileConstants)
local SharedFlags = require(Parent.SharedFlags)
local TileOverflowMenuItems = GameTileConstants.TileOverflowMenuItems
local FFlagLuaAppContinueSortInstantPlay = SharedFlags.FFlagLuaAppContinueSortInstantPlay
local FFlagLuaAppEnableReportExperience = SharedFlags.FFlagLuaAppEnableReportExperience

return function(a1)
    -- Line: 10
    -- upvalues: TileOverflowMenuItems (val), FFlagLuaAppContinueSortInstantPlay (val)
    -- upvalues: FFlagLuaAppEnableReportExperience (val)
    -- types: a1: table
    local v1 = {}

    if a1.isSponsored then
        if a1.enableSponsoredFeedback then
            v1[TileOverflowMenuItems.WhyThisAd] = true
        end

        if a1.enableReportAd then
            v1[TileOverflowMenuItems.ReportAd] = true
        end
    end

    if a1.enableExplicitFeedback then
        v1[TileOverflowMenuItems.NotInterested] = true
    end

    if FFlagLuaAppContinueSortInstantPlay and a1.enableGameDetails then
        v1[TileOverflowMenuItems.GameDetails] = true
    end

    if FFlagLuaAppEnableReportExperience and a1.enableReportExperience and not a1.isSponsored then
        v1[TileOverflowMenuItems.ReportExperience] = true
    end

    return v1
end