-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Components.PYMKUser.useUserPresence
-- Decompile time: 1.24 ms

local Parent = script.Parent.Parent.Parent
local dependencies = require(Parent.dependencies)
local Parent_2 = Parent.Parent
local React = dependencies.React
local EntityType = require(Parent_2.UserList).Enums.EntityType
local useGetPresenceByUserId = require(Parent_2.FriendsCommon).Hooks.useGetPresenceByUserId
local DataHydration = require(Parent_2.DataHydration)
local PresenceType = DataHydration.Presence.PresenceEnums.PresenceType
local u28 = DataHydration.Presence.PresenceStore.get()
local u29 = {skipFetch = true}

return function(a1)
    -- Line: 25
    -- upvalues: React (val), EntityType (val), u28 (val), useGetPresenceByUserId (val), u29 (val), PresenceType (val)
    -- types: a1: table
    local useEffect = React.useEffect
    local v1 = {a1.forceFetchUserPresence, a1.userId, a1.entityType}

    useEffect(
        function() -- Line: 26; upvalues: a1 (val), EntityType (upval), u28 (upval)
            if 0 < a1.forceFetchUserPresence and a1.entityType ~= EntityType.Contact then
                u28.RefreshPresenceByUserId((tostring(a1.userId)))
            end
        end,
        v1
    )

    local v2 = useGetPresenceByUserId(tostring(a1.userId), u29)

    return v2 and v2.userPresenceType or PresenceType.Offline
end