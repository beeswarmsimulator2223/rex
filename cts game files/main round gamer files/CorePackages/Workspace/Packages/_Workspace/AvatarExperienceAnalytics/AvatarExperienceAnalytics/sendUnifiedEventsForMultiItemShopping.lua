-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.sendUnifiedEventsForMultiItemShopping
-- Decompile time: 5.77 ms

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent
local Cryo = require(Parent.Cryo)

require(Parent.UnifiedEventEnums)

local UnifiedEventLogConstants = require(script.Parent.UnifiedEventLogConstants)
local UnifiedEventLoggingUtils = require(AvatarExperienceAnalytics.Utils.UnifiedEventLoggingUtils)
local sendUnifiedEventLog = require(script.Parent.sendUnifiedEventLog)
local UnifiedSelectionListStore = require(script.Parent.Store.UnifiedSelectionListStore)
local reportAvatarEventCounterV1 = require(script.Parent.reportAvatarEventCounterV1)
local Constants = require(script.Parent.Constants)
local UnifiedEventLogEnums = require(AvatarExperienceAnalytics.UnifiedEventLogEnums)

require(script.Parent.Generated.UnifiedEventTypes)

local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXFixSearchPurchaseSurface = AvatarExperienceFlags.FFlagAXFixSearchPurchaseSurface
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlags.FFlagAXUnifiedEventStrictPayloads

return function(a1, a2, a3)
    -- Line: 19
    -- upvalues: UnifiedSelectionListStore (val), UnifiedEventLogConstants (val), UnifiedEventLoggingUtils (val)
    -- upvalues: Cryo (val), FFlagAXUnifiedEventStrictPayloads (val), FFlagAXFixSearchPurchaseSurface (val)
    -- upvalues: UnifiedEventLogEnums (val), reportAvatarEventCounterV1 (val), Constants (val)
    -- upvalues: sendUnifiedEventLog (val)
    -- types: a1: table, a3: table?
    local v1, v2, v3, v4, v5
    local v6 = UnifiedSelectionListStore.getSelectionList()
    local v7 = UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "itemId"
    local v8 = UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "itemType"
    local v9 = nil
    local v10 = nil

    for i, j in a1, v9, v10 do
        v2 = nil

        for k, n in v6 do
            if (tostring(n[v7])) == tostring(j.itemId)
                and (tostring(n[v8])) == tostring(j.itemType) then
                v2 = n
                break
            end
        end

        v3 = UnifiedEventLoggingUtils.getFieldsToSendFromInstanceAttributes(v2)
        v4 = Cryo.Dictionary.join(v3, j)
        v4 = Cryo.Dictionary.join(
            v4,
            {
                surface = if not FFlagAXUnifiedEventStrictPayloads then
                    if not FFlagAXFixSearchPurchaseSurface then
                        v1
                    else
                        if v4.surface == nil then v1 else v4.surface
                else
                    if not FFlagAXFixSearchPurchaseSurface then
                        if not FFlagAXFixSearchPurchaseSurface then
                            v1
                        else
                            if v4.surface == nil then v1 else v4.surface
                    else
                        if v3.surface == nil then
                            if not FFlagAXFixSearchPurchaseSurface then
                                v1
                            else
                                if v4.surface == nil then v1 else v4.surface
                        else
                            v3.surface,
            }
        )

        if FFlagAXUnifiedEventStrictPayloads then
            v4 = Cryo.Dictionary.join(
                (if not v5 then nil else v5[i]) or {},
                v4
            )
        end

        if v4.action == UnifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_SUCCESS then
            if v4.itemType == UnifiedEventLogEnums.MarketplaceUnifiedItemType.ASSET then
                reportAvatarEventCounterV1(Constants.AVATAR_EVENT_COUNTER_NAME.AXPurchaseAsset)
            elseif v4.itemType == UnifiedEventLogEnums.MarketplaceUnifiedItemType.BUNDLE then
                reportAvatarEventCounterV1(Constants.AVATAR_EVENT_COUNTER_NAME.AXPurchaseBundle)
            end
        end

        sendUnifiedEventLog(v4)
    end
end