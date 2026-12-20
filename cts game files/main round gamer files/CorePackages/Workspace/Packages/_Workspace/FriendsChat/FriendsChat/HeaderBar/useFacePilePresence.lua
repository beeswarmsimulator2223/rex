-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.HeaderBar.useFacePilePresence
-- Decompile time: 4.10 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local DataHydration = require(Parent.DataHydration)
local FFlagFriendsChatFacePileGroupPresence = require(FriendsChat.Flags.FFlagFriendsChatFacePileGroupPresence)
local UserPresence = Foundation.Enums.UserPresence
local PresenceType = DataHydration.Presence.PresenceEnums.PresenceType
local u33 = DataHydration.Presence.PresenceStore.get()

local function toUserPresence(a1) -- Line: 33; upvalues: PresenceType (val), UserPresence (val)
    if a1 == PresenceType.InGame then
        return UserPresence.InExperience
    end

    if a1 ~= PresenceType.InStudio and a1 ~= PresenceType.Online then
        return UserPresence.None
    end

    return UserPresence.Active
end

local function aggregateGroupPresence(a1, a2)
    -- Line: 50
    -- upvalues: u33 (val), PresenceType (val), UserPresence (val)
    -- types: a1: table
    local userPresenceType, v1
    local v2 = false
    local v3 = false
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        v1 = u33.GetPresenceByUserId((tostring(j))).data(a2)

        if v1 then
            userPresenceType = v1.userPresenceType

            if userPresenceType == PresenceType.InGame or userPresenceType == PresenceType.InStudio then
                v2 = true
            elseif userPresenceType == PresenceType.Online then
                v3 = true
            end
        end
    end

    if v2 then
        return UserPresence.InExperience
    end

    if v3 then
        return UserPresence.Active
    end

    return UserPresence.None
end

return function(a1)
    -- Line: 74
    -- upvalues: FFlagFriendsChatFacePileGroupPresence (val), React (val), Signals (val), aggregateGroupPresence (val)
    -- upvalues: UserPresence (val), u33 (val), PresenceType (val), SignalsReact (val)
    -- types: a1: table
    local u1 = a1[1]
    local u6 = FFlagFriendsChatFacePileGroupPresence

    if u6 then
        u6 = #a1 >= 2
    end

    return (SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 91
                -- upvalues: Signals (upval), u6 (val), aggregateGroupPresence (upval), a1 (val), u1 (val)
                -- upvalues: UserPresence (upval), u33 (upval), PresenceType (upval)
                return Signals.createComputed(function(a1_2)
                    -- Line: 92
                    -- upvalues: u6 (upval), aggregateGroupPresence (upval), a1 (upval), u1 (upval)
                    -- upvalues: UserPresence (upval), u33 (upval), PresenceType (upval)
                    local userPresenceType

                    if u6 then
                        return (aggregateGroupPresence(a1, a1_2))
                    end

                    if u1 == nil then
                        return UserPresence.None
                    end

                    local v1 = u1
                    local v2 = u33.GetPresenceByUserId((tostring(v1))).data(a1_2)

                    if (if not v2 then nil else v2.userPresenceType) == PresenceType.InGame then
                        return UserPresence.InExperience
                    end

                    if userPresenceType ~= PresenceType.InStudio
                        and userPresenceType ~= PresenceType.Online then
                        return UserPresence.None
                    end

                    return UserPresence.Active
                end)
            end,
            {
                if not u6 then
                    if u1 == nil then "" else tostring(u1)
                else
                    table.concat(a1, ","),
            }
        ))
    ))
end