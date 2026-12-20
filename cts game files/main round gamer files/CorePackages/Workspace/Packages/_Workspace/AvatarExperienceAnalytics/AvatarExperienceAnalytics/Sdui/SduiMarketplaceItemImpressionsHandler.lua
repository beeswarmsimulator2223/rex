-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Sdui.SduiMarketplaceItemImpressionsHandler
-- Decompile time: 20.67 ms

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent
local AXUnifiedEventFilter = require(AvatarExperienceAnalytics.AXUnifiedEventFilter)
local UnifiedEventLogEnums = require(AvatarExperienceAnalytics.UnifiedEventLogEnums)

require(AvatarExperienceAnalytics.Generated.UnifiedEventTypes)

local sendUnifiedEventLog = require(AvatarExperienceAnalytics.sendUnifiedEventLog)
local send = require(AvatarExperienceAnalytics.sendPassthroughUnifiedEventLog).send
local UnifiedEventLoggingUtils = require(AvatarExperienceAnalytics.Utils.UnifiedEventLoggingUtils)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXUnifiedEventCounters = AvatarExperienceFlags.FFlagAXUnifiedEventCounters
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlags.FFlagAXUnifiedEventStrictPayloads
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local DiscoveryTabCategory = require(Parent.AvatarExperienceNavigation).Enums.DiscoveryTabCategory
local AppPage = require(Parent.RobloxAppEnums).AppPage
local FFlagAppIaHomeCampaignSubTab = require(Parent.SharedFlags).FFlagAppIaHomeCampaignSubTab
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrors = SduiCoreSystem.SduiErrors
local SduiLogger = SduiCoreSystem.SduiLogger
local findAnalyticsFieldInAncestors = SduiCoreSystem.findAnalyticsFieldInAncestors
local findCollectionItemInstances = require(script.Parent.findCollectionItemInstances)
local u61 = {}
local MarketplaceUnifiedAction = UnifiedEventLogEnums.MarketplaceUnifiedAction
local MarketplaceUnifiedItemType = UnifiedEventLogEnums.MarketplaceUnifiedItemType

local function gridPosition(a1, a2) -- Line: 36; types: a1: number, a2: number?
    if a2 and not (a2 <= 0) then
        return (math.ceil(a1 / a2)), (a1 - 1) % a2 + 1
    end

    return 1, a1
