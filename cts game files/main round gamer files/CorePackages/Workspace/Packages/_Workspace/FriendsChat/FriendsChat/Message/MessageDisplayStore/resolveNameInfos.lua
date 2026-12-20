-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Message.MessageDisplayStore.resolveNameInfos
-- Decompile time: 2.59 ms

local Parent = (script:FindFirstAncestor("FriendsChat")).Parent
local UserProfileStore = require(Parent.UserProfiles).Stores.UserProfileStore

require(script.Parent.NameInfo)

local function resolveProfileNameInfo(a1, a2) -- Line: 14
    if a1 ~= nil and a1.names ~= nil then
        local getCombinedName = a1.names.getCombinedName
        local getDisplayName = a1.names.getDisplayName
        local getUsername = a1.names.getUsername
        local v1 = if not getUsername then nil else getUsername(a2)
        local v2 = if not getCombinedName then nil else getCombinedName(a2)
        local v3 = if not getDisplayName then nil else getDisplayName(a2)

        return {
            name = if v2 == nil then
                if v3 == nil then v1 else if v3 == "" then v1 else v3
            else
                if v2 == "" then if v3 == nil then v1 else if v3 == "" then v1 else v3 else v2,
            username = v1,
        }
    end

    return {}
end

return function(a1, a2)
    -- Line: 42
    -- upvalues: UserProfileStore (val), resolveProfileNameInfo (val)
    -- types: a1: table
    local v1 = {}
    local v2 = {}
    local v3 = {}

    for i, j in a1 do
        if not v2[j] then
            v2[j] = true
            table.insert(v1, j)
            table.insert(v3, (tostring(j)))
        end
    end

    local v4 = UserProfileStore.get().fetchNamesByUserIds(v3)(a2)
    local data = if not v4 then {} else if not v4.data then {} else v4.data
    local v5 = {}

    for k, n in v1 do
        v5[n] = (resolveProfileNameInfo(data[k], a2))
    end

    return v5
end