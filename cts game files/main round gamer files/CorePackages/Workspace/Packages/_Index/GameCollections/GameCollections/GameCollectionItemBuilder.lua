-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.GameCollectionItemBuilder
-- Decompile time: 9.83 ms

local GameCollections = script:FindFirstAncestor("GameCollections")
local Parent = GameCollections.Parent
local GameCollectionItemTypes = require(Parent.DiscoveryTypes).GameCollectionItemTypes
local calculateGridLayout = require(GameCollections.calculateGridLayout)
local renderEmphasisTile = require(GameCollections.renderEmphasisTile)
local SponsoredTiles = require(Parent.SponsoredTiles)
local renderTwoByOneTile = SponsoredTiles.renderTwoByOneTile
local renderOneByTwoTile = SponsoredTiles.renderOneByTwoTile
local renderBlankTile = require(GameCollections.renderBlankTile)
local Cryo = require(Parent.Cryo)

require(Parent.React)

local GridLayoutTelemetry = require(GameCollections.GridLayoutTelemetry)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local ApportioningDiagnosticTelemetry = require(Parent.DiscoveryUtils).ApportioningDiagnosticTelemetry
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppEnableNxMRoduxApportioning = SharedFlags.FFlagLuaAppEnableNxMRoduxApportioning
local FFlagLuaAppEnableNxMApportioningExtraLogging = SharedFlags.FFlagLuaAppEnableNxMApportioningExtraLogging
local u46 = {
    [GameCollectionItemTypes.GameCollectionItemType.EmphasisTile] = renderEmphasisTile,
    [GameCollectionItemTypes.GameCollectionItemType.TwoByOneTile] = renderTwoByOneTile,
    [GameCollectionItemTypes.GameCollectionItemType.Blank] = renderBlankTile,
}

if FFlagLuaAppEnableNxMRoduxApportioning then
    u46[GameCollectionItemTypes.GameCollectionItemType.OneByTwoTile] = renderOneByTwoTile
end

local SpanForItemType = if not FFlagLuaAppEnableNxMRoduxApportioning then
    nil
else
    GameCollectionItemTypes.SpanForItemType

