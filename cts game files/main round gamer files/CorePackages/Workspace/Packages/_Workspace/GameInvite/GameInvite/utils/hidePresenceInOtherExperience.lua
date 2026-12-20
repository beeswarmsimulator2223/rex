-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.utils.hidePresenceInOtherExperience
-- Decompile time: 3.13 ms

local Parent = script:FindFirstAncestor("GameInvite").Parent
require(Parent.FriendsMenu)

local UserModel = require(Parent.UserLib).Models.UserModel

local function isFriendInCurrentExperience(a1, a2) -- Line: 9; upvalues: UserModel (val); types: a2: string
    if a2 ~= "" and a2 ~= "0" then
        local v1 = if a1.universeId == nil then nil else tostring(a1.universeId)
        local v2 = false

        if a1.presence == UserModel.PresenceType.IN_GAME then
            v2 = v1 == a2
        end

        return v2
    end

    return false
end

return function(a1, a2) -- Line: 19; upvalues: UserModel (val); types: a1: table, a2: string
    local v1, v2
    local v3 = table.create(#a1)
    local v4 = nil
    local v5 = nil
    local v6 = a2

    for i, j in a1, v4, v5 do
        if v6 == "" then
            v1 = false
        elseif v6 ~= "0" then
            v2 = if j.universeId == nil then nil else tostring(j.universeId)
            v1 = false

            if j.presence == UserModel.PresenceType.IN_GAME then
                v1 = v2 == v6
            end
        else
            v1 = false
        end

        if not v1 then
            v1 = table.clone(j)
            v1.presence = UserModel.PresenceType.OFFLINE
            v1.lastLocation = ""

            table.insert(v3, v1)
        else
            table.insert(v3, j)
        end
    end

    return v3
end