-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Deprecated.Components.UserRowWrapper
-- Decompile time: 5.12 ms

local Parent = script:FindFirstAncestor("UserList").Parent
local React = require(Parent.React)
local UserProfiles = require(Parent.UserProfiles)
local useEffect = React.useEffect
local UserProfileStore = UserProfiles.Stores.UserProfileStore
local UserPresence = require(Parent.Foundation).Enums.UserPresence
local useGetPresenceByUserId = require(Parent.FriendsCommon).Hooks.useGetPresenceByUserId
local PresenceType = require(Parent.DataHydration).Presence.PresenceEnums.PresenceType
local UserRow = require(script.Parent.UserRow)

return function(a1)
    -- Line: 20
    -- upvalues: React (val), useEffect (val), UserProfileStore (val), useGetPresenceByUserId (val), PresenceType (val)
    -- upvalues: UserPresence (val), UserRow (val)
    -- types: a1: table
    local useCallback = React.useCallback
    local v1 = {a1.onActivated, a1.userId}
    local v2 = useCallback(
        function() -- Line: 21; upvalues: a1 (val)
            a1.onActivated(a1.userId)
        end,
        v1
    )
    local v3, u12 = React.useState("")
    local v4, u17 = React.useState("")
    local v5 = {a1.userId}

    useEffect(
        function() -- Line: 28; upvalues: UserProfileStore (upval), a1 (val), u12 (val), u17 (val)
            (UserProfileStore.get()).fetchNamesByUserIds(
                {(tostring(a1.userId))},
                function(a1) -- Line: 29; upvalues: u12 (upval), u17 (upval)
                    local status = a1.status
                    local data = a1.data

                    if status == "success" and #data > 0 and data[1] and data[1].names then
                        local v1 = data[1].names.getCombinedName(false)
                        local v2 = data[1].names.getUsername(false)

                        u12(v1)
                        u17(v2)
                    end
                end
            )
        end,
        v5
    )

    local u25 = useGetPresenceByUserId(a1.userId)

    return React.createElement(
        UserRow,
        {
            userId = a1.userId,
            userPresence = React.useMemo(
                function() -- Line: 42; upvalues: u25 (val), PresenceType (upval), UserPresence (upval)
                    local userPresenceType = u25 and u25.userPresenceType
                    local v1 = true

                    if userPresenceType ~= PresenceType.Online then
                        v1 = true

                        if userPresenceType ~= PresenceType.InStudio then
                            v1 = userPresenceType == PresenceType.InGame
                        end
                    end

                    if v1 then
                        return UserPresence.Active
                    end

                    return UserPresence.None
                end,
                {u25}
            ),
            displayName = v3,
            username = v4,
            onActivated = v2,
        }
    )
end