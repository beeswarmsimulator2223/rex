-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Utils.getUnifiedLoggingSurface
-- Decompile time: 1.65 ms

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)

require(Parent.UnifiedEventEnums)

local AvatarScreenProperties = AvatarExperienceNavigation.AvatarRoute.AvatarScreenProperties
local UnifiedLoggingSurface = AvatarExperienceNavigation.Enums.UnifiedLoggingSurface
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlags.FFlagAXUnifiedEventStrictPayloads

return function(a1)
    -- Line: 15
    -- upvalues: AvatarScreenProperties (val), FFlagAXUnifiedEventStrictPayloads (val), UnifiedLoggingSurface (val)
    local v1 = if not a1 then
        nil
    else
        if not a1.opaque then nil else AvatarScreenProperties[a1.opaque.name]
    local v2 = if not v1 then
        nil
    else
        if not v1.analyticsData then nil else v1.analyticsData.unifiedLoggingSurface

    if not v2 then
        if FFlagAXUnifiedEventStrictPayloads then
            return UnifiedLoggingSurface.UNDEFINED_SURFACE
        end

        v2 = nil
    end

    return v2
end