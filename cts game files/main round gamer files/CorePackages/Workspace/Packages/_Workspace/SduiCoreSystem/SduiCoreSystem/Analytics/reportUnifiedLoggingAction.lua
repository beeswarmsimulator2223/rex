-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.Analytics.reportUnifiedLoggingAction
-- Decompile time: 2.65 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local UnifiedLogging = require(Parent.UnifiedLogging)
local SduiCollectionAnalyticsBuilder = require(SduiCoreSystem.Analytics.SduiCollectionAnalyticsBuilder)

require(SduiCoreSystem.SduiBuilderTypes)
require(SduiCoreSystem.SduiConfigTypes)

local SduiErrors = require(SduiCoreSystem.SduiErrors)

return function(a1, a2, a3)
    -- Line: 16
    -- upvalues: SduiCollectionAnalyticsBuilder (val), SduiErrors (val), UnifiedLogging (val)
    local DUMMY_COLLECTION_DATA

    if not a3.getCollectionData then
        DUMMY_COLLECTION_DATA = nil
    else
        DUMMY_COLLECTION_DATA = a3.getCollectionData()

        if not DUMMY_COLLECTION_DATA then
            DUMMY_COLLECTION_DATA = nil
        end
    end

    local v1 = SduiCollectionAnalyticsBuilder.buildAndValidateItemAnalyticsData(
        a1,
        a3.analyticsData,
        a3.ancestorAnalyticsData,
        nil,
        a2.actionType,
        function(a1_2)
            -- Line: 29
            -- upvalues: DUMMY_COLLECTION_DATA (ref), a1 (val), SduiErrors (upval), a2 (val)
            -- types: a1_2: string?
            if DUMMY_COLLECTION_DATA ~= nil then
                a1.dependencies.logger.reportCounter(
                    SduiErrors.SduiCounterName.LogActionInvalidItemData,
                    {name = a2.actionType}
                )
            end
        end
    )
    assert(v1, "itemAnalyticsData must exist")

    if not DUMMY_COLLECTION_DATA then
        DUMMY_COLLECTION_DATA = SduiCollectionAnalyticsBuilder.DUMMY_COLLECTION_DATA
    end

    assert(DUMMY_COLLECTION_DATA, "collectionAnalyticsData must exist")
    UnifiedLogging.SendItemActionEvent.sendFromServerDrivenUi(a1.dependencies.eventIngest, v1, v1.itemPosition, DUMMY_COLLECTION_DATA, a1.appPage, DUMMY_COLLECTION_DATA.collectionId, DUMMY_COLLECTION_DATA.contentType, DUMMY_COLLECTION_DATA.itemsPerRow, DUMMY_COLLECTION_DATA.collectionPosition, DUMMY_COLLECTION_DATA.totalNumberOfItems, nil, a2.actionType, a2.actionParams, DUMMY_COLLECTION_DATA.startRowNumber)
end