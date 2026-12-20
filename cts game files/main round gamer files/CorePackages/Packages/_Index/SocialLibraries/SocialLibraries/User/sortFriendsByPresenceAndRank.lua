-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.User.sortFriendsByPresenceAndRank
-- Decompile time: 2.78 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local RoduxPresence = dependencies.RoduxPresence
local UserModel = dependencies.UserModel
local t = dependencies.t
local PresenceType = RoduxPresence.Enums.PresenceType
local u14 = {}
u14[PresenceType.InGame.rawValue()] = 3
u14[PresenceType.Online.rawValue()] = 2
u14[PresenceType.InStudio.rawValue()] = 1
u14[PresenceType.Offline.rawValue()] = 0
local u31 = {
    [UserModel.PresenceType.IN_GAME] = 3,
    [UserModel.PresenceType.ONLINE] = 2,
    [UserModel.PresenceType.IN_STUDIO] = 1,
    [UserModel.PresenceType.OFFLINE] = 0,
}

local function v1(a1) -- Line: 43; upvalues: t (val), u14 (val), PresenceType (val); types: a1: number?
    return t.number(a1) and u14[a1] or u14[PresenceType.Offline]
end

local function v2(a1) -- Line: 48; upvalues: t (val), u31 (val), UserModel (val); types: a1: string?
    return t.string(a1) and u31[a1] or u31[UserModel.PresenceType.OFFLINE]
end

local function u46(a1, a2)
    -- Line: 53
    -- upvalues: t (val), u14 (val), PresenceType (val), u31 (val), UserModel (val)
    -- types: a1: table, a2: table
    local v1 = 0
    local v2 = 0

    if a1.userPresenceType and a2.userPresenceType then
        local v3 = a1.userPresenceType.rawValue()
        v1 = t.number(v3) and u14[v3] or u14[PresenceType.Offline]
        v3 = a2.userPresenceType.rawValue()

        if t.number(v3) then
            v2 = u14[v3]

            if v2 then
                return v1, v2
            end
        end

        return v1, u14[PresenceType.Offline]
    end

    if a1.presence and a2.presence then
        local presence = a1.presence
        v1 = t.string(presence) and u31[presence]
            or u31[UserModel.PresenceType.OFFLINE]
        local presence_2 = a2.presence
        v2 = t.string(presence_2) and u31[presence_2]
            or u31[UserModel.PresenceType.OFFLINE]
    end

    return v1, v2
end

local function v3(a1, a2) -- Line: 68; types: a1: table, a2: table
    local username = a1.username or a1.name or ""
    local username_2 = a2.username or a2.name or ""

    return username, username_2
end

return function(a1, a2) -- Line: 72; upvalues: u46 (val), t (val); types: a1: table, a2: table
    local v1, v2 = u46(a1, a2)

    if v1 ~= v2 then
        return v2 < v1
    end

    local friendRank = t.number(a1.friendRank) and a1.friendRank or 0
    local friendRank_2 = t.number(a2.friendRank) and a2.friendRank or 0

    if friendRank ~= friendRank_2 then
        return friendRank < friendRank_2
    end

    local displayName = t.string(a1.displayName) and a1.displayName or ""
    local displayName_2 = t.string(a2.displayName) and a2.displayName or ""

    if (string.lower(displayName)) ~= string.lower(displayName_2) then
        return (string.lower(displayName)) < string.lower(displayName_2)
    end

    local username = a1.username or a1.name or ""
    local username_2 = a2.username or a2.name or ""

    return (string.lower(username)) < string.lower(username_2)
end