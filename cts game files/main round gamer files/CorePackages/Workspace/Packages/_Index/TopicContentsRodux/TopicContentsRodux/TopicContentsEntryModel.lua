-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TopicContentsRodux.TopicContentsRodux.TopicContentsEntryModel
-- Decompile time: 15.56 ms

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("TopicContentsRodux").Parent
local DiscoveryTypes = require(Parent.DiscoveryTypes)
local parseBooleanString = require(Parent.DiscoveryUtils).parseBooleanString
local OmniRecommendationsContentType = DiscoveryTypes.OmniRecommendationsContentType
local Result = require(Parent.Result)
local FFlagEnableTopSongsSort = require(Parent.SharedFlags).FFlagEnableTopSongsSort
local FFlagLuaAppEnableNxMRoduxApportioning = require(Parent.SharedFlags).FFlagLuaAppEnableNxMRoduxApportioning
local FFlagLuaAppEnableOneByTwoTileFunnelTelemetry = require(Parent.SharedFlags).FFlagLuaAppEnableOneByTwoTileFunnelTelemetry
local FFlagLuaAppSponsoredGamePreviewVideo = require(Parent.SharedFlags).FFlagLuaAppSponsoredGamePreviewVideo
local FFlagLuaAppSponsoredTileFootnoteText = require(Parent.SharedFlags).FFlagLuaAppSponsoredTileFootnoteText
local u43 = if not FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then nil else {}
local u44 = {}

function u44.new() -- Line: 23
    return {}
end

function u44.mock(a1)
    -- Line: 29
    -- upvalues: OmniRecommendationsContentType (val), FFlagLuaAppEnableOneByTwoTileFunnelTelemetry (val)
    -- types: a1: string?
    local v1 = {
        contentType = OmniRecommendationsContentType.Game,
        contentId = a1 or "149757",
        isSponsored = false,
    }
    v1.isShowSponsoredLabel = v1.isSponsored
    v1.adId = nil
    v1.payerName = nil
    v1.logoAssetId = nil
    v1.logoAspectRatio = nil
    v1.headline = nil
    v1.subtitle = nil
    v1.ctaText = nil
    v1.tileVariant = nil
    v1.footnoteText = nil
    v1.badgePosition = nil
    v1.badgeAnalyticsId = nil
    v1.badgeType = nil
    v1.badgeText = nil
    v1.badgeIcon = nil
    v1.badgeComponentType = nil
    v1.componentType = nil
    v1.alignmentType = nil
    v1.minRowPadding = nil
    v1.placeIdOverride = nil
    v1.launchDataOverride = nil
    v1.analyticsData = nil
    v1.primaryWideImageAssetId = nil
    v1.primaryWideImageListId = nil
    v1.primaryWideVideoAssetId = nil
    v1.sponsoredGamePreviewVideoEligible = nil
    v1.primaryImageAssetId = nil
    v1.primaryVideoAssetId = nil
    v1.attributionThumbnailAssetId = nil
    v1.clickoutUrl = nil

    if FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then
        v1.oneByTwoTileFlowId = nil
        v1.recommendationsRequestId = nil
    end

    return v1
end

function u44.fromGamesApiData(a1) -- Line: 72; upvalues: Result (val), u44 (val), OmniRecommendationsContentType (val)
    if type(a1.universeId) ~= "number" and type(a1.universeId) ~= "string" then
        return Result.error("TopicContentsEntryModel.fromGamesApiData expects universeId to be a number or a string")
    end

    local v1 = u44.new()
    v1.contentType = OmniRecommendationsContentType.Game
    v1.contentId = tostring(a1.universeId)
    v1.isSponsored = a1.isSponsored
    v1.isShowSponsoredLabel = nil

    if a1.isShowSponsoredLabel ~= nil then
        v1.isShowSponsoredLabel = a1.isShowSponsoredLabel
    else
        v1.isShowSponsoredLabel = true
    end

    v1.adId = a1.nativeAdData

    if a1.contentMetadata then
        local contentMetadata = a1.contentMetadata
        v1.badgePosition = contentMetadata.badgePosition
        v1.badgeAnalyticsId = contentMetadata.badgeAnalyticsId
        v1.badgeType = contentMetadata.badgeType
        v1.badgeText = contentMetadata.badgeText
        v1.badgeIcon = contentMetadata.badgeIcon
        v1.badgeComponentType = contentMetadata.badgeComponentType
    end

    return Result.success(v1)
