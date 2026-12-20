-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.GameTileConstants
-- Decompile time: 1.87 ms

local Parent = script:FindFirstAncestor("GameTile").Parent
local Foundation = require(Parent.Foundation)
local GameTileLayoutType = require(script.Parent.GameTileTypes).GameTileLayoutType
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppContinueSortInstantPlay = SharedFlags.FFlagLuaAppContinueSortInstantPlay
local FFlagLuaAppEnableReportExperience = SharedFlags.FFlagLuaAppEnableReportExperience

return {
    TileOverlay = {BottomRightPosition = UDim2.new(0.96, 0, 0.93, 0)},
    PlayButtonStyleValues = {Enabled = "Enabled", Disabled = "Disabled"},
    PlayerCountStyleValues = {Hover = "Hover", Always = "Always", Footer = "Footer"},
    TileBadgeComponentTypeValues = {Pill = "Pill", RoundedRectangle = "RoundedRectangle"},
    TileBadgePositionValues = {
        ImageTopLeft = "ImageTopLeft",
        ImageBottomLeft = "ImageBottomLeft",
        ImageTopRight = "ImageTopRight",
        ImageBottomRight = "ImageBottomRight",
    },
    TileBadgePositionCalculators = {
        ImageTopLeft = function(a1) -- Line: 37; types: a1: number
            return (UDim2.new(0, a1, 0, a1)), Vector2.new(0, 0)
        end,
        ImageBottomLeft = function(a1) -- Line: 40; types: a1: number
            return (UDim2.new(0, a1, 1, -a1)), Vector2.new(0, 1)
        end,
        ImageTopRight = function(a1) -- Line: 43; types: a1: number
            return (UDim2.new(1, -a1, 0, a1)), Vector2.new(1, 0)
        end,
        ImageBottomRight = function(a1) -- Line: 46; types: a1: number
            return (UDim2.new(1, -a1, 1, -a1)), Vector2.new(1, 1)
        end,
    },
    TileBadgeIconNamesByType = {
        PaidAccess = "icons/menu/gem_small",
        ["icons/menu/lock_closed"] = Foundation.Enums.IconName.LockClosed,
    },
    TileTextLines = {
        [GameTileLayoutType.Narrow] = {titleTextLines = 2, metadataTextLines = 1, largeMetadataTextLines = 2},
        [GameTileLayoutType.Wide] = {titleTextLines = 1, metadataTextLines = 1, largeMetadataTextLines = 1},
        [GameTileLayoutType.Event] = {titleTextLines = 1, metadataTextLines = 1, largeMetadataTextLines = 1},
    },
    TileOverflowMenuItems = {
        NotInterested = "NotInterested",
        WhyThisAd = "WhyThisAd",
        ReportAd = "ReportAd",
        GameDetails = if not FFlagLuaAppContinueSortInstantPlay then nil else "GameDetails",
        ReportExperience = if not FFlagLuaAppEnableReportExperience then nil else "ReportExperience",
    },
}