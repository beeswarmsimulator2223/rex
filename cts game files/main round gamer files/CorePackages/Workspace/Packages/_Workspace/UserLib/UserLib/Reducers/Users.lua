-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Reducers.Users
-- Decompile time: 21.02 ms

local UserLib = script:FindFirstAncestor("UserLib")
local Parent = UserLib.Parent
local Immutable = require(Parent.AppCommonLib).Immutable
local AddUser = require(UserLib.Actions).AddUser
local AddUsers = require(UserLib.Actions).AddUsers
local ReceivedUserPresence = require(UserLib.Actions).ReceivedUserPresence
local RemoveUser = require(UserLib.Actions).RemoveUser
local SetUserIsFriend = require(UserLib.Actions).SetUserIsFriend
local SetUserMembershipType = require(UserLib.Actions).SetUserMembershipType
local SetUserHasRobloxSubscription = require(UserLib.Actions).SetUserHasRobloxSubscription
local SetUserPresence = require(UserLib.Actions).SetUserPresence
local ReceivedDisplayName = require(UserLib.Actions).ReceivedDisplayName
local FFlagEnableBlackbirdCheck = (require(Parent.SharedFlags)).FFlagEnableBlackbirdCheck

return function(a1, a2)
    -- Line: 20
    -- upvalues: AddUser (val), Immutable (val), AddUsers (val), SetUserIsFriend (val), SetUserPresence (val)
    -- upvalues: ReceivedUserPresence (val), SetUserMembershipType (val), FFlagEnableBlackbirdCheck (val)
    -- upvalues: SetUserHasRobloxSubscription (val), RemoveUser (val), ReceivedDisplayName (val)
    local v1
    local v2 = a1 or {}
    local v3 = v2

    assert(v3, "")

    if a2.type == AddUser.name then
        local user = a2.user
        return (Immutable.Set(v3, user.id, user))
    end

    if a2.type == AddUsers.name then
        local v4
        local v5 = {}

        for k, v in pairs(a2.users) do
            v4 = v3[k]

            if not v4 then
                v5[k] = v
            else
                v5[k] = (Immutable.JoinDictionaries(v4, v))
            end
        end

        return (Immutable.JoinDictionaries(v3, v5))
    end

    if a2.type == SetUserIsFriend.name then
        v2 = v3[a2.userId]

        if v2 then
            return (Immutable.Set(v3, v2.id, (Immutable.Set(v2, "isFriend", a2.isFriend))))
        end

        warn("Setting isFriend on user", a2.userId, "who doesn't exist yet")

        return v3
    end

    if a2.type == SetUserPresence.name then
        v2 = v3[a2.userId]

        if v2 then
            return (Immutable.Set(
                v3,
                v2.id,
                (Immutable.JoinDictionaries(
                    v2,
                    {presence = a2.presence, lastLocation = a2.lastLocation}
                ))
            ))
        end

        warn("Setting presence on user", a2.userId, "who doesn't exist yet")

        return v3
    end

    if a2.type == ReceivedUserPresence.name then
        v2 = v3[a2.userId]

        if not v2 then
            return v3
        end

        local JoinDictionaries_2 = Immutable.JoinDictionaries
        v1 = {}
        v1[a2.userId] = (Immutable.JoinDictionaries(
            v2,
            {
                presence = a2.presence,
                lastLocation = a2.lastLocation,
                placeId = a2.placeId,
                rootPlaceId = a2.rootPlaceId,
                gameInstanceId = a2.gameInstanceId,
                lastOnline = a2.lastOnline,
                universeId = a2.universeId,
            }
        ))

        return (JoinDictionaries_2(v3, v1))
    end

    if a2.type == SetUserMembershipType.name then
        v2 = v3[a2.userId]

        if not v2 then
            return v3
        end

        local JoinDictionaries_4 = Immutable.JoinDictionaries
        v1 = {}
        v1[a2.userId] = (Immutable.JoinDictionaries(
            v2,
            {membership = a2.membershipType}
        ))

        return (JoinDictionaries_4(v3, v1))
    end

    if FFlagEnableBlackbirdCheck and a2.type == SetUserHasRobloxSubscription.name then
        v2 = v3[a2.userId]

        if not v2 then
            return v3
        end

        local JoinDictionaries_6 = Immutable.JoinDictionaries
        v1 = {}
        v1[a2.userId] = (Immutable.JoinDictionaries(
            v2,
            {hasRobloxSubscription = a2.hasRobloxSubscription}
        ))

        return (JoinDictionaries_6(v3, v1))
    end

    if a2.type == RemoveUser.name then
        if v3[a2.userId] then
            return (Immutable.RemoveFromDictionary(v3, a2.userId))
        end

        return v3
    end

    if a2.type == ReceivedDisplayName.name then
        v2 = v3[a2.userId]

        if v2 then
            local JoinDictionaries_8 = Immutable.JoinDictionaries
            v1 = {}
            v1[a2.userId] = (Immutable.JoinDictionaries(
                v2,
                {displayName = a2.displayName}
            ))
            v3 = JoinDictionaries_8(v3, v1)
        end
    end

    return v3
end