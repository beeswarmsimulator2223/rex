-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.sortFriendsByPresenceAndRecencyFactory
-- Decompile time: 2.73 ms

local Parent = (script:FindFirstAncestor("GameTile")).Parent
local UserModel = require(Parent.UserLib).Models.UserModel
local u11 = {
    [UserModel.PresenceType.IN_GAME] = 3,
    [UserModel.PresenceType.ONLINE] = 2,
    [UserModel.PresenceType.IN_STUDIO] = 1,
    [UserModel.PresenceType.OFFLINE] = 0,
}

local function useLastOnlineForSort(a1, a2) -- Line: 12
    local v1 = false

    if typeof(a1) == "number" then
        v1 = false

        if typeof(a2) == "number" then
            v1 = a1 ~= a2
        end
    end

    return v1
end

local function getFriendWeight(a1) -- Line: 16; upvalues: u11 (val), UserModel (val)
    local v1 = nil

    if a1 and a1.presence then
        v1 = u11[a1.presence]
    end

    if v1 == nil then
        v1 = u11[UserModel.PresenceType.OFFLINE]
    end

    return v1
end

return function(a1) -- Line: 27; upvalues: u11 (val), UserModel (val); types: a1: string
    return function(a1_2, a2) -- Line: 28; upvalues: u11 (upval), UserModel (upval), a1 (val)
        local v1
        local v2 = nil

        if a1_2 and a1_2.presence then
            v2 = u11[a1_2.presence]
        end

        if v2 == nil then
            v2 = u11[UserModel.PresenceType.OFFLINE]
        end

        local v3 = nil

        if a2 and a2.presence then
            v3 = u11[a2.presence]
        end

        if v3 == nil then
            v3 = u11[UserModel.PresenceType.OFFLINE]
        end

        if v2 ~= v3 then
            return v3 < v2
        end

        if a1_2.presence ~= UserModel.PresenceType.OFFLINE then
            local lastOnline = a1_2.lastOnline
            local lastOnline_2 = a2.lastOnline
            v1 = false

            if typeof(lastOnline) == "number" then
                v1 = false

                if typeof(lastOnline_2) == "number" then
                    v1 = lastOnline ~= lastOnline_2
                end
            end

            if v1 then
                return a2.lastOnline < a1_2.lastOnline
            end
        end

        v1 = a1_2[a1] or ""
        local v4 = a2[a1]
        v4 = (v1:lower()) < (v4 or ""):lower()

        return v4
    end
end