end

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 54
    -- upvalues: u61 (val), SduiLogger (val), SduiErrors (val), findAnalyticsFieldInAncestors (val)
    -- upvalues: UnifiedLoggingSurface (val), MarketplaceUnifiedItemType (val), FFlagAppIaHomeCampaignSubTab (val)
    -- upvalues: AppPage (val), DiscoveryTabCategory (val), findCollectionItemInstances (val)
    -- upvalues: FFlagAXUnifiedEventStrictPayloads (val), UnifiedEventLoggingUtils (val), MarketplaceUnifiedAction (val)
    -- upvalues: FFlagAXUnifiedEventCounters (val), AXUnifiedEventFilter (val), send (val), sendUnifiedEventLog (val)
    -- types: a2: table, a3: table, a5: number?, a6: string?
    if #a2 ~= 0 then
        local v1 = a3 or u61

        if #v1 ~= 0 then
            local v2, v3, v4, v5, v6, v7, v8, v9, v10
            local v11 = {analyticsData = a4}
            v1 = findAnalyticsFieldInAncestors("surface", v11)
            local v12 = findAnalyticsFieldInAncestors("itemType", v11)
            local v13 = findAnalyticsFieldInAncestors("universeId", v11)
            local v14 = findAnalyticsFieldInAncestors("itemsPerRow", v11)
            local v15 = if v13 == nil then nil else tonumber(v13)
            local v16 = if v14 == nil then nil else tonumber(v14)
            local v17 = if v1 == nil then nil else UnifiedLoggingSurface[v1]
            local v18 = if v12 == nil then nil else MarketplaceUnifiedItemType[v12]

            if not v17 then
                SduiLogger.reportError(
                    SduiErrors.SduiErrorType.FailedToLogMarketplaceItemImpressions,
                    {
                        name = "SduiMarketplaceItemImpressionsHandler",
                        message = ("Missing or unknown surface on analytics data: %*"):format((tostring(v1))),
                    },
                    a1.appPage
                )
                return 0
            end

            if not v18 then
                SduiLogger.reportError(
                    SduiErrors.SduiErrorType.FailedToLogMarketplaceItemImpressions,
                    {
                        name = "SduiMarketplaceItemImpressionsHandler",
                        message = ("Missing or unknown itemType on analytics data: %*"):format((tostring(v12))),
                    },
                    a1.appPage
                )
                return 0
            end

            local CAMPAIGN = if not FFlagAppIaHomeCampaignSubTab then
                nil
            else
                if a1.appPage ~= AppPage.Campaign then nil else DiscoveryTabCategory.CAMPAIGN
            local v19 = findCollectionItemInstances(a6)
            local v20 = 0
            local v21 = nil
            local v22 = nil

            for i, j in a2, v21, v22 do
                v2 = a3[j]

                if v2 ~= nil then
                    v3 = (a5 or 0) + j

                    if not v16 then
                        v4 = 1
                        v5 = v3
                    elseif not (v16 <= 0) then
                        v4 = (math.ceil(v3 / v16))
                        v5 = (v3 - 1) % v16 + 1
                    else
                        v4 = 1
                        v5 = v3
                    end

                    if not FFlagAXUnifiedEventStrictPayloads then
                        v6 = {action = MarketplaceUnifiedAction.ITEM_IMPRESSION, surface = v17}
                        v6.category = if not FFlagAppIaHomeCampaignSubTab then nil else CAMPAIGN
                        v6.itemType = v18
                        v6.itemId = v2.id
                        v6.universeId = v15
                        v6.gridPositionRow = v4
                        v6.gridPositionColumn = v5
                        v7 = v19[j]

                        if v7 then
                            for k, n in (UnifiedEventLoggingUtils.getScreenSize(v7)) do
                                v6[k] = n
                            end

                            for m, i5 in (UnifiedEventLoggingUtils.getElementSizeAndPosition(v7)) do
                                v6[m] = i5
                            end
                        end

                        v8 = nil

                        if not FFlagAXUnifiedEventCounters then
                            AXUnifiedEventFilter.filter(v6)
                        else
                            v8 = AXUnifiedEventFilter.filter(v6)
                        end

                        sendUnifiedEventLog(
                            v6,
                            nil,
                            if not FFlagAXUnifiedEventCounters then nil else {filterPassed = v8}
                        )
                    else
                        v6 = v19[j]
                        v7 = if not v6 then nil else UnifiedEventLoggingUtils.getScreenSize(v6)
                        v8 = if not v6 then
                            nil
                        else
                            UnifiedEventLoggingUtils.getElementSizeAndPosition(v6)
                        v9 = {
                            action = MarketplaceUnifiedAction.ITEM_IMPRESSION,
                            surface = v17,
                            category = if not FFlagAppIaHomeCampaignSubTab then nil else CAMPAIGN,
                            itemType = v18,
                            itemId = v2.id,
                            universeId = v15,
                            gridPositionRow = v4,
                            gridPositionColumn = v5,
                            screenSizeWidth = if not v7 then nil else v7.screenSizeWidth,
                            screenSizeHeight = if not v7 then nil else v7.screenSizeHeight,
                            elementSizeWidth = if not v8 then nil else v8.elementSizeWidth,
                            elementSizeHeight = if not v8 then nil else v8.elementSizeHeight,
                            elementCoordinatesX = if not v8 then nil else v8.elementCoordinatesX,
                            elementCoordinatesY = if not v8 then nil else v8.elementCoordinatesY,
                            elementRelativePositionX = if not v8 then nil else v8.elementRelativePositionX,
                            elementRelativePositionY = if not v8 then nil else v8.elementRelativePositionY,
                        }
                        v10 = nil

                        if not FFlagAXUnifiedEventCounters then
                            AXUnifiedEventFilter.filter(v9)
                        else
                            v10 = AXUnifiedEventFilter.filter(v9)
                        end

                        send(
                            v9,
                            nil,
                            if not FFlagAXUnifiedEventCounters then nil else {filterPassed = v10}
                        )
                    end

                    v20 = v20 + 1
                end
            end

            if v20 == 0 then
                SduiLogger.reportError(
                    SduiErrors.SduiErrorType.FailedToLogMarketplaceItemImpressions,
                    {
                        name = "SduiMarketplaceItemImpressionsHandler",
                        message = "No valid items found for impression indexes",
                    },
                    a1.appPage
                )
            end

            return v20
        end
    end

    SduiLogger.reportError(
        SduiErrors.SduiErrorType.FailedToLogMarketplaceItemImpressions,
        {
            name = "SduiMarketplaceItemImpressionsHandler",
            message = ("No entries to log: impressionIndexes=%*, itemAnalyticsDatas=%*"):format(#a2, #(a3 or u61)),
        },
        a1.appPage
    )

    return 0
end