-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Impressions.SduiEdpStoreImpressionsHandler
-- Decompile time: 2.49 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local EdpStoreAnalytics = require(Parent.EdpStoreAnalytics)
local EdpStoreAnalyticsLogger = EdpStoreAnalytics.EdpStoreAnalyticsLogger
local StoreEnums = EdpStoreAnalytics.Constants.StoreEnums
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiLogger = SduiCoreSystem.SduiLogger
local findAnalyticsFieldInAncestors = SduiCoreSystem.findAnalyticsFieldInAncestors
local u22 = require(Parent.AvatarExperienceAnalytics).getSduiMarketplaceItemImpressionsHandler()

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 28
    -- upvalues: u22 (val), findAnalyticsFieldInAncestors (val), SduiLogger (val), SduiErrors (val)
    -- upvalues: EdpStoreAnalyticsLogger (val), StoreEnums (val)
    -- types: a2: table, a3: table, a5: number?, a6: string?
    if u22(a1, a2, a3, a4, a5, a6) == 0 then
        return
    end

    local v1 = {analyticsData = a4}
    local v2 = findAnalyticsFieldInAncestors("itemType", v1)
    local v3 = findAnalyticsFieldInAncestors("edpLocationType", v1)
    local v4 = findAnalyticsFieldInAncestors("universeId", v1)
    local v5 = if v4 == nil then nil else tonumber(v4)

    if not v2 then
        SduiLogger.reportError(
            SduiErrors.SduiErrorType.FailedToLogExperienceStoreImpressions,
            {
                name = "SduiEdpStoreImpressionsHandler",
                message = "Missing itemType on collectionAnalyticsData",
            },
            a1.appPage
        )
        return
    end

    for i, j in a2 do
        if a3[j] ~= nil then
            EdpStoreAnalyticsLogger.logImpression({
                actionType = StoreEnums.ActionType.Impression,
                productType = v2,
                locationType = v3,
                universeId = v5,
                layoutOrder = (a5 or 0) + j,
            })
        end
    end

    EdpStoreAnalyticsLogger.logExperienceStoreExposure()
end