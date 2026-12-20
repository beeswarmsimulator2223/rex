-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.Analytics.SduiCollectionAnalyticsBuilder
-- Decompile time: 8.98 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local Cryo = require(Parent.Cryo)
local UnifiedLogging = require(Parent.UnifiedLogging)

require(SduiCoreSystem.SduiBuilderTypes)
require(SduiCoreSystem.SduiComponentType)
require(SduiCoreSystem.SduiConfigTypes)

local SduiErrors = require(SduiCoreSystem.SduiErrors)
local addSduiErrorContextFields = require(SduiCoreSystem.addSduiErrorContextFields)
local validateInterface = require(SduiCoreSystem.validateInterface)
local analyticsConstants = require(SduiCoreSystem.Analytics.analyticsConstants)
local FFlagSduiSkipFeedAnalyticsPosition = require(Parent.SharedFlags).FFlagSduiSkipFeedAnalyticsPosition
local u42 = {}
local u44 = if not FFlagSduiSkipFeedAnalyticsPosition then
    nil
else
    function(a1) -- Line: 28; upvalues: analyticsConstants (val); types: a1: table
        a1[analyticsConstants.DoesNotAdvanceStartRow] = nil
    end
local u45 = {index = -1, id = "unknown", itemComponentType = "unknown"}
local u46 = {
    collectionId = -1,
    contentType = "unknown",
    itemsPerRow = -1,
    collectionPosition = -1,
    totalNumberOfItems = -1,
    startRowNumber = -1,
    collectionComponentType = "unknown",
    refId = "unknown",
}

return {
    buildAndValidateCollectionAnalyticsData = function(a1, a2, a3, a4, a5, a6, a7, a8, a9)
        -- Line: 51
        -- upvalues: Cryo (val), u42 (val), FFlagSduiSkipFeedAnalyticsPosition (val), u44 (val), UnifiedLogging (val)
        -- upvalues: validateInterface (val), SduiErrors (val), u46 (val)
        -- types: a2: table?, a3: table?, a5: number, a6: number, a7: number?, a8: string, a9: number?
        local v1 = Cryo.Dictionary.join(a2 or u42, a3 or u42)

        if FFlagSduiSkipFeedAnalyticsPosition then
            u44(v1)
        end

        local collectionId_2 = tonumber(v1.collectionId) or v1.collectionId
        v1.collectionId = collectionId_2
        v1.collectionPosition = tonumber(v1.collectionPosition)
        v1.itemsPerRow = a5
        v1.startRowNumber = a9
        v1.totalNumberOfItems = a6
        v1.collectionComponentType = a4
        local v2, v3 = validateInterface(v1, UnifiedLogging.SduiAnalyticsTypes.CollectionAnalyticsDataInterface, true)

        if not v2 then
            a1.dependencies.logger.reportError(
                SduiErrors.SduiErrorType.InvalidCollectionAnalyticsData,
                {componentType = a4, name = a8, message = v3},
                a1.appPage
            )

            v1 = Cryo.Dictionary.join(u46, v1)
        end

        return v1
    end,
    buildAndValidateItemAnalyticsData = function(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 87
        -- upvalues: Cryo (val), u42 (val), FFlagSduiSkipFeedAnalyticsPosition (val), u44 (val), UnifiedLogging (val)
        -- upvalues: validateInterface (val), FFlagSduiErrorPaths (val), addSduiErrorContextFields (val)
        -- upvalues: SduiErrors (val), u45 (val)
        -- types: a2: table?, a3: table?, a4: table?, a5: string, a6: function?
        local v1 = Cryo.Dictionary.join(a3 or u42, a2 or u42, a4 or u42)

        if FFlagSduiSkipFeedAnalyticsPosition then
            u44(v1)
        end

        local v2, v3 = validateInterface(v1, UnifiedLogging.SduiAnalyticsTypes.ItemAnalyticsDataInterface, true)

        if not v2 then
            if not a6 then
                local v4 = {name = a5, message = v3}

                if FFlagSduiErrorPaths then
                    addSduiErrorContextFields(v4, a7)
                end

                a1.dependencies.logger.reportError(SduiErrors.SduiErrorType.InvalidItemAnalyticsData, v4, a1.appPage)
            else
                a6(v3)
            end

            v1 = Cryo.Dictionary.join(u45, v1)
        end

        return v1
    end,
    DUMMY_COLLECTION_DATA = u46,
    DUMMY_ITEM_DATA = u45,
}