return {
    BuildCollectionEntries = function(a1, a2, a3, a4, a5, a6, a7, a8, a9)
        -- Line: 46
        -- upvalues: FFlagLuaAppEnableNxMRoduxApportioning (val), u46 (val), SpanForItemType (val)
        -- upvalues: FFlagLuaAppEnableNxMApportioningExtraLogging (val), ApportioningDiagnosticTelemetry (val)
        -- upvalues: calculateGridLayout (val), GridLayoutTelemetry (val), DiscoveryEventErrorLogger (val)
        -- upvalues: GameCollectionItemTypes (val), renderBlankTile (val), Cryo (val)
        -- types: a1: table, a2: number, a3: table?, a4: table?, a5: boolean?, a6: string, a7: number?, a8: string?
        -- types: a9: table?
        local join, layout, totalRows, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
        local v15 = {}

        if not FFlagLuaAppEnableNxMRoduxApportioning then
            v1 = a4
            v2 = a3
        else
            local v16 = {}
            local v17 = {}
            v3 = nil
            v4 = nil

            for i, j in a1, v3, v4 do
                if j and j.componentType then
                    if u46[j.componentType] then
                        v16[i] = j.componentType
                    end

                    v6 = SpanForItemType[j.componentType]

                    if v6 then
                        v7 = {
                            colSpan = v6.colSpan,
                            rowSpan = v6.rowSpan,
                            alignmentType = j.alignmentType,
                            minRowPadding = tonumber(j.minRowPadding) or 0,
                        }
                        v17[i] = v7
                    end
                end
            end

            v1 = v16
            v2 = v17
        end

        local totalCols = nil

        if not FFlagLuaAppEnableNxMRoduxApportioning then
            if FFlagLuaAppEnableNxMApportioningExtraLogging and v2 then
                v3 = 0
                v4 = 0
                v5 = 0
                v6 = nil
                v7 = nil

                for k, n in v2, v6, v7 do
                    v3 = v3 + 1

                    if v5 < k then
                        v5 = k
                    end

                    if #a1 < k then
                        v4 = v4 + 1
                    end
                end

                if v4 > 0 then
                    ApportioningDiagnosticTelemetry.log(
                        "LegacySpanOverridesMismatch",
                        {
                            entriesCount = #a1,
                            itemsPerRow = a2,
                            spanOverrideCount = v3,
                            spanOverrideOutOfRangeCount = v4,
                            spanOverrideMaxKey = v5,
                            pageContext = a6,
                            sortIndex = a7,
                            topicId = a8,
                            nxmApportioningFlagValue = FFlagLuaAppEnableNxMRoduxApportioning,
                        }
                    )
                end
            end

            v3 = calculateGridLayout(#a1, a2, v2)
            layout = v3.layout
            totalRows = v3.totalRows
            totalCols = v3.totalCols
        elseif not a9 then
            if FFlagLuaAppEnableNxMApportioningExtraLogging and v2 then
                v3 = 0
                v4 = 0
                v5 = 0
                v6 = nil
                v7 = nil

                for m, i5 in v2, v6, v7 do
                    v3 = v3 + 1

                    if v5 < m then
                        v5 = m
                    end

                    if #a1 < m then
                        v4 = v4 + 1
                    end
                end

                if v4 > 0 then
                    ApportioningDiagnosticTelemetry.log(
                        "LegacySpanOverridesMismatch",
                        {
                            entriesCount = #a1,
                            itemsPerRow = a2,
                            spanOverrideCount = v3,
                            spanOverrideOutOfRangeCount = v4,
                            spanOverrideMaxKey = v5,
                            pageContext = a6,
                            sortIndex = a7,
                            topicId = a8,
                            nxmApportioningFlagValue = FFlagLuaAppEnableNxMRoduxApportioning,
                        }
                    )
                end
            end

            v3 = calculateGridLayout(#a1, a2, v2)
            layout = v3.layout
            totalRows = v3.totalRows
            totalCols = v3.totalCols
        else
            layout = a9
            totalRows = #a9
        end

        v3 = {}
        v4 = if not FFlagLuaAppEnableNxMApportioningExtraLogging then
            nil
        else
            {realTileCount = 0, blankStaleCount = 0, blankShadowOrEmptyCount = 0}

        for i6 = 1, totalRows do
            for i7 = 1, a2 do
                v8 = layout[i6] and layout[i6][i7]

                if not v8 or not (v8 > 0) then
                    table.insert(
                        v15,
                        {
                            gameCollectionItemTypeOverride = GameCollectionItemTypes.GameCollectionItemType.Blank,
                            customRenderFunction = renderBlankTile,
                        }
                    )

                    if FFlagLuaAppEnableNxMApportioningExtraLogging and v4 then
                        v4.blankShadowOrEmptyCount = v4.blankShadowOrEmptyCount + 1
                    end
                else
                    v9 = v1 and v1[v8] or nil
                    v10 = if not FFlagLuaAppEnableNxMRoduxApportioning then nil else a1[v8]

                    if v9 then
                        v3[v8] = true

                        if not FFlagLuaAppEnableNxMRoduxApportioning then
                            v11 = a1[v8]
                            v12 = #v15 + 1

                            GridLayoutTelemetry.logTilePlaced(v11 and v11.adId, v11 and v11.universeId, v9, a6, a2, totalRows, v8, v12, a7, a8, totalCols)
                        else
                            v11 = #v15 + 1
                            GridLayoutTelemetry.logTilePlaced(v10 and v10.adId, v10 and v10.universeId, v9, a6, a2, totalRows, v8, v11, a7, a8, nil)
                        end
                    end

                    if not FFlagLuaAppEnableNxMRoduxApportioning or v10 then
                        join = Cryo.Dictionary.join
                        v13 = if not FFlagLuaAppEnableNxMRoduxApportioning then a1[v8] else v10
                        v14 = {
                            spanOverride = v2 and v2[v8] or nil,
                            gameCollectionItemTypeOverride = v9,
                        }
                        v14.tileType = v9 or GameCollectionItemTypes.GameCollectionItemType.GameTile
                        v14.showDescription = not (v9
                            ~= GameCollectionItemTypes.GameCollectionItemType.EmphasisTile)
                            and a5
                            or nil
                        v14.customRenderFunction = v9 and u46[v9] or nil

                        table.insert(v15, (join(v13, v14)))

                        if FFlagLuaAppEnableNxMApportioningExtraLogging and v4 then
                            v4.realTileCount = v4.realTileCount + 1
                        end
                    else
                        DiscoveryEventErrorLogger.reportError(
                            "GameCollectionItemBuilder_StaleLayoutEntry",
                            "layout entryIndex points past end of entries",
                            {
                                entryIndex = v8,
                                entriesCount = #a1,
                                pageContext = a6,
                                sortIndex = a7,
                                topicId = a8,
                            }
                        )

                        table.insert(
                            v15,
                            {
                                gameCollectionItemTypeOverride = GameCollectionItemTypes.GameCollectionItemType.Blank,
                                customRenderFunction = renderBlankTile,
                            }
                        )

                        if FFlagLuaAppEnableNxMApportioningExtraLogging and v4 then
                            v4.blankStaleCount = v4.blankStaleCount + 1
                        end
                    end
                end
            end
        end

        if FFlagLuaAppEnableNxMApportioningExtraLogging and v4 then
            ApportioningDiagnosticTelemetry.log(
                "DerivedEntriesComposed",
                {
                    realTileCount = v4.realTileCount,
                    blankStaleCount = v4.blankStaleCount,
                    blankShadowOrEmptyCount = v4.blankShadowOrEmptyCount,
                    entriesCount = #a1,
                    totalRows = totalRows,
                    totalCols = totalCols,
                    itemsPerRow = a2,
                    pageContext = a6,
                    sortIndex = a7,
                    topicId = a8,
                    nxmApportioningFlagValue = FFlagLuaAppEnableNxMRoduxApportioning,
                }
            )
        end

        if v1 then
            local v18
            local v19 = nil
            v6 = nil

            for i8, i9 in v1, v19, v6 do
                if not v3[i8] then
                    v18 = a1[i8]
                    GridLayoutTelemetry.logTileSkipped(v18 and v18.adId, v18 and v18.universeId, i9, a6, a2, totalRows, i8, a7, a8)
                end
            end
        end

        return v15
    end,
}