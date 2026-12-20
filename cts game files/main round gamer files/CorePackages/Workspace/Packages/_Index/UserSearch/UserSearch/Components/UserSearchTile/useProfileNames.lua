-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Components.UserSearchTile.useProfileNames
-- Decompile time: 1.02 ms

local Parent = (script:FindFirstAncestor("UserSearch")).Parent
local UserProfiles = require(Parent.UserProfiles)

return function(a1) -- Line: 15; upvalues: UserProfiles (val); types: a1: table
    local v1 = UserProfiles.Hooks.useUserProfilesFetch({
        userIds = {a1.userId},
        query = UserProfiles.Queries.userProfilesCombinedNameAndUsernameByUserIds,
    })
    local v2 = if not v1.data then
        nil
    else
        UserProfiles.Selectors.getUsernameFromId(v1.data, a1.userId)

    return {
        username = if not v2 then nil else UserProfiles.Formatters.formatUsername(v2),
        combinedName = if not v1.data then
            nil
        else
            UserProfiles.Selectors.getCombinedNameFromId(v1.data, a1.userId),
    }
end