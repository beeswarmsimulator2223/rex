-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Analytics.sendRobuxBuyClickUnifiedEvent
-- Decompile time: 2.16 ms

local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local UnifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local sendUnifiedEventLogForInstance = AvatarExperienceAnalytics.sendUnifiedEventLogForInstance
local FFlagAllowCustomUnifiedEventFilter = AvatarExperienceAnalytics.Flags.FFlagAllowCustomUnifiedEventFilter
local UnifiedEventLogConstants = AvatarExperienceAnalytics.UnifiedEventLogConstants
local sendPassthroughUnifiedEventLogForInstance = AvatarExperienceAnalytics.sendPassthroughUnifiedEventLogForInstance
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceAnalytics.Flags.FFlagAXUnifiedEventStrictPayloads
local InExperienceShopUnifiedEventFilter = require(script.Parent.InExperienceShopUnifiedEventFilter)
local getShopUnifiedLoggingSurface = require(script.Parent.getShopUnifiedLoggingSurface)

return function(a1, a2)
    -- Line: 20
    -- upvalues: getShopUnifiedLoggingSurface (val), FFlagAllowCustomUnifiedEventFilter (val)
    -- upvalues: InExperienceShopUnifiedEventFilter (val), FFlagAXUnifiedEventStrictPayloads (val)
    -- upvalues: UnifiedEventLogConstants (val), sendPassthroughUnifiedEventLogForInstance (val)
    -- upvalues: UnifiedEventLogEnums (val), sendUnifiedEventLogForInstance (val)
    -- types: a1: userdata, a2: string?
    local v1 = getShopUnifiedLoggingSurface(a2)
    local filter = if not FFlagAllowCustomUnifiedEventFilter then
        nil
    else
        InExperienceShopUnifiedEventFilter.filter

    if not FFlagAXUnifiedEventStrictPayloads then
        sendUnifiedEventLogForInstance(
            a1,
            {
                action = UnifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_ATTEMPT,
                surface = v1,
            },
            {includeScreenSize = true, includeElementSizeAndPosition = true, filter = filter}
        )
        return
    end

    local ATTRIBUTE_PREFIX = UnifiedEventLogConstants.ATTRIBUTE_PREFIX
    local Attributes = a1:GetAttributes()

    sendPassthroughUnifiedEventLogForInstance(
        a1,
        {
            action = UnifiedEventLogEnums.MarketplaceUnifiedAction.PURCHASE_ATTEMPT,
            surface = v1,
            itemId = Attributes[ATTRIBUTE_PREFIX .. UnifiedEventLogConstants.FIELD_ITEM_ID],
            itemType = Attributes[ATTRIBUTE_PREFIX .. UnifiedEventLogConstants.FIELD_ITEM_TYPE],
        },
        {includeScreenSize = true, includeElementSizeAndPosition = true, filter = filter}
    )
end