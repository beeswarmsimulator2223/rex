-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Analytics.sendLegacyGameImpressionsForSdui
-- Decompile time: 14.98 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local Cryo = require(Parent.Cryo)
local SendGameImpressions = require(Parent.GameCollections).SendGameImpressions

require(Parent.UnifiedLogging)

local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiBuilder = SduiCoreSystem.SduiBuilder
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiParsers = SduiCoreSystem.SduiParsers
local SduiParseHelpers = SduiCoreSystem.SduiParseHelpers
local findAnalyticsFieldInAncestors = SduiCoreSystem.findAnalyticsFieldInAncestors
local AppPage = (require(Parent.RobloxAppEnums)).AppPage

require(Parent.DiscoveryTypes)

local FFlagSduiFixSearchTelemetry = require(Parent.SharedFlags).FFlagSduiFixSearchTelemetry
local FFlagLuaAppSponsoredGamePreviewVideo = require(Parent.SharedFlags).FFlagLuaAppSponsoredGamePreviewVideo
local FFlagLuaAppSduiPassSortSubId = (require(Parent.SharedFlags)).FFlagLuaAppSduiPassSortSubId
local u43 = {}

return function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10)
    -- Line: 29
    -- upvalues: FFlagSduiFixSearchTelemetry (val), u43 (val), Cryo (val), SduiParsers (val)
    -- upvalues: FFlagLuaAppSponsoredGamePreviewVideo (val), SduiBuilder (val), FFlagLuaAppSduiPassSortSubId (val)
    -- upvalues: findAnalyticsFieldInAncestors (val), AppPage (val), SendGameImpressions (val), SduiParseHelpers (val)
    -- upvalues: SduiErrors (val)
    -- types: a1: table, a2: table, a3: table, a6: number?, a8: function?, a9: number?, a10: string?
    local join, v1, v2, v3
    local v4 = {}
    local v5 = if not FFlagSduiFixSearchTelemetry then nil else 0
    local v6 = nil
    local v7 = nil

    for i, j in a2 or u43, v6, v7 do
        join = Cryo.Dictionary.join
        v3 = {
            isSponsored = SduiParsers.safeParseBoolean(j.adFlag or false, a7, a4),
            gameCollectionItemTypeOverride = if not FFlagSduiFixSearchTelemetry then nil else j.tileType,
            sponsoredGamePreviewVideoEligible = if not FFlagLuaAppSponsoredGamePreviewVideo then
                nil
            else
                SduiParsers.safeParseBoolean(j.sponsoredGamePreviewVideoEligible or false, a7, a4),
        }
        v2 = join(j, v3)

        if not FFlagSduiFixSearchTelemetry then
            table.insert(v4, v2)
        else
            v4[i] = v2
            v5 = v5 + 1
        end
    end

    if 0 < (if not FFlagSduiFixSearchTelemetry then #v4 else v5) and #v1 > 0 then
        local itemComponentType, v8, v9, v10, v11, v12, v13

        if not v4[v1[1]] then
            itemComponentType = "unknown"
        else
            itemComponentType = v4[v1[1]].itemComponentType

            if not itemComponentType then
                itemComponentType = "unknown"
            end
        end

        v6 = nil
        v7 = v9[v1[1]]

        if v7 then
            v8 = SduiBuilder.getComponentType(v7, a7)
            local v14 = true

            if v8 ~= "Tile" then
                v14 = v8 == "GameTile"
            end

            local props = v7.props and 1 < (v7.props.imageAspectRatio or 0)
            v6 = v14 and props
        end

        v8 = if not FFlagLuaAppSduiPassSortSubId then nil else findAnalyticsFieldInAncestors("sortSubId", a4)

        if v12 then
            v12(v1, v4, v10.itemsPerRow, v11, v6)
            return
        end

        if a7.appPage == AppPage.SearchPage then
            SendGameImpressions.sendFromSearch(
                a7.dependencies.eventIngest,
                a7.dependencies.appAnalytics,
                v1,
                v4,
                a7.appPage,
                {
                    emphasisFlag = 0,
                    seeAllFlag = 0,
                    searchUuid = findAnalyticsFieldInAncestors("searchUuid", a4),
                    sortPos = v10.collectionPosition,
                    gameSetTypeId = tostring(v10.collectionId),
                },
                v13,
                v11,
                v6 or false,
                itemComponentType
            )
            return
        end

        if a7.appPage ~= AppPage.ExperienceDetail and a7.appPage ~= AppPage.GameDetail then
            SendGameImpressions.sendFromTopicContents(
                a7.dependencies.eventIngest,
                a7.dependencies.appAnalytics,
                v1,
                v4,
                a7.appPage,
                tostring(v10.collectionId),
                v10.collectionPosition,
                v11,
                nil,
                nil,
                v13,
                v6 or false,
                itemComponentType,
                nil,
                nil,
                function(a1)
                    -- Line: 154
                    -- upvalues: a4 (val), SduiParseHelpers (upval), a7 (val), SduiErrors (upval)
                    -- upvalues: itemComponentType (val), a10 (val)
                    -- types: a1: string
                    a7.dependencies.logger.reportError(
                        SduiErrors.SduiErrorType.FailedToLogGameImpressions,
                        {
                            componentType = itemComponentType,
                            name = a10,
                            message = ("Failed to log game impressions. reason: %*. analyticsContext: %*"):format(a1, if not a4 then nil else SduiParseHelpers.stringifyValue(a4.analyticsData)),
                        },
                        a7.appPage
                    )
                end,
                if not FFlagLuaAppSduiPassSortSubId then nil else if not v8 then nil else tostring(v8)
            )
            return
        end

        SendGameImpressions.sendFromGameDetails(a7.dependencies.eventIngest, a7.dependencies.appAnalytics, v1, v4, (tostring(v10.refId)))
    end
end