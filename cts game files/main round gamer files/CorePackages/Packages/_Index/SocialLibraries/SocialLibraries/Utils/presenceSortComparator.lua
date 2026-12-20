-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Utils.presenceSortComparator
-- Decompile time: 0.68 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local UserModel = require(SocialLibraries.dependencies).UserModel
local u9 = {
    [UserModel.PresenceType.IN_GAME] = 3,
    [UserModel.PresenceType.ONLINE] = 2,
    [UserModel.PresenceType.IN_STUDIO] = 1,
    [UserModel.PresenceType.OFFLINE] = 0,
}

return function(a1, a2) -- Line: 13; upvalues: u9 (val)
    local v1 = a1 or {}
    local v2 = a2 or {}
    local presence_2 = v1.presence
    local presence = v2.presence

    if presence_2 and presence and u9[presence_2] ~= u9[presence] then
        local v3 = u9[presence_2]
        return u9[presence] < v3
    end

    return v1.displayName < v2.displayName
end