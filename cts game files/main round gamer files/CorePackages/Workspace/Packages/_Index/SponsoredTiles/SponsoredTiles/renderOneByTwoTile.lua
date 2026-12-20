-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SponsoredTiles.SponsoredTiles.renderOneByTwoTile
-- Decompile time: 3.99 ms

local SponsoredTiles = script:FindFirstAncestor("SponsoredTiles")
local Parent = SponsoredTiles.Parent
local GameCollectionItemTypes = (require(Parent.DiscoveryTypes)).GameCollectionItemTypes
local React = require(Parent.React)
local GameTile = require(Parent.GameTile)
local OneByTwoTile = require(SponsoredTiles.OneByTwoTile)
local getTileBadgeByPositionConfigFromEntry = GameTile.getTileBadgeByPositionConfigFromEntry

require(Parent.VideoUtils)

local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppEnableReportExperience = SharedFlags.FFlagLuaAppEnableReportExperience
local FFlagLuaAppEnableOneByTwoTileFunnelTelemetry = SharedFlags.FFlagLuaAppEnableOneByTwoTileFunnelTelemetry
local FFlagLuaAppSponsoredTileFootnoteText = SharedFlags.FFlagLuaAppSponsoredTileFootnoteText
local u32 = React.memo(function(a1)
    -- Line: 52
    -- upvalues: getTileBadgeByPositionConfigFromEntry (val), React (val), OneByTwoTile (val)
    -- upvalues: FFlagLuaAppSponsoredTileFootnoteText (val), FFlagLuaAppEnableReportExperience (val)
    -- upvalues: FFlagLuaAppEnableOneByTwoTileFunnelTelemetry (val)
    -- types: a1: table
    local v1 = getTileBadgeByPositionConfigFromEntry(a1.item)
    local v2 = -((a1.maxItemIndex or 0) + 1)

    return React.createElement(
        OneByTwoTile,
        {
            size = a1.item.sizeOverride,
            alignmentType = if a1.item.spanOverride == nil then
                nil
            else
                a1.item.spanOverride.alignmentType,
            zIndex = if not a1.zIndex then v2 else a1.zIndex + v2,
            hoverKey = ("OneByTwoTile_%*_%*_%*"):format(a1.impressionsTag or "", a1.index or "0", a1.item.universeId or a1.item.clickoutUrl),
            contentType = a1.item.contentType,
            universeId = a1.item.universeId,
            placeId = a1.item.placeId,
            placeIdOverride = a1.item.placeIdOverride,
            launchDataOverride = a1.item.launchDataOverride,
            referralSource = a1.appPage,
            reportGameDetailOpened = a1.reportGameDetailOpened,
            reportExperienceLaunched = a1.reportExperienceLaunched,
            launchExperienceEventContext = a1.launchExperienceEventContext,
            topicId = a1.topicId,
            badgeOverride = v1,
            primaryImageAssetId = a1.item.primaryImageAssetId,
            primaryVideoAssetId = a1.item.primaryVideoAssetId,
            attributionThumbnailAssetId = a1.item.attributionThumbnailAssetId,
            logoImageAssetId = a1.item.logoAssetId,
            logoAspectRatio = a1.item.logoAspectRatio,
            headline = a1.item.headline,
            subtitle = a1.item.subtitle,
            ctaText = a1.item.ctaText or "",
            footnoteText = if not FFlagLuaAppSponsoredTileFootnoteText then nil else a1.item.footnoteText,
            adId = a1.item.adId,
            impressionsTag = a1.impressionsTag,
            index = a1.index,
            clickoutUrl = a1.item.clickoutUrl,
            videoPlaybackContext = a1.videoPlaybackContext,
            videoAnalytics = a1.videoAnalytics,
            pageContext = a1.appPage,
            payerName = a1.item.payerName,
            appPage = a1.appPage,
            sponsoredUserCohort = a1.sponsoredUserCohort,
            setGameHidden = a1.setGameHidden,
            enableSponsoredFeedback = a1.enableSponsoredFeedback,
            enableReportAd = a1.enableReportAd,
            enableReportExperience = if not FFlagLuaAppEnableReportExperience then nil else a1.enableReportExperience,
            enableExplicitFeedback = a1.enableExplicitFeedback,
            onSelectionGained = React.useCallback(
                function() -- Line: 60; upvalues: a1 (val)
                    if a1.onSelectionGained then
                        a1.onSelectionGained(a1.item, a1.index, a1.item.universeId)
                    end
                end,
                {a1.onSelectionGained, a1.item, a1.index}
            ),
            onSelectionLost = a1.onSelectionLost,
            SelectionOrder = a1.SelectionOrder,
            oneByTwoTileFlowId = if not FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then
                nil
            else
                a1.item.oneByTwoTileFlowId,
            recommendationsRequestId = if not FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then
                nil
            else
                a1.item.recommendationsRequestId,
            isSdui = if not FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then nil else false,
        }
    )
end)

return function(a1) -- Line: 121; upvalues: React (val), u32 (val), GameCollectionItemTypes (val); types: a1: table
    return (React.createElement(u32, a1)), GameCollectionItemTypes.GameCollectionItemType.OneByTwoTile
end