end

function u44.fromOmniAutocompleteApi(a1)
    -- Line: 104
    -- upvalues: Result (val), u44 (val), OmniRecommendationsContentType (val)
    if type(a1.universeId) ~= "number" and type(a1.universeId) ~= "string" then
        return Result.error("TopicContentsEntryModel.fromOmniAutocomplete expects universeId to be a number or a string")
    end

    local v1 = u44.new()
    v1.contentType = OmniRecommendationsContentType.Game
    v1.contentId = tostring(a1.universeId)

    if a1.contentMetadata then
        local contentMetadata = a1.contentMetadata
        v1.badgePosition = contentMetadata.badgePosition
        v1.badgeAnalyticsId = contentMetadata.badgeAnalyticsId
        v1.badgeType = contentMetadata.badgeType
        v1.badgeText = contentMetadata.badgeText
        v1.badgeIcon = contentMetadata.badgeIcon
        v1.badgeComponentType = contentMetadata.badgeComponentType
    end

    return Result.success(v1)
end

function u44.fromExploreApiData(a1)
    -- Line: 130
    -- upvalues: Result (val), u44 (val), OmniRecommendationsContentType (val)
    if type(a1.universeId) ~= "number" and type(a1.universeId) ~= "string" then
        return Result.error("TopicContentsEntryModel.fromExploreApiData expects universeId to be a number or a string")
    end

    local v1 = u44.new()
    v1.contentType = OmniRecommendationsContentType.Game
    v1.contentId = tostring(a1.universeId)
    v1.isSponsored = a1.isSponsored
    v1.adId = a1.nativeAdData
    v1.isShowSponsoredLabel = nil

    if a1.contentMetadata then
        local contentMetadata = a1.contentMetadata
        v1.badgePosition = contentMetadata.badgePosition
        v1.badgeAnalyticsId = contentMetadata.badgeAnalyticsId
        v1.badgeType = contentMetadata.badgeType
        v1.badgeText = contentMetadata.badgeText
        v1.badgeIcon = contentMetadata.badgeIcon
        v1.badgeComponentType = contentMetadata.badgeComponentType
    end

    return Result.success(v1)
end

if FFlagEnableTopSongsSort then
    function u44.songFromExploreApiData(a1)
        -- Line: 156
        -- upvalues: Result (val), u44 (val), OmniRecommendationsContentType (val)
        if type(a1.assetId) ~= "number" and type(a1.assetId) ~= "string" then
            return Result.error("TopicContentsEntryModel.songFromExploreApiData expects assetId to be a number or a string")
        end

        local v1 = u44.new()
        v1.contentType = OmniRecommendationsContentType.Song
        v1.contentId = tostring(a1.assetId)
        v1.isSponsored = false

        return Result.success(v1)
    end
end

