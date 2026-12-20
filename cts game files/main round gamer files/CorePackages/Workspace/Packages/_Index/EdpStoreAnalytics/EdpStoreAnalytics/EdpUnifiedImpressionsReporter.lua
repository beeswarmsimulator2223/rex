-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EdpStoreAnalytics.EdpStoreAnalytics.EdpUnifiedImpressionsReporter
-- Decompile time: 1.02 ms

local EdpStoreAnalytics = script:FindFirstAncestor("EdpStoreAnalytics")
local Parent = EdpStoreAnalytics.Parent
local Cryo = require(Parent.Cryo)
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local UnifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local sendUnifiedEventLogForInstance = AvatarExperienceAnalytics.sendUnifiedEventLogForInstance
local Constants = require(EdpStoreAnalytics.Constants)

return function(a1)
    -- Line: 14
    -- upvalues: sendUnifiedEventLogForInstance (val), Cryo (val), UnifiedEventLogEnums (val), Constants (val)
    -- upvalues: UnifiedLoggingSurface (val)
    -- types: a1: string
    return function(a1_2)
        -- Line: 17
        -- upvalues: sendUnifiedEventLogForInstance (upval), Cryo (upval), UnifiedEventLogEnums (upval), a1 (val)
        -- upvalues: Constants (upval), UnifiedLoggingSurface (upval)
        -- types: a1_2: table
        local visibleInstance = a1_2.visibleInstance
        local v1 = sendUnifiedEventLogForInstance
        local join = Cryo.Dictionary.join
        local v2 = {action = UnifiedEventLogEnums.MarketplaceUnifiedAction.ITEM_IMPRESSION}
        local EDP_PREVIEW = if a1 ~= Constants.StoreEnums.LocationType.Edp then
            UnifiedLoggingSurface.EDP_STORE
        else
            UnifiedLoggingSurface.EDP_PREVIEW
        v2.surface = EDP_PREVIEW

        v1(
            visibleInstance,
            join(
                visibleInstance:GetAttributes() or {},
                v2
            ),
            {includeScreenSize = true, includeElementSizeAndPosition = true}
        )
    end
end