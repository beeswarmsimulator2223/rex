-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.sendUnifiedEventForDeferredAction
-- Decompile time: 11.15 ms

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent
local CollectionService = game:GetService("CollectionService")
local Cryo = require(Parent.Cryo)
local UnifiedEventLogConstants = require(script.Parent.UnifiedEventLogConstants)
local UnifiedEventLogEnums = require(script.Parent.UnifiedEventLogEnums)
local UnifiedEventLoggingUtils = require(AvatarExperienceAnalytics.Utils.UnifiedEventLoggingUtils)
local sendUnifiedEventLog = require(script.Parent.sendUnifiedEventLog)
local sendUnifiedEventLogForInstance = require(script.Parent.sendUnifiedEventLogForInstance)
local mapAnalyticsMetadataFields = require(AvatarExperienceAnalytics.Utils.mapAnalyticsMetadataFields)

require(script.Parent.Generated.UnifiedEventTypes)

local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local UnifiedSelectionListStore = require(script.Parent.Store.UnifiedSelectionListStore)
local LastDeferredSingleItemStore = require(script.Parent.Store.LastDeferredSingleItemStore)
local FFlagAXMISEnableMultiShoppingUnifiedEvents = AvatarExperienceFlags.FFlagAXMISEnableMultiShoppingUnifiedEvents
local FFlagAXFixSingleItemPurchaseWidgetLogging = AvatarExperienceFlags.FFlagAXFixSingleItemPurchaseWidgetLogging
local FFlagAXFixUnifiedPurchaseFieldLanding = AvatarExperienceFlags.FFlagAXFixUnifiedPurchaseFieldLanding
local FFlagAXFixDeferredItemIdTypeMatch = AvatarExperienceFlags.FFlagAXFixDeferredItemIdTypeMatch
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlags.FFlagAXUnifiedEventStrictPayloads

local function fillUnsetFields(a1, a2) -- Line: 26; upvalues: Cryo (val); types: a1: table, a2: table?
    return Cryo.Dictionary.join(
        a2 or {},
        a1
    )
end

local function getUnsetInstanceFields(a1, a2)
    -- Line: 33
    -- upvalues: UnifiedEventLogConstants (val)
    -- types: a1: userdata, a2: table?
    local v1 = {}

    if a2 then
        for i, j in a2 do
            v1[i] = j
        end
    end

    for k in v1 do
        if a1:GetAttribute(UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. k) ~= nil then
            v1[k] = nil
        end
    end

    return v1
end

return function(a1, a2)
    -- Line: 51
    -- upvalues: FFlagAXFixUnifiedPurchaseFieldLanding (val), mapAnalyticsMetadataFields (val)
    -- upvalues: FFlagAXMISEnableMultiShoppingUnifiedEvents (val), UnifiedSelectionListStore (val)
    -- upvalues: UnifiedEventLogConstants (val), FFlagAXFixDeferredItemIdTypeMatch (val)
    -- upvalues: FFlagAXFixSingleItemPurchaseWidgetLogging (val), UnifiedEventLogEnums (val)
    -- upvalues: LastDeferredSingleItemStore (val), UnifiedEventLoggingUtils (val), Cryo (val)
    -- upvalues: sendUnifiedEventLog (val), FFlagAXUnifiedEventStrictPayloads (val), CollectionService (val)
    -- upvalues: sendUnifiedEventLogForInstance (val), getUnsetInstanceFields (val)
    local v1, v2

    if FFlagAXFixUnifiedPurchaseFieldLanding then
        a1 = mapAnalyticsMetadataFields(a1)
    end

    if not FFlagAXMISEnableMultiShoppingUnifiedEvents then
        local Tagged = CollectionService:GetTagged(UnifiedEventLogConstants.LAST_ACTIVATED_TAG_NAME)

        if #Tagged > 0 then
            local v3
            v1 = nil
            v2 = nil

            for i, j in Tagged, v1, v2 do
                v3 = if not FFlagAXUnifiedEventStrictPayloads then
                    a1
                else
                    Cryo.Dictionary.join(getUnsetInstanceFields(j, a2), a1)
                sendUnifiedEventLogForInstance(
                    j,
                    v3,
                    {includeScreenSize = true, includeElementSizeAndPosition = true}
                )
            end

            return
        end

        sendUnifiedEventLog(
            if not FFlagAXUnifiedEventStrictPayloads then
                a1
            else
                Cryo.Dictionary.join(
                    a2 or {},
                    a1
                )
        )

        return
    end

    local v4 = UnifiedSelectionListStore.getSelectionList()
    local v5 = UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "itemId"
    v1 = UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "itemType"
    v2 = nil
    local v6 = nil
    local v7 = nil
    local v8 = a2

    for k, n in v4, v6, v7 do
        if (if not FFlagAXFixDeferredItemIdTypeMatch then
                n[v5] == a1.itemId
            else
                (tostring(n[v5])) == tostring(a1.itemId))
            and (tostring(n[v1])) == tostring(a1.itemType) then
            v2 = n
            break
        end
    end

    if FFlagAXFixSingleItemPurchaseWidgetLogging and v2 == nil then
        if a1.action == UnifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_SUCCESS then
            v6 = LastDeferredSingleItemStore.getSnapshot()
            LastDeferredSingleItemStore.clearSnapshot()

            if v6 then
                local v9 = Cryo.Dictionary.join(UnifiedEventLoggingUtils.getFieldsToSendFromInstanceAttributes(v6), a1)
                sendUnifiedEventLog(
                    if not FFlagAXUnifiedEventStrictPayloads then
                        v9
                    else
                        Cryo.Dictionary.join(
                            v8 or {},
                            v9
                        )
                )

                return
            end
        end

        sendUnifiedEventLog(
            if not FFlagAXUnifiedEventStrictPayloads then
                a1
            else
                Cryo.Dictionary.join(
                    v8 or {},
                    a1
                )
        )

        return
    end

    v6 = Cryo.Dictionary.join(UnifiedEventLoggingUtils.getFieldsToSendFromInstanceAttributes(v2), a1)
    sendUnifiedEventLog(
        if not FFlagAXUnifiedEventStrictPayloads then
            v6
        else
            Cryo.Dictionary.join(
                v8 or {},
                v6
            )
    )
end