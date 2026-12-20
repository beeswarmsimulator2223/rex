-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceNavigation.AvatarExperienceNavigation.AvatarRoute.getActiveAvatarScreen
-- Decompile time: 1.21 ms

local AvatarExperienceNavigation = script:FindFirstAncestor("AvatarExperienceNavigation")
local AvatarScreenProperties = require(AvatarExperienceNavigation.AvatarRoute.AvatarScreenProperties)

return function(a1) -- Line: 15; upvalues: AvatarScreenProperties (val)
    local v1

    if not a1 then
        return nil
    end

    local v2 = a1

    while v2 do
        if not v2.routes then
            break
        end

        v1 = v2.routes[v2.index]

        if v1 == nil or not AvatarScreenProperties[v1.routeName] then
            break
        end

        v2 = v1
    end

    return v2
end