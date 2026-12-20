-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.User.sortFriendsByCorrectedPresenceAndRank
-- Decompile time: 9.82 ms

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

local function v1(a1) -- Line: 42; upvalues: PresenceType (val); types: a1: table
    local userPresenceType = a1.userPresenceType
    local v1 = a1.lastLocation or ""

    if userPresenceType ~= PresenceType.InGame and userPresenceType ~= PresenceType.InStudio then
        return userPresenceType.rawValue()
    end

    if #v1 == 0 then
        return PresenceType.Online.rawValue()
    end

    return userPresenceType.rawValue()
end

local function v2(a1) -- Line: 51; upvalues: UserModel (val); types: a1: table
    local presence = a1.presence
    local v1 = a1.lastLocation or ""

    if presence ~= UserModel.PresenceType.IN_GAME
        and presence ~= UserModel.PresenceType.IN_STUDIO then
        return presence
    end

    if #v1 == 0 then
        return UserModel.PresenceType.ONLINE
    end

    return presence
end

local function v3(a1) -- Line: 63; upvalues: PresenceType (val), t (val), u14 (val); types: a1: table
    local userPresenceType = a1.userPresenceType
    local v1 = a1.lastLocation or ""
    local v2 = if userPresenceType == PresenceType.InGame then
        if #v1 ~= 0 then userPresenceType.rawValue() else PresenceType.Online.rawValue()
    else
        if userPresenceType ~= PresenceType.InStudio then
            userPresenceType.rawValue()
        else
            if #v1 ~= 0 then
                userPresenceType.rawValue()
            else
                PresenceType.Online.rawValue()

    return t.number(v2) and u14[v2] or u14[PresenceType.Offline]
end

local function v4(a1) -- Line: 69; upvalues: UserModel (val), t (val), u31 (val); types: a1: table
    local presence = a1.presence
    local v1 = a1.lastLocation or ""
    local ONLINE = if presence == UserModel.PresenceType.IN_GAME then
        if #v1 ~= 0 then presence else UserModel.PresenceType.ONLINE
    else
        if presence ~= UserModel.PresenceType.IN_STUDIO then
            presence
        else
            if #v1 ~= 0 then presence else UserModel.PresenceType.ONLINE

    return t.string(ONLINE) and u31[ONLINE] or u31[UserModel.PresenceType.OFFLINE]
end

local function v5(a1, a2)
    -- Line: 75
    -- upvalues: PresenceType (val), t (val), u14 (val), UserModel (val), u31 (val)
    -- types: a1: table, a2: table
    local v1
    local v2 = 0
    local v3 = 0

    if a1.userPresenceType and a2.userPresenceType then
        local userPresenceType = a1.userPresenceType
        v1 = a1.lastLocation or ""
        local v4 = if userPresenceType == PresenceType.InGame then
            if #v1 ~= 0 then
                userPresenceType.rawValue()
            else
                PresenceType.Online.rawValue()
        else
            if userPresenceType ~= PresenceType.InStudio then
                userPresenceType.rawValue()
            else
                if #v1 ~= 0 then
                    userPresenceType.rawValue()
                else
                    PresenceType.Online.rawValue()
        v2 = t.number(v4) and u14[v4] or u14[PresenceType.Offline]
        local userPresenceType_2 = a2.userPresenceType
        v1 = a2.lastLocation or ""
        v4 = if userPresenceType_2 == PresenceType.InGame then
            if #v1 ~= 0 then
                userPresenceType_2.rawValue()
            else
                PresenceType.Online.rawValue()
        else
            if userPresenceType_2 ~= PresenceType.InStudio then
                userPresenceType_2.rawValue()
            else
                if #v1 ~= 0 then
                    userPresenceType_2.rawValue()
                else
                    PresenceType.Online.rawValue()

        if t.number(v4) then
            v3 = u14[v4]

            if v3 then
                return v2, v3
            end
        end

        return v2, u14[PresenceType.Offline]
    end

    if a1.presence and a2.presence then
        local presence = a1.presence
        v1 = a1.lastLocation or ""
        local ONLINE = if presence == UserModel.PresenceType.IN_GAME then
            if #v1 ~= 0 then presence else UserModel.PresenceType.ONLINE
        else
            if presence ~= UserModel.PresenceType.IN_STUDIO then
                presence
            else
                if #v1 ~= 0 then presence else UserModel.PresenceType.ONLINE
        v2 = t.string(ONLINE) and u31[ONLINE]
            or u31[UserModel.PresenceType.OFFLINE]
        local presence_2 = a2.presence
        v1 = a2.lastLocation or ""
        local ONLINE_2 = if presence_2 == UserModel.PresenceType.IN_GAME then
            if #v1 ~= 0 then presence_2 else UserModel.PresenceType.ONLINE
        else
            if presence_2 ~= UserModel.PresenceType.IN_STUDIO then
                presence_2
            else
                if #v1 ~= 0 then presence_2 else UserModel.PresenceType.ONLINE
        v3 = t.string(ONLINE_2) and u31[ONLINE_2]
            or u31[UserModel.PresenceType.OFFLINE]
    end

    return v2, v3
