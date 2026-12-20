-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.Analytics.reportUnifiedLoggingImpressions
-- Decompile time: 4.94 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local UnifiedLogging = require(Parent.UnifiedLogging)
local SduiCollectionAnalyticsBuilder = require(SduiCoreSystem.Analytics.SduiCollectionAnalyticsBuilder)

require(SduiCoreSystem.SduiBuilderTypes)
require(SduiCoreSystem.SduiConfigTypes)

local SduiErrors = require(SduiCoreSystem.SduiErrors)
local getSduiImpressionHandlerRegistry = require(SduiCoreSystem.getSduiImpressionHandlerRegistry)

require(SduiCoreSystem.SduiImpressionEventType)

return function(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 26
    -- upvalues: SduiErrors (val), SduiCollectionAnalyticsBuilder (val), getSduiImpressionHandlerRegistry (val)
    -- upvalues: UnifiedLogging (val)
    -- types: a2: table, a3: table, a5: number?, a6: string?, a7: boolean?, a8: string?
    local v1, v2, v3, v4

    if not a4 then
        a1.dependencies.logger.reportError(
            SduiErrors.SduiErrorType.LogImpressionsMissingCollectionData,
            {},
            a1.appPage
        )
    end

    local v5 = a4 or SduiCollectionAnalyticsBuilder.DUMMY_COLLECTION_DATA
    assert(v5, "collectionAnalyticsData must exist")

    local v6 = nil

    if a6 then
        v6 = getSduiImpressionHandlerRegistry().getImpressionHandlerConfig(a6)

        if not v6 then
            UnifiedLogging.SendItemImpressions.sendFromServerDrivenUi(a1.dependencies.eventIngest, a2, a3, v5, a1.appPage, v5.collectionId, v5.contentType, v5.itemsPerRow, v5.collectionPosition, a5, a6)
        elseif v6.handler then
            v6.handler(a1, a2, a3, v5, a5, a8)
        end
    end

    if a7 ~= nil then
        if a7 then
            return
        end

        v1, v2, v3, v4 = a1, a2, a3, a5
        UnifiedLogging.SendItemImpressions.sendFromServerDrivenUi(v1.dependencies.eventIngest, v2, v3, v5, v1.appPage, v5.collectionId, v5.contentType, v5.itemsPerRow, v5.collectionPosition, v4)

        return
    end

    if v6 then
        if v6.skipItemImpressionsLog then
            return
        end
    end

    v1, v2, v3, v4 = a1, a2, a3, a5
    UnifiedLogging.SendItemImpressions.sendFromServerDrivenUi(v1.dependencies.eventIngest, v2, v3, v5, v1.appPage, v5.collectionId, v5.contentType, v5.itemsPerRow, v5.collectionPosition, v4)
end