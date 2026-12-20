-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.DataStore.useSduiSocialData
-- Decompile time: 9.54 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local PresenceType = require(Parent.DataHydration).Presence.PresenceEnums.PresenceType
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector

require(Parent.SduiCoreSystem)

local useGetOnlineFriends = require(Parent.FriendsHydrationReact).useGetOnlineFriends
local FFlagSduiSocialDataMigrateOffLegacyPresence = (require(Parent.SharedFlags)).FFlagSduiSocialDataMigrateOffLegacyPresence

local function useOnlineFriendsInGameByUniverseId()
    -- Line: 24
    -- upvalues: useGetOnlineFriends (val), React (val), PresenceType (val)
    local u1 = useGetOnlineFriends()
    return React.useMemo(
        function() -- Line: 27; upvalues: u1 (val), PresenceType (upval)
            local presence, v1
            local v2 = {}
            local v3 = u1 or {}
            local v4 = nil
            local v5 = nil

            for i, j in v3, v4, v5 do
                presence = j.presence

                if presence
                    and presence.userPresenceType == PresenceType.InGame
                    and presence.universeId
                    and presence.universeId ~= "" then
                    v1 = v2[presence.universeId] or {}
                    v1[j.id] = j.id
                    v2[presence.universeId] = v1
                end
            end

            return v2
        end,
        {u1}
    )
end

local function useFriendsInGame() -- Line: 47; upvalues: useSelector (val), React (val)
    local u2 = useSelector(function(a1) -- Line: 48
        return a1.LocalUserId
    end)
    local u5 = useSelector(function(a1) -- Line: 52
        return a1.InGameUsersByGame
    end)

    return React.useMemo(
        function() -- Line: 56; upvalues: u5 (val), u2 (val)
            local v1
            local v2 = {}
            local v3 = nil
            local v4 = nil

            for i, j in u5, v3, v4 do
                v1 = {}

                for k, n in j do
                    if k ~= tostring(u2) then
                        v1[k] = k
                    end
                end

                if next(v1) then
                    v2[tostring(i)] = v1
                end
            end

            return v2
        end,
        {u2, u5}
    )
end

return function()
    -- Line: 74
    -- upvalues: React (val), Signals (val), FFlagSduiSocialDataMigrateOffLegacyPresence (val)
    -- upvalues: useOnlineFriendsInGameByUniverseId (val), useFriendsInGame (val)
    local u4, v1 = React.useMemo(
        function() -- Line: 75; upvalues: Signals (upval)
            return Signals.createSignal({})
        end,
        {}
    )
    v1(if not FFlagSduiSocialDataMigrateOffLegacyPresence then useFriendsInGame() else useOnlineFriendsInGameByUniverseId())

    return React.useMemo(
        function() -- Line: 85; upvalues: u4 (val)
            return {getInGameFriendsByGame = u4}
        end,
        {u4}
    )
end