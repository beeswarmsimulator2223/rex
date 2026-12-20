-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.Impressions.SendGameImpressions
-- Decompile time: 30.00 ms

local LocalizationService = game:GetService("LocalizationService")
local GameCollections = script:FindFirstAncestor("GameCollections")
local AppStorageService = game:GetService("AppStorageService")
local IXPService = game:GetService("IXPService")
local Parent = GameCollections.Parent
local ArgCheck = require(Parent.ArgCheck)
local LoggingProtocol = require(Parent.LoggingProtocol)
local Cryo = require(Parent.Cryo)
local getGameTileLayoutData = require(Parent.GameTile).getGameTileLayoutData
local getValidTileBadges = require(Parent.GameTile).getValidTileBadges
local getTileBadgeByPositionConfigFromEntry = require(Parent.GameTile).getTileBadgeByPositionConfigFromEntry
local GameTile = require(Parent.GameTile)
local ItemLayoutDataParsingUtils = GameTile.ItemLayoutDataParsingUtils
local calculateRowPositionFields = require(Parent.UnifiedLogging).calculateRowPositionFields
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local GameCollectionItemTypes = (require(Parent.DiscoveryTypes)).GameCollectionItemTypes
local AppPage = require(Parent.RobloxAppEnums).AppPage
local AppUserLayers = require(Parent.ExperimentLayers).AppUserLayers
local gameImpressionsEvent = require(script.Parent.gameImpressionsEvent)
local reportGameImpressionCounts = require(script.Parent.reportGameImpressionCounts)
local FeedItemRowDataHitCounter = require(script.Parent.FeedItemRowDataHitCounter)
local FeedItemRowDataMissingCounter = require(script.Parent.FeedItemRowDataMissingCounter)
local FFlagLuaAppGameImpressionsMobileAdsId = require(Parent.SharedFlags).FFlagLuaAppGameImpressionsMobileAdsId
local FFlagTraversalHistoryDiscoveryTelemetry = (require(Parent.SharedFlags)).FFlagTraversalHistoryDiscoveryTelemetry
local FFlagLuaAppGameImpressionsAddUnifiedFields = require(Parent.SharedFlags).FFlagLuaAppGameImpressionsAddUnifiedFields
local FFlagSduiFixSearchTelemetry = require(Parent.SharedFlags).FFlagSduiFixSearchTelemetry
local FFlagLuaAppSponsoredGamePreviewVideo = require(Parent.SharedFlags).FFlagLuaAppSponsoredGamePreviewVideo
local FFlagLuaAppHomeMomentVideoFallback = require(Parent.SharedFlags).FFlagLuaAppHomeMomentVideoFallback
local FFlagLuaAppDiscoveryMomentVideoTelemetry = (require(Parent.SharedFlags)).FFlagLuaAppDiscoveryMomentVideoTelemetry

local function logSponsoredGamePreviewVideoExposureIfEligible(a1, a2, a3)
    -- Line: 62
    -- upvalues: AppPage (val), IXPService (val), AppUserLayers (val), DiscoveryEventErrorLogger (val)
    -- types: a1: table, a2: table, a3: string
    local v1

    for i, v in ipairs(a1) do
        v1 = a2[v]

        if v1 and v1.isSponsored and v1.sponsoredGamePreviewVideoEligible == true then
            if a3 == AppPage.Home then
                IXPService:LogUserLayerExposure(AppUserLayers.SponsoredGamePreviewVideo)
                return
            end

            DiscoveryEventErrorLogger.reportError(
                "SponsoredGamePreviewVideoEligibleImpressionOutsideHome",
                "A sponsored GPV-eligible tile was impressed outside Home; exposure was suppressed",
                {pageContext = a3, entryIndex = v}
            )

            return
        end
    end
end

