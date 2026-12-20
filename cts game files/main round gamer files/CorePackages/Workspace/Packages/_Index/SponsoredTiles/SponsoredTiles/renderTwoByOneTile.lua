-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SponsoredTiles.SponsoredTiles.renderTwoByOneTile
-- Decompile time: 3.44 ms

local SponsoredTiles = script:FindFirstAncestor("SponsoredTiles")
local Parent = SponsoredTiles.Parent
local GameCollectionItemTypes = (require(Parent.DiscoveryTypes)).GameCollectionItemTypes
local React = require(Parent.React)
local GameTile = require(Parent.GameTile)
local TwoByOneTile = require(SponsoredTiles.TwoByOneTile)
local getTileBadgeByPositionConfigFromEntry = GameTile.getTileBadgeByPositionConfigFromEntry
local resolveWideAssetId = GameTile.resolveWideAssetId

require(Parent.VideoUtils)

local FFlagLuaAppEnableReportExperience = require(Parent.SharedFlags).FFlagLuaAppEnableReportExperience
local FFlagLuaAppSponsoredTileFootnoteText = require(Parent.SharedFlags).FFlagLuaAppSponsoredTileFootnoteText
local FFlagLuaAppEnableFlexibleFeatureTileVariants = (require(Parent.SharedFlags)).FFlagLuaAppEnableFlexibleFeatureTileVariants
local u39 = React.memo(function(a1)
    -- Line: 45
    -- upvalues: React (val), getTileBadgeByPositionConfigFromEntry (val), TwoByOneTile (val)
    -- upvalues: FFlagLuaAppEnableFlexibleFeatureTileVariants (val), FFlagLuaAppSponsoredTileFootnoteText (val)
    -- upvalues: FFlagLuaAppEnableReportExperience (val), resolveWideAssetId (val)
    -- types: a1: table
    local v1 = -((a1.maxItemIndex or 0) + 1)
    return React.createElement(
        TwoByOneTile,
        {
            size = a1.item.sizeOverride,
            layoutOrder = a1.index,
            zIndex = if not a1.zIndex then v1 else a1.zIndex + v1,
            universeId = a1.item.universeId,
            placeId = a1.item.placeId,
            contentType = if not FFlagLuaAppEnableFlexibleFeatureTileVariants then nil else a1.item.contentType,
            clickoutUrl = if not FFlagLuaAppEnableFlexibleFeatureTileVariants then nil else a1.item.clickoutUrl,
            topicId = a1.topicId,
            logoImageAssetId = a1.item.logoAssetId,
            logoAspectRatio = a1.item.logoAspectRatio,
            headline = a1.item.headline,
            subtitle = a1.item.subtitle,
            ctaText = a1.item.ctaText,
            tileVariant = a1.item.tileVariant,
            footnoteText = if not FFlagLuaAppSponsoredTileFootnoteText then nil else a1.item.footnoteText,
            badgeOverride = getTileBadgeByPositionConfigFromEntry(a1.item),
            payerName = a1.item.payerName,
            adId = a1.item.adId,
            isSponsored = a1.item.isSponsored,
            sponsoredUserCohort = a1.sponsoredUserCohort,
            appPage = a1.appPage,
            setGameHidden = a1.setGameHidden,
            isHidden = a1.isHidden,
            hoverKey = ("TwoByOneTile_%*_%*_%*"):format(a1.impressionsTag or "", a1.index or "0", a1.item.universeId),
            impressionsTag = a1.impressionsTag,
            index = a1.index,
            reportGameDetailOpened = a1.reportGameDetailOpened,
            reportExperienceLaunched = a1.reportExperienceLaunched,
            enableSponsoredFeedback = a1.enableSponsoredFeedback,
            enableReportAd = a1.enableReportAd,
            enableReportExperience = if not FFlagLuaAppEnableReportExperience then nil else a1.enableReportExperience,
            enableExplicitFeedback = a1.enableExplicitFeedback,
            placeIdOverride = a1.item.placeIdOverride,
            launchDataOverride = a1.item.launchDataOverride,
            onSelectionGained = React.useCallback(
                function() -- Line: 50; upvalues: a1 (val)
                    if a1.onSelectionGained then
                        a1.onSelectionGained(a1.item, a1.index, a1.item.universeId)
                    end
                end,
                {a1.onSelectionGained, a1.item, a1.index}
            ),
            onSelectionLost = a1.onSelectionLost,
            wideAssetId = resolveWideAssetId(a1.item.primaryWideImageAssetId, a1.item, a1.topicId),
            ageRatingLabel = a1.item.ageRecommendationDisplayName,
            videoPlaybackContext = a1.videoPlaybackContext,
            SelectionOrder = a1.SelectionOrder,
        }
    )
end)

return function(a1) -- Line: 108; upvalues: React (val), u39 (val), GameCollectionItemTypes (val); types: a1: table
    return (React.createElement(u39, a1)), GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile
end