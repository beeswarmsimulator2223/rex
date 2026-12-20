-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.resolveClickSurface
-- Decompile time: 1.92 ms

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local UnifiedEventLogConstants = require(script.Parent.UnifiedEventLogConstants)
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)

require(Parent.UnifiedEventEnums)

local AvatarScreenProperties = AvatarExperienceNavigation.AvatarRoute.AvatarScreenProperties

return function(a1, a2)
    -- Line: 12
    -- upvalues: UnifiedEventLogConstants (val), AvatarScreenProperties (val)
    -- types: a1: userdata
    if a1:GetAttribute(UnifiedEventLogConstants.ATTRIBUTE_PREFIX .. "surface") ~= nil then
        return nil
    end

    if a2 and a2.current and a2.opaque then
        local v1 = AvatarScreenProperties[a2.opaque.name]

        if v1 and v1.analyticsData then
            return v1.analyticsData.unifiedLoggingSurface
        end

        return nil
    end

    return nil
end