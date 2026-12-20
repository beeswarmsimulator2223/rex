-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Analytics.InExperienceShopUnifiedImpressionsReporter
-- Decompile time: 3.01 ms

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

return function(a1)
    -- Line: 18
    -- upvalues: getShopUnifiedLoggingSurface (val), FFlagAllowCustomUnifiedEventFilter (val)
    -- upvalues: InExperienceShopUnifiedEventFilter (val), FFlagAXUnifiedEventStrictPayloads (val)
    -- upvalues: UnifiedEventLogConstants (val), sendPassthroughUnifiedEventLogForInstance (val)
    -- upvalues: UnifiedEventLogEnums (val), sendUnifiedEventLogForInstance (val)
    -- types: a1: string
    return function(a1_2)
        -- Line: 19
        -- upvalues: getShopUnifiedLoggingSurface (upval), a1 (val), FFlagAllowCustomUnifiedEventFilter (upval)
        -- upvalues: InExperienceShopUnifiedEventFilter (upval), FFlagAXUnifiedEventStrictPayloads (upval)
        -- upvalues: UnifiedEventLogConstants (upval), sendPassthroughUnifiedEventLogForInstance (upval)
        -- upvalues: UnifiedEventLogEnums (upval), sendUnifiedEventLogForInstance (upval)
        -- types: a1_2: table
        local visibleInstance = a1_2.visibleInstance
        local v1 = getShopUnifiedLoggingSurface(a1)
        local filter = if not FFlagAllowCustomUnifiedEventFilter then
            nil
        else
            InExperienceShopUnifiedEventFilter.filter

        if not FFlagAXUnifiedEventStrictPayloads then
            sendUnifiedEventLogForInstance(
                visibleInstance,
                {
                    action = UnifiedEventLogEnums.MarketplaceUnifiedAction.ITEM_IMPRESSION,
                    surface = v1,
                },
                {includeScreenSize = true, includeElementSizeAndPosition = true, filter = filter}
            )
            return
        end

        local ATTRIBUTE_PREFIX = UnifiedEventLogConstants.ATTRIBUTE_PREFIX
        local Attributes = visibleInstance:GetAttributes()

        sendPassthroughUnifiedEventLogForInstance(
            visibleInstance,
            {
                action = UnifiedEventLogEnums.MarketplaceUnifiedAction.ITEM_IMPRESSION,
                surface = v1,
                itemId = Attributes[ATTRIBUTE_PREFIX .. UnifiedEventLogConstants.FIELD_ITEM_ID],
                itemType = Attributes[ATTRIBUTE_PREFIX .. UnifiedEventLogConstants.FIELD_ITEM_TYPE],
                gridPositionRow = Attributes[ATTRIBUTE_PREFIX .. UnifiedEventLogConstants.FIELD_GRID_POSITION_ROW],
                gridPositionColumn = Attributes[ATTRIBUTE_PREFIX .. UnifiedEventLogConstants.FIELD_GRID_POSITION_COLUMN],
            },
            {includeScreenSize = true, includeElementSizeAndPosition = true, filter = filter}
        )
    end
end