end

local function v6(a1, a2) -- Line: 90; types: a1: table, a2: table
    local username = a1.username or a1.name or ""
    local username_2 = a2.username or a2.name or ""

    return username, username_2
end

return function(a1, a2)
    -- Line: 94
    -- upvalues: PresenceType (val), t (val), u14 (val), UserModel (val), u31 (val)
    -- types: a1: table, a2: table
    local ONLINE, ONLINE_2, presence, presence_2, v1
    local v2 = 0
    local v3 = 0

    if not a1.userPresenceType then
        if a1.presence and a2.presence then
            presence = a1.presence
            v1 = a1.lastLocation or ""
            ONLINE = if presence == UserModel.PresenceType.IN_GAME then
                if #v1 ~= 0 then presence else UserModel.PresenceType.ONLINE
            else
                if presence ~= UserModel.PresenceType.IN_STUDIO then
                    presence
                else
                    if #v1 ~= 0 then presence else UserModel.PresenceType.ONLINE
            v2 = t.string(ONLINE) and u31[ONLINE]
                or u31[UserModel.PresenceType.OFFLINE]
            presence_2 = a2.presence
            v1 = a2.lastLocation or ""
            ONLINE_2 = if presence_2 == UserModel.PresenceType.IN_GAME then
                if #v1 ~= 0 then presence_2 else UserModel.PresenceType.ONLINE
            else
                if presence_2 ~= UserModel.PresenceType.IN_STUDIO then
                    presence_2
                else
                    if #v1 ~= 0 then presence_2 else UserModel.PresenceType.ONLINE
            v3 = t.string(ONLINE_2) and u31[ONLINE_2]
                or u31[UserModel.PresenceType.OFFLINE]
        end
    elseif a2.userPresenceType then
        local userPresenceType = a1.userPresenceType
        v1 = a1.lastLocation or ""
        local v4 = if userPresenceType == PresenceType.InGame then
            if #v1 ~= 0 then
                userPresenceType.rawValue()
            else
                PresenceType.Online.rawValue()
        else
            if userPresenceType ~= PresenceType.InStudio then
                userPresenceType.rawValue()
            else
                if #v1 ~= 0 then
                    userPresenceType.rawValue()
                else
                    PresenceType.Online.rawValue()
        v2 = t.number(v4) and u14[v4] or u14[PresenceType.Offline]
        local userPresenceType_2 = a2.userPresenceType
        v1 = a2.lastLocation or ""
        v4 = if userPresenceType_2 == PresenceType.InGame then
            if #v1 ~= 0 then
                userPresenceType_2.rawValue()
            else
                PresenceType.Online.rawValue()
        else
            if userPresenceType_2 ~= PresenceType.InStudio then
                userPresenceType_2.rawValue()
            else
                if #v1 ~= 0 then
                    userPresenceType_2.rawValue()
                else
                    PresenceType.Online.rawValue()
        v3 = t.number(v4) and u14[v4] or u14[PresenceType.Offline]
    elseif a1.presence and a2.presence then
        presence = a1.presence
        v1 = a1.lastLocation or ""
        ONLINE = if presence == UserModel.PresenceType.IN_GAME then
            if #v1 ~= 0 then presence else UserModel.PresenceType.ONLINE
        else
            if presence ~= UserModel.PresenceType.IN_STUDIO then
                presence
            else
                if #v1 ~= 0 then presence else UserModel.PresenceType.ONLINE
        v2 = t.string(ONLINE) and u31[ONLINE]
            or u31[UserModel.PresenceType.OFFLINE]
        presence_2 = a2.presence
        v1 = a2.lastLocation or ""
        ONLINE_2 = if presence_2 == UserModel.PresenceType.IN_GAME then
            if #v1 ~= 0 then presence_2 else UserModel.PresenceType.ONLINE
        else
            if presence_2 ~= UserModel.PresenceType.IN_STUDIO then
                presence_2
            else
                if #v1 ~= 0 then presence_2 else UserModel.PresenceType.ONLINE
        v3 = t.string(ONLINE_2) and u31[ONLINE_2]
            or u31[UserModel.PresenceType.OFFLINE]
    end

    local v5 = v2
    local v6 = v3

    if v5 ~= v6 then
        return v6 < v5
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