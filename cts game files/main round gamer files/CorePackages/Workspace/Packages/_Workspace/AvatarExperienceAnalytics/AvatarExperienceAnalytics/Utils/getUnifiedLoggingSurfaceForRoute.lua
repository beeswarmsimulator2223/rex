-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.Utils.getUnifiedLoggingSurfaceForRoute
-- Decompile time: 2.16 ms

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)

require(Parent.UnifiedEventEnums)

local AvatarScreenProperties = AvatarExperienceNavigation.AvatarRoute.AvatarScreenProperties
local UnifiedLoggingSurface = AvatarExperienceNavigation.Enums.UnifiedLoggingSurface
local getUnifiedLoggingSurface = require(script.Parent.getUnifiedLoggingSurface)
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlags.FFlagAXUnifiedEventStrictPayloads

return function(a1)
    -- Line: 35
    -- upvalues: FFlagAXUnifiedEventStrictPayloads (val), UnifiedLoggingSurface (val), AvatarScreenProperties (val)
    -- upvalues: getUnifiedLoggingSurface (val)
    if a1 == nil then
        if FFlagAXUnifiedEventStrictPayloads then
            return UnifiedLoggingSurface.UNDEFINED_SURFACE
        end

        return nil
    end

    local name = if not a1.current then nil else a1.current.name
    local v1 = if not name then nil else AvatarScreenProperties[name]
    local unifiedLoggingSurface = if not v1 then
        nil
    else
        if not v1.analyticsData then nil else v1.analyticsData.unifiedLoggingSurface

    if v1 and v1.isTransparent and unifiedLoggingSurface ~= nil then
        return unifiedLoggingSurface
    end

    if not FFlagAXUnifiedEventStrictPayloads then
        return getUnifiedLoggingSurface(a1) or unifiedLoggingSurface
    end

    local v2 = getUnifiedLoggingSurface(a1)

    if v2 ~= UnifiedLoggingSurface.UNDEFINED_SURFACE then
        return v2
    end

    if unifiedLoggingSurface ~= nil then
        return unifiedLoggingSurface
    end

    return UnifiedLoggingSurface.UNDEFINED_SURFACE
end