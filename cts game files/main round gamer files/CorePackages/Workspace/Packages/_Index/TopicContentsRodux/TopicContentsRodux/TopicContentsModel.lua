-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.TopicContentsRodux.TopicContentsRodux.TopicContentsModel
-- Decompile time: 10.16 ms

local TopicContentsRodux = script:FindFirstAncestor("TopicContentsRodux")
local TopicContentsEntryModel = require(TopicContentsRodux.TopicContentsEntryModel)
local Parent = TopicContentsRodux.Parent
local DiscoveryTypes = require(Parent.DiscoveryTypes)
local DiscoveryUtils = require(Parent.DiscoveryUtils)
local OmniRecommendationsContentType = DiscoveryTypes.OmniRecommendationsContentType
local GameCollectionItemType = DiscoveryTypes.GameCollectionItemTypes.GameCollectionItemType
local DiscoveryEventErrorLogger = DiscoveryUtils.DiscoveryEventErrorLogger
local FFlagLuaAppEnableNxMRoduxApportioning = require(Parent.SharedFlags).FFlagLuaAppEnableNxMRoduxApportioning
local FFlagLuaAppEnableOneByTwoTileFunnelTelemetry = require(Parent.SharedFlags).FFlagLuaAppEnableOneByTwoTileFunnelTelemetry
local FFlagLuaAppEnableFlexibleFeatureTileVariants = require(Parent.SharedFlags).FFlagLuaAppEnableFlexibleFeatureTileVariants
local FFlagLuaAppDropUnsupportedTwoByOneAdLinks = (require(Parent.SharedFlags)).FFlagLuaAppDropUnsupportedTwoByOneAdLinks
local u35 = {}

function u35.new() -- Line: 23
    return {
        entries = {},
        rowsRequested = 0,
        hasMoreRows = false,
        nextPageExclusiveStartId = 0,
        updatedTimestamp = nil,
        nextPageToken = "",
    }
end

function u35.mock() -- Line: 37; upvalues: u35 (val), TopicContentsEntryModel (val)
    local v1 = u35.new()
    v1.entries = {TopicContentsEntryModel.mock()}
    v1.rowsRequested = 1
    v1.hasMoreRows = false
    v1.nextPageExclusiveStartId = 0
    v1.updatedTimestamp = nil
    v1.nextPageToken = ""

    return v1
end

function u35.fromData(a1) -- Line: 51
    return {
        entries = a1.entries,
        rowsRequested = a1.rowsRequested,
        hasMoreRows = a1.hasMoreRows,
        nextPageExclusiveStartId = a1.nextPageExclusiveStartId,
        updatedTimestamp = a1.updatedTimestamp,
        nextPageToken = if not a1.nextPageToken then "" else a1.nextPageToken,
    }
end

