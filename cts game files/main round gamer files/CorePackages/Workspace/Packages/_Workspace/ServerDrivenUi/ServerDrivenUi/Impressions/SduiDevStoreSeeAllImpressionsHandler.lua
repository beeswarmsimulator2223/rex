-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Impressions.SduiDevStoreSeeAllImpressionsHandler
-- Decompile time: 4.45 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local EdpStoreAnalytics = require(Parent.EdpStoreAnalytics)
local EdpStoreAnalyticsLogger = EdpStoreAnalytics.EdpStoreAnalyticsLogger
local StoreEnums = EdpStoreAnalytics.Constants.StoreEnums
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local UnifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiLogger = SduiCoreSystem.SduiLogger
local findAnalyticsFieldInAncestors = SduiCoreSystem.findAnalyticsFieldInAncestors
local getSduiClientPageScope = SduiCoreSystem.getSduiClientPageScope
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local u28 = AvatarExperienceAnalytics.getSduiMarketplaceItemImpressionsHandler()
local MarketplaceUnifiedItemType = UnifiedEventLogEnums.MarketplaceUnifiedItemType
local u33 = setmetatable(
    {},
    {__mode = "k"}
)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 45
    -- upvalues: findAnalyticsFieldInAncestors (val), MarketplaceUnifiedItemType (val), u28 (val), SduiLogger (val)
    -- upvalues: SduiErrors (val), FFlagSduiErrorPaths (val), getSduiClientPageScope (val), u33 (val)
    -- upvalues: EdpStoreAnalyticsLogger (val), StoreEnums (val)
    -- types: a2: table, a3: table, a5: number?, a6: string?
    if #a2 == 0 then
        return
    end

    local v1 = {analyticsData = a4}
    local v2 = findAnalyticsFieldInAncestors("itemType", v1)

    if if v2 == nil then nil else MarketplaceUnifiedItemType[v2] then
        u28(a1, a2, a3, a4, a5, a6)
    end

    local v3 = findAnalyticsFieldInAncestors("experienceStoreProductType", v1)

    if not v3 then
        SduiLogger.reportError(
            SduiErrors.SduiErrorType.FailedToLogExperienceStoreImpressions,
            {
                name = "SduiDevStoreSeeAllImpressionsHandler",
                message = "Missing experienceStoreProductType on collectionAnalyticsData",
            },
            a1.appPage
        )
        return
    end

    local v4 = tostring(v3)
    local v5 = if not FFlagSduiErrorPaths then
        nil
    else
        if not a1.configKey then nil else getSduiClientPageScope(a1.configKey)
    local devStoreSectionsFired = if not v5 then u33[a1] else v5.get("devStoreSectionsFired")

    if not devStoreSectionsFired then
        devStoreSectionsFired = {}

        if not v5 then
            u33[a1] = devStoreSectionsFired
        else
            v5.set("devStoreSectionsFired", devStoreSectionsFired)
        end
    end

    if devStoreSectionsFired[v4] then
        return
    end

    devStoreSectionsFired[v4] = true
    local v6 = findAnalyticsFieldInAncestors("edpLocationType", v1)
    local v7 = findAnalyticsFieldInAncestors("universeId", v1)

    EdpStoreAnalyticsLogger.logImpression({
        layoutOrder = 1,
        actionType = StoreEnums.ActionType.Impression,
        productType = v3,
        locationType = v6,
        universeId = if v7 == nil then nil else tonumber((tostring(v7))),
    })

    EdpStoreAnalyticsLogger.logExperienceStoreExposure()
end