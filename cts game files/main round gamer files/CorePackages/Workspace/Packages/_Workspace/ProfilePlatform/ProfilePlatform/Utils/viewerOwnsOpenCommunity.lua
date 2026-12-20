-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Utils.viewerOwnsOpenCommunity
-- Decompile time: 1.29 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Enums = require(ProfilePlatform.Common.Enums)

return function(a1, a2) -- Line: 8; upvalues: Enums (val); types: a1: table, a2: string
    local components = a1.components

    if components == nil then
        return false
    end

    local v1 = components[Enums.Components.CommunityProfileHeader]
    local ownerUserId = if type(v1) ~= "table" then nil else v1.ownerUserId

    if type(ownerUserId) == "number" and tostring(ownerUserId) == a2 then
        local v2 = false

        if components[Enums.Components.CommunityLocked] == nil then
            v2 = components[Enums.Components.CommunityDeactivated] == nil
        end

        return v2
    end

    return false
end