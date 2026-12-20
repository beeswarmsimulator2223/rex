-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Utils.getWidgetAttributionFields
-- Decompile time: 1.06 ms

local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent

require(Parent.AvatarExperienceCommon)
require(AvatarExperienceAnalytics.Generated.UnifiedEventTypes)

return function(a1) -- Line: 13
    if a1 ~= nil and a1.widgetType ~= nil then
        return {
            widgetId = a1.widgetId,
            widgetType = a1.widgetType,
            widgetItemIds = if not a1.widgetItemIds then nil else table.concat(a1.widgetItemIds, ","),
            requestId = a1.requestId,
            uiTreatmentType = a1.uiTreatmentType,
        }
    end

    return nil
end