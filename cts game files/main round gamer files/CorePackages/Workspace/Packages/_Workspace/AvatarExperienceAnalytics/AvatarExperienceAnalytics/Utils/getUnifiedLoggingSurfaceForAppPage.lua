-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Utils.getUnifiedLoggingSurfaceForAppPage
-- Decompile time: 1.00 ms

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)

require(Parent.RobloxAppEnums)
require(Parent.UnifiedEventEnums)

local AvatarScreenProperties = AvatarExperienceNavigation.AvatarRoute.AvatarScreenProperties

return function(a1) -- Line: 25; upvalues: AvatarScreenProperties (val)
    if typeof(a1) == "string" and a1 ~= "" then
        local v1 = AvatarScreenProperties[a1]

        if v1 and v1.analyticsData then
            return v1.analyticsData.unifiedLoggingSurface
        end

        return nil
    end

    return nil
end