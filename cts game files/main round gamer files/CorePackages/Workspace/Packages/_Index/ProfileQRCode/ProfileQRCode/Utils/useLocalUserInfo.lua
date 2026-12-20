-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Utils.useLocalUserInfo
-- Decompile time: 0.68 ms

local Parent = (script:FindFirstAncestor("ProfileQRCode")).Parent
local UserProfiles = require(Parent.UserProfiles)

return function(a1) -- Line: 5; upvalues: UserProfiles (val); types: a1: string
    local v1 = UserProfiles.Hooks.useUserProfilesFetch({
        userIds = {a1},
        query = UserProfiles.Queries.userProfilesDisplayNameAndUsernameByUserIds,
    })

    if not v1.data then
        return {displayName = "", username = ""}
    end

    return {
        displayName = UserProfiles.Selectors.getDisplayNameFromId(v1.data, a1) or "",
        username = UserProfiles.Selectors.getUsernameFromId(v1.data, a1) or "",
    }
end