function u44.fromOmniRecommendations(a1, a2)
    -- Line: 171
    -- upvalues: u44 (val), FFlagLuaAppSponsoredTileFootnoteText (val), FFlagLuaAppSponsoredGamePreviewVideo (val)
    -- upvalues: parseBooleanString (val), FFlagLuaAppEnableNxMRoduxApportioning (val)
    -- upvalues: FFlagLuaAppEnableOneByTwoTileFunnelTelemetry (val), u43 (val), HttpService (val), Result (val)
    -- types: a2: string?
    local v1 = u44.new()
    v1.contentType = a1.contentType
    v1.contentId = tostring(a1.contentId)

    if not a1.contentMetadata then
        v1.adId = nil
        v1.isSponsored = false
        v1.isShowSponsoredLabel = nil
        v1.payerName = nil
        v1.placeIdOverride = nil
        v1.launchDataOverride = nil
    else
        v1.adId = a1.contentMetadata.EncryptedAdTrackingData or nil
        local v2 = false

        if v1.adId ~= nil then
            v2 = v1.adId ~= ""
        end

        v1.isSponsored = v2
        v1.isShowSponsoredLabel = nil
        v1.payerName = a1.contentMetadata.PayerName or nil
        v1.logoAssetId = a1.contentMetadata.LogoAssetId
        v1.logoAspectRatio = a1.contentMetadata.LogoAspectRatio
        v1.headline = a1.contentMetadata.Headline
        v1.subtitle = a1.contentMetadata.Subtitle
        v1.ctaText = a1.contentMetadata.CtaText
        v1.tileVariant = a1.contentMetadata.TileVariant

        if FFlagLuaAppSponsoredTileFootnoteText then
            v1.footnoteText = a1.contentMetadata.FootnoteText
        end

        v1.badgePosition = a1.contentMetadata.badgePosition
        v1.badgeAnalyticsId = a1.contentMetadata.badgeAnalyticsId
        v1.badgeType = a1.contentMetadata.badgeType
        v1.badgeText = a1.contentMetadata.badgeText
        v1.badgeIcon = a1.contentMetadata.badgeIcon
        v1.badgeComponentType = a1.contentMetadata.badgeComponentType
        v1.componentType = a1.contentMetadata.ComponentType
        v1.alignmentType = a1.contentMetadata.AlignmentType
        v1.minRowPadding = a1.contentMetadata.MinRowPadding
        v1.placeIdOverride = if not a1.contentMetadata.PlaceIdOverride then
            nil
        else
            tostring(a1.contentMetadata.PlaceIdOverride)
        v1.launchDataOverride = a1.contentMetadata.LaunchDataOverride
        v1.primaryWideImageAssetId = if not a1.contentMetadata.PrimaryWideImageAssetId then
            nil
        else
            if a1.contentMetadata.PrimaryWideImageAssetId == "" then
                nil
            else
                a1.contentMetadata.PrimaryWideImageAssetId
        v1.primaryWideImageListId = a1.contentMetadata.PrimaryWideImageListId
        v1.primaryWideVideoAssetId = a1.contentMetadata.PrimaryWideVideoAssetId

        if FFlagLuaAppSponsoredGamePreviewVideo then
            local SponsoredGamePreviewVideoEligible = a1.contentMetadata.SponsoredGamePreviewVideoEligible
            v1.sponsoredGamePreviewVideoEligible = if not SponsoredGamePreviewVideoEligible then
                false
            else
                parseBooleanString(SponsoredGamePreviewVideoEligible) == true
        end

        v1.primaryImageAssetId = if not FFlagLuaAppEnableNxMRoduxApportioning then
            nil
        else
            a1.contentMetadata.PrimaryImageAssetId
        v1.primaryVideoAssetId = if not FFlagLuaAppEnableNxMRoduxApportioning then
            nil
        else
            a1.contentMetadata.PrimaryVideoAssetId
        v1.attributionThumbnailAssetId = if not FFlagLuaAppEnableNxMRoduxApportioning then
            nil
        else
            a1.contentMetadata.AttributionThumbnailAssetId
        v1.clickoutUrl = if not FFlagLuaAppEnableNxMRoduxApportioning then
            nil
        else
            a1.contentMetadata.ClickoutUrl
    end

    v1.analyticsData = a1.analyticsData

    if FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then
        local contentMetadata_2 = a1.contentMetadata

        if contentMetadata_2 and contentMetadata_2.ComponentType == "OneByTwoTile" then
            local v3 = string.format("%s:%s:%s", a2 or "", tostring(a1.contentId), contentMetadata_2.EncryptedAdTrackingData or "")
            local v4 = u43[v3]

            if v4 == nil then
                u43[v3] = (HttpService:GenerateGUID(false):lower())
            end

            v1.oneByTwoTileFlowId = v4
            v1.recommendationsRequestId = a2
        end
    end

    return Result.success(v1)
end

return u44