function u35.fromContentList(a1, a2, a3, a4, a5)
    -- Line: 65
    -- upvalues: u35 (val), TopicContentsEntryModel (val), FFlagLuaAppEnableOneByTwoTileFunnelTelemetry (val)
    -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (val), GameCollectionItemType (val)
    -- upvalues: DiscoveryEventErrorLogger (val), OmniRecommendationsContentType (val)
    -- upvalues: FFlagLuaAppDropUnsupportedTwoByOneAdLinks (val), FFlagLuaAppEnableFlexibleFeatureTileVariants (val)
    -- types: a1: table?, a4: number?, a5: string?
    local u36 = u35.new()
    u36.updatedTimestamp = a4
    u36.entries = {}
    u36.hasMoreRows = false

    if a1 then
        for i, v in ipairs(a1) do
            if u36.hasMoreRows then
                return u36
            end

            ;((TopicContentsEntryModel.fromOmniRecommendations(v, if not FFlagLuaAppEnableOneByTwoTileFunnelTelemetry then nil else a5)):match(function(a1)
                -- Line: 88
                -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (upval), GameCollectionItemType (upval)
                -- upvalues: DiscoveryEventErrorLogger (upval), OmniRecommendationsContentType (upval)
                -- upvalues: FFlagLuaAppDropUnsupportedTwoByOneAdLinks (upval)
                -- upvalues: FFlagLuaAppEnableFlexibleFeatureTileVariants (upval), u36 (val), v (val), a2 (val)
                -- upvalues: a3 (val)
                local v1, v2

                if FFlagLuaAppEnableNxMRoduxApportioning
                    and a1.componentType == GameCollectionItemType.OneByTwoTile then
                    if a1.primaryVideoAssetId and a1.primaryImageAssetId then
                        if FFlagLuaAppEnableNxMRoduxApportioning
                            and a1.contentType == OmniRecommendationsContentType.AdLink then
                            if a1.clickoutUrl and a1.clickoutUrl ~= "" then
                                if FFlagLuaAppDropUnsupportedTwoByOneAdLinks
                                    and not FFlagLuaAppEnableFlexibleFeatureTileVariants
                                    and a1.componentType == GameCollectionItemType.TwoByOneTile then
                                    DiscoveryEventErrorLogger.reportError("TopicContentsModel_TwoByOneAdLinkUnsupported", "AdLink entry dropped: this client can't render 2x1 AdLinks")
                                    return
                                end

                                if a1.universeId ~= nil then
                                    DiscoveryEventErrorLogger.reportError("TopicContentsModel_AdLinkUnexpectedUniverseId", "AdLink entry unexpectedly has universe ID")
                                end

                                table.insert(u36.entries, a1)

                                return
                            end

                            DiscoveryEventErrorLogger.reportError("TopicContentsModel_AdLinkMissingClickoutUrl", "AdLink entry dropped: missing clickoutUrl")

                            return
                        end

                        v1 = a2(v.contentType)

                        if v1 ~= nil then
                            v2 = a3(a1, v1)

                            if v2 ~= nil then
                                table.insert(u36.entries, v2)
                                return
                            end

                            u36.hasMoreRows = true
                        end

                        return
                    end

                    DiscoveryEventErrorLogger.reportError(
                        "TopicContentsModel_OneByTwoTileMissingAssets",
                        "OneByTwoTile entry dropped: missing primaryVideoAssetId or primaryImageAssetId",
                        {
                            contentType = tostring(a1.contentType),
                            hasVideo = a1.primaryVideoAssetId ~= nil,
                            hasImage = a1.primaryImageAssetId ~= nil,
                        }
                    )

                    return
                end

                if FFlagLuaAppEnableNxMRoduxApportioning
                    and a1.contentType == OmniRecommendationsContentType.AdLink then
                    if a1.clickoutUrl and a1.clickoutUrl ~= "" then
                        if FFlagLuaAppDropUnsupportedTwoByOneAdLinks
                            and not FFlagLuaAppEnableFlexibleFeatureTileVariants
                            and a1.componentType == GameCollectionItemType.TwoByOneTile then
                            DiscoveryEventErrorLogger.reportError("TopicContentsModel_TwoByOneAdLinkUnsupported", "AdLink entry dropped: this client can't render 2x1 AdLinks")
                            return
                        end

                        if a1.universeId ~= nil then
                            DiscoveryEventErrorLogger.reportError("TopicContentsModel_AdLinkUnexpectedUniverseId", "AdLink entry unexpectedly has universe ID")
                        end

                        table.insert(u36.entries, a1)

                        return
                    end

                    DiscoveryEventErrorLogger.reportError("TopicContentsModel_AdLinkMissingClickoutUrl", "AdLink entry dropped: missing clickoutUrl")

                    return
                end

                v1 = a2(v.contentType)

                if v1 ~= nil then
                    v2 = a3(a1, v1)

                    if v2 ~= nil then
                        table.insert(u36.entries, v2)
                        return
                    end

                    u36.hasMoreRows = true
                end
            end)):matchError(function(a1) -- Line: 151
                warn(a1)
            end)
        end
    end

    return u36
end

return u35