local function addGameFields(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 87
    -- upvalues: FFlagLuaAppDiscoveryMomentVideoTelemetry (val), GameCollectionItemTypes (val)
    -- upvalues: DiscoveryEventErrorLogger (val), calculateRowPositionFields (val), ArgCheck (val)
    -- upvalues: getGameTileLayoutData (val), getTileBadgeByPositionConfigFromEntry (val), getValidTileBadges (val)
    -- upvalues: Cryo (val), ItemLayoutDataParsingUtils (val), FFlagLuaAppHomeMomentVideoFallback (val), GameTile (val)
    -- upvalues: FFlagLuaAppGameImpressionsAddUnifiedFields (val)
    -- types: a1: table, a2: table, a6: string?, a7: table?, a9: string?
    local analytics, analyticsData, primaryWideVideoAssetId_2, tileBadgeIds, tileBadgesByPosition, v1, v2, v3, v4, v5,
        v6, v7, v8
    local v9 = {}
    local v10 = {}
    local v11 = {}
    local v12 = {}
    local v13 = {}
    local v14 = {}
    local v15 = {}
    local v16 = if not FFlagLuaAppDiscoveryMomentVideoTelemetry then nil else {}
    local v17 = {}
    local v18 = {}
    local v19 = {}
    local v20 = {}
    local v21 = {}
    local v22 = {}
    local v23 = {}
    local v24 = {}
    local v25 = {}
    local v26 = {}
    local v27 = {}
    local v28 = false
    local v29, v30, v31, v32, v33, v34, v35, v36 = a4, a7, a2, a9, a8, a6, a3, a5

    for i, v in ipairs(a1) do
        v1 = v31[v]

        if v1 ~= nil then
            if v1.gameCollectionItemTypeOverride
                ~= GameCollectionItemTypes.GameCollectionItemType.Blank then
                v2 = v1.uiIndex or v
                v3 = v1.topicContentsIndex or v

                table.insert(v9, v1.placeId or 0)
                table.insert(v10, v)
                table.insert(v12, v1.universeId or 0)
                table.insert(v11, v3)

                if not v1.isSponsored then
                    table.insert(v17, 0)
                    table.insert(v18, 0)
                else
                    v28 = true
                    table.insert(v17, 1)
                    table.insert(v18, v1.adId or 0)
                end

                table.insert(v25, v1.gameCollectionItemTypeOverride or GameCollectionItemTypes.GameCollectionItemType.GameTile)

                v4 = calculateRowPositionFields(v2, v35, v36)

                if not v35 or not (v35 > 0) then
                    ArgCheck.assert(v35 ~= 0)

                    if v36 then
                        table.insert(v20, v36)
                        table.insert(v21, v2)
                    end
                else
                    table.insert(v19, v4.rowInSort)

                    if v36 then
                        table.insert(v20, v4.rowOnPage)
                        table.insert(v21, v4.positionInRow)
                    end
                end

                v5 = getGameTileLayoutData(v1, v34)
                tileBadgesByPosition = getTileBadgeByPositionConfigFromEntry(v1)
                    or v5.tileBadgesByPosition
                tileBadgeIds = nil

                if v1.tileBadgeIds then
                    tileBadgeIds = v1.tileBadgeIds
                elseif tileBadgesByPosition then
                    v6 = {}

                    for i2, j in (getValidTileBadges(tileBadgesByPosition)) do
                        v7 = Cryo.List.map(
                            j,
                            function(a1) -- Line: 202
                                return a1.analyticsId
                            end
                        )

                        if #v7 > 0 then
                            v8 = table.concat(v7, "+")
                            table.insert(v6, i2 .. "=" .. v8)
                        end
                    end

                    if #v6 > 0 then
                        tileBadgeIds = table.concat(v6, "&")
                    end
                end

                table.insert(v22, tileBadgeIds or "0")

                if v29 then
                    if not v1 or not v1.thumbnailAssetId then
                        table.insert(v13, (if not v1 then ItemLayoutDataParsingUtils.getWideImageAssetId(v5) else if not v1.primaryWideImageAssetId then ItemLayoutDataParsingUtils.getWideImageAssetId(v5) else v1.primaryWideImageAssetId) or v1 and v1.primaryWideAssetId or nil or "0")
                    else
                        table.insert(v13, v1.thumbnailAssetId)
                    end

                    if not v1 or not v1.thumbnailListId then
                        table.insert(v14, (if not v1 then v5 and v5.primaryMediaAsset and v5.primaryMediaAsset.wideImageListId else if not v1.primaryWideImageListId then v5 and v5.primaryMediaAsset and v5.primaryMediaAsset.wideImageListId else v1.primaryWideImageListId) or v1 and v1.primaryWideListId or "0")
                    else
                        table.insert(v14, v1.thumbnailListId)
                    end

                    if not v1 or not v1.videoThumbnailAssetId then
                        if FFlagLuaAppHomeMomentVideoFallback then
                            v6 = GameTile.getLayoutDataVideo(v5, v1 and v1.primaryWideVideoAssetId)
                            primaryWideVideoAssetId_2 = v6 and v6.assetId

                            if FFlagLuaAppDiscoveryMomentVideoTelemetry then
                                table.insert(v16, if not v6 then "0" else if not v6.isMoment then "0" else "1")
                            end
                        else
                            primaryWideVideoAssetId_2 = if not v1 or not v1.primaryWideVideoAssetId then
                                v5
                                    and v5.primaryMediaAsset
                                        and v5.primaryMediaAsset.wideVideoAssetId
                            else
                                v1.primaryWideVideoAssetId
                        end

                        table.insert(v15, primaryWideVideoAssetId_2 or "0")
                    else
                        table.insert(v15, v1.videoThumbnailAssetId)

                        if FFlagLuaAppDiscoveryMomentVideoTelemetry then
                            table.insert(v16, "0")
                        end
                    end

                    analytics = nil

                    if not v1 or not v1.footer then
                        if v5 and v5.footer and v5.footer.analytics then
                            analytics = v5.footer.analytics
                        end
                    elseif v1.footer.analytics then
                        analytics = v1.footer.analytics
                    elseif v5 and v5.footer and v5.footer.analytics then
                        analytics = v5.footer.analytics
                    end

                    if not analytics or not analytics.textLiteral then
                        table.insert(v23, "0")
                    else
                        table.insert(v23, analytics.textLiteral)
                    end

                    if not analytics or not analytics.locKey then
                        table.insert(v24, "0")
                    else
                        table.insert(v24, analytics.locKey)
                    end
                end

                analyticsData = v1.analyticsData

                if analyticsData then
                    for k in analyticsData do
                        v27[k] = true
                    end
                end

                table.insert(
                    v26,
                    analyticsData or {}
                )
            else
                DiscoveryEventErrorLogger.reportError(
                    "InvalidGameImpressionCollectionItemType",
                    "An impression for a blank tile was attempted to be logged, which should not happen.",
                    {
                        entryIndex = v,
                        pageContext = v32,
                        emphasisFlag = if not v33 then nil else v33.emphasisFlag,
                        sortPos = if not v33 then nil else v33.sortPos,
                        gameSortId = v34,
                    }
                )
            end
        end
    end

    local v37 = #v9
    ArgCheck.assert(v37 == #v10)
    ArgCheck.assert(v37 == #v11)
    ArgCheck.assert(v37 == #v12)
    ArgCheck.assert(v37 == #v17)
    ArgCheck.assert(v37 == #v18)

    if #v19 > 0 then
        ArgCheck.assert(v37 == #v19)
    end

    if #v20 > 0 then
        ArgCheck.assert(v37 == #v20)
    end

    if #v21 > 0 then
        ArgCheck.assert(v37 == #v21)
    end

    local v38 = {
        rootPlaceIds = table.concat(v9, ","),
        absPositions = table.concat(v10, ","),
        topicDataPositions = table.concat(v11, ","),
        universeIds = table.concat(v12, ","),
    }

    if v28 then
        v38.adFlags = table.concat(v17, ",")
        v38.adIds = table.concat(v18, ",")
    end

    if FFlagLuaAppGameImpressionsAddUnifiedFields then
        v38.hasSponsoredContent = v28
    end

    if #v19 > 0 then
        v38.rows = table.concat(v19, ",")
    end

    if #v20 > 0 then
        v38.rowsOnPage = table.concat(v20, ",")
    end

    if #v21 > 0 then
        v38.positionsInRows = table.concat(v21, ",")
    end

    if v29 and #v13 > 0 then
        v38.thumbnailAssetIds = table.concat(v13, ",")
    end

    if v29 and #v14 > 0 then
        v38.thumbnailListIds = table.concat(v14, ",")
    end

    if v29 and #v15 > 0 then
        v38.videoThumbnailAssetIds = table.concat(v15, ",")
    end

    if FFlagLuaAppDiscoveryMomentVideoTelemetry and #v16 > 0 and not v27.videoIsMoment then
        v38.videoIsMoment_arr = table.concat(v16, ",")
    end

    if #v22 > 0 then
        v38.tileBadgeContexts = table.concat(v22, ",")
    end

    if v23 and #v23 > 0 then
        v38.footerTextLiterals = table.concat(v23, ",")
    end

    if v24 and #v24 > 0 then
        v38.footerLocalizationKeys = table.concat(v24, ",")
    end

    if #v25 > 0 then
        v38.tileTypes = table.concat(v25, ",")
    end

    local v39 = {}

    if next(v27) then
        local v40 = nil
        v1 = nil

        for n in v27, v40, v1 do
            v4 = {}

            for m, i5 in v26 do
                table.insert(v4, i5[n] or "0")
            end

            v5 = ("%*_arr"):format(n)
            v39[v5] = (table.concat(v4, ","))
        end
    end

    local v41 = Cryo.Dictionary.join(
        v39,
        v30 or {}
    )

    if next(v41) then
        v38.analyticsData = v41
    end

    return v38, v37
end

local function addMobileAdvertisingIdToEventParams(a1) -- Line: 401; upvalues: AppStorageService (val)
    local Item = AppStorageService:GetItem("MobileAdvertisingId")

    if Item and Item ~= "" then
        a1.mobileAdvertisingId = Item
    end
end

local function hasNoEntries(a1) -- Line: 411; upvalues: FFlagSduiFixSearchTelemetry (val)
    if FFlagSduiFixSearchTelemetry then
        return not a1 or next(a1) == nil
    end

    return not a1 or #a1 == 0
end

local v1 = if not FFlagTraversalHistoryDiscoveryTelemetry then
    nil
else
    function(a1, a2, a3, a4, a5, a6)
        -- Line: 621
        -- upvalues: addGameFields (val), Cryo (val), LocalizationService (val), gameImpressionsEvent (val)
        -- upvalues: reportGameImpressionCounts (val)
        -- types: a3: table, a4: table, a5: number, a6: number
        if a1 and a2 then
            local v1, v2 = addGameFields(a3, a4, a5, false, a6)
            v1 = Cryo.Dictionary.join(
                v1,
                {locale = LocalizationService.RobloxLocaleId}
            )

            gameImpressionsEvent(a1, "InExpHistoryPage", v1)
            reportGameImpressionCounts(a2, "InExpHistoryPage", v2)
        end
    end

return {
    sendFromTopicContents = function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18)
        -- Line: 418
        -- upvalues: FFlagSduiFixSearchTelemetry (val), FFlagLuaAppSponsoredGamePreviewVideo (val)
        -- upvalues: logSponsoredGamePreviewVideoExposureIfEligible (val), LoggingProtocol (val)
        -- upvalues: FeedItemRowDataHitCounter (val), FeedItemRowDataMissingCounter (val), addGameFields (val)
        -- upvalues: Cryo (val), LocalizationService (val), FFlagLuaAppGameImpressionsMobileAdsId (val)
        -- upvalues: AppStorageService (val), gameImpressionsEvent (val), reportGameImpressionCounts (val)
        -- types: a3: table, a5: string, a6: string, a7: number, a8: number?, a9: number?, a10: string?, a11: number?
        -- types: a12: boolean?, a13: string?, a14: string?, a15: string?, a16: function?, a17: string?, a18: table?
        if a1 and a2 then
            if a3 and #a3 ~= 0 then
                if if not FFlagSduiFixSearchTelemetry then
                    not a4 or #a4 == 0
                else
                    not a4 or next(a4) == nil then
                    if a16 then
                        a16((("Missing topicContentsEntries or topicContentsEntries == 0 %*"):format(a4)))
                    end

                    return
                end

                if FFlagLuaAppSponsoredGamePreviewVideo then
                    logSponsoredGamePreviewVideoExposureIfEligible(a3, a4, a5)
                end

                if not a8 then
                    LoggingProtocol.default:logRobloxTelemetryCounter(FeedItemRowDataMissingCounter)
                else
                    LoggingProtocol.default:logRobloxTelemetryCounter(FeedItemRowDataHitCounter)
                end

                local v1, v2 = addGameFields(a3, a4, a11, a12, a8, a6, a18)
                local v3 = Cryo.Dictionary.join(
                    v1,
                    {
                        sortPos = a7,
                        gameSetTypeId = a6,
                        gameSetTargetId = a9,
                        pageId = a10,
                        componentType = a13,
                        locale = LocalizationService.RobloxLocaleId,
                        appliedFilters = a14,
                        loadSource = a15,
                        sortSubId = a17,
                    }
                )

                if FFlagLuaAppGameImpressionsMobileAdsId then
                    local Item = AppStorageService:GetItem("MobileAdvertisingId")

                    if Item and Item ~= "" then
                        v3.mobileAdvertisingId = Item
                    end
                end

                gameImpressionsEvent(a1, a5, v3)
                reportGameImpressionCounts(a2, a5, v2)

                return
            end

            if a16 then
                a16((("Missing impressionsToSend or impressionsToSend == 0 %*"):format(a3)))
            end

            return
        end

        if a16 then
            a16((("Missing analytics service eventIngest: %* appAnalytics: %*"):format(a1, a2)))
        end
    end,
    sendFromSearch = function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
        -- Line: 500
        -- upvalues: FFlagSduiFixSearchTelemetry (val), addGameFields (val), Cryo (val), LocalizationService (val)
        -- upvalues: FFlagLuaAppGameImpressionsMobileAdsId (val), AppStorageService (val), gameImpressionsEvent (val)
        -- upvalues: reportGameImpressionCounts (val)
        -- types: a3: table, a5: string, a9: boolean?, a10: string?
        if a1 and a2 then
            if a3 and #a3 ~= 0 then
                if if not FFlagSduiFixSearchTelemetry then
                    not a4 or #a4 == 0
                else
                    not a4 or next(a4) == nil then
                    return
                end

                local v1, v2 = addGameFields(a3, a4, a7, a9, a8, nil, nil, a6, a5)
                v1 = Cryo.Dictionary.join(
                    v1,
                    a6,
                    {locale = LocalizationService.RobloxLocaleId, componentType = a10}
                )

                if FFlagLuaAppGameImpressionsMobileAdsId then
                    local Item = AppStorageService:GetItem("MobileAdvertisingId")

                    if Item and Item ~= "" then
                        v1.mobileAdvertisingId = Item
                    end
                end

                gameImpressionsEvent(a1, a5, v1)
                reportGameImpressionCounts(a2, a5, v2)
            end
        end
    end,
    sendFromGameDetails = function(a1, a2, a3, a4, a5)
        -- Line: 548
        -- upvalues: addGameFields (val), LocalizationService (val), FFlagLuaAppGameImpressionsMobileAdsId (val)
        -- upvalues: AppStorageService (val), gameImpressionsEvent (val), reportGameImpressionCounts (val)
        -- types: a3: table
        local v1, v2 = addGameFields(a3, a4)
        v1.locale = LocalizationService.RobloxLocaleId
        v1.refId = a5

        if FFlagLuaAppGameImpressionsMobileAdsId then
            local Item = AppStorageService:GetItem("MobileAdvertisingId")

            if Item and Item ~= "" then
                v1.mobileAdvertisingId = Item
            end
        end

        gameImpressionsEvent(a1, "recommended", v1)
        reportGameImpressionCounts(a2, "recommended", v2)
    end,
    sendFromSeeAll = function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
        -- Line: 568
        -- upvalues: FFlagSduiFixSearchTelemetry (val), FFlagLuaAppSponsoredGamePreviewVideo (val)
        -- upvalues: logSponsoredGamePreviewVideoExposureIfEligible (val), addGameFields (val), Cryo (val)
        -- upvalues: LocalizationService (val), FFlagLuaAppGameImpressionsMobileAdsId (val), AppStorageService (val)
        -- upvalues: gameImpressionsEvent (val), reportGameImpressionCounts (val)
        -- types: a3: table, a5: string, a6: string, a7: number?, a8: string?, a9: string?, a10: boolean?
        if a1 and a2 then
            if a3 and #a3 ~= 0 then
                if if not FFlagSduiFixSearchTelemetry then
                    not a4 or #a4 == 0
                else
                    not a4 or next(a4) == nil then
                    return
                end

                if FFlagLuaAppSponsoredGamePreviewVideo then
                    logSponsoredGamePreviewVideoExposureIfEligible(a3, a4, a5)
                end

                local v1, v2 = addGameFields(a3, a4, nil, a10)
                v1 = Cryo.Dictionary.join(
                    v1,
                    {
                        seeAllFlag = 1,
                        gameSetTypeId = a6,
                        gameSetTargetId = a7,
                        pageId = a8,
                        locale = LocalizationService.RobloxLocaleId,
                        appliedFilters = a9,
                    }
                )

                if FFlagLuaAppGameImpressionsMobileAdsId then
                    local Item = AppStorageService:GetItem("MobileAdvertisingId")

                    if Item and Item ~= "" then
                        v1.mobileAdvertisingId = Item
                    end
                end

                gameImpressionsEvent(a1, a5, v1)
                reportGameImpressionCounts(a2, a5, v2, 1)
            end
        end
    end,
    sendFromTraversalHistoryPage = v1,
}