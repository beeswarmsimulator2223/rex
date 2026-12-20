-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsCommon.FriendsCommon.Hooks.useFriendsListOrderedByPresence
-- Decompile time: 6.33 ms

local Parent = script:FindFirstAncestor("FriendsCommon").Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local PresenceType = require(Parent.GraphQLServer).types.PresenceType
local useSignalState = require(Parent.SignalsReact).useSignalState
local DataHydration = require(Parent.DataHydration)
local usePresenceImpressionEvents = require(script.Parent.usePresenceImpressionEvents)
local u34 = game:DefineFastFlag("UseFriendsListOrderedByIdPresenceImpressionEventsEnabled", false)
local u40 = game:DefineFastFlag("FriendsListStableEmptyOnlineFriends", false)
local u44 = DataHydration.Friends.FriendsStore.get()
local u47 = table.freeze({})

local function v1(a1) -- Line: 37; upvalues: Cryo (val), PresenceType (val); types: a1: table
    return Cryo.List.map(
        a1,
        function(a1) -- Line: 38; upvalues: PresenceType (upval), Cryo (upval)
            if a1.presence
                and a1.presence.userPresenceType == PresenceType.InGame
                and a1.presence.universeId == "" then
                return Cryo.Dictionary.join(
                    a1,
                    {
                        presence = Cryo.Dictionary.join(
                            a1.presence,
                            {userPresenceType = PresenceType.Online}
                        ),
                    }
                )
            end

            return a1
        end
    )
end

local function u49(a1, a2) -- Line: 51; upvalues: Cryo (val); types: a1: table, a2: table?
    local u2 = {}

    for i, j in a1 do
        u2[j.id] = j.presence
    end

    local v1 = Cryo.List.filter(
        a2 or {},
        function(a1) -- Line: 61; upvalues: u2 (val)
            return not u2[a1.id]
        end
    )

    return Cryo.List.sort(
        a1,
        function(a1, a2) -- Line: 68
            return a2.sortScore < a1.sortScore
        end
    ), v1
end

return function(a1)
    -- Line: 77
    -- upvalues: React (val), u44 (val), useSignalState (val), u40 (val), u47 (val), u49 (val), Cryo (val)
    -- upvalues: PresenceType (val), u34 (val), usePresenceImpressionEvents (val), DataHydration (val)
    -- types: a1: table
    local friends, hasMore, v1
    local v2 = useSignalState(
        (React.useMemo(
            function() -- Line: 85; upvalues: u44 (upval)
                return u44.GetOnlineFriends()
            end,
            {}
        ))
    )
    local v3 = useSignalState(
        (React.useMemo(
            function() -- Line: 91; upvalues: u44 (upval)
                return u44.GetAllFriends()
            end,
            {}
        ))
    )
    local v4 = useSignalState(
        (React.useMemo(
            function() -- Line: 97; upvalues: u44 (upval)
                return u44.GetAllFriendsStatus()
            end,
            {}
        ))
    )

    if not v3 then
        friends = nil
    else
        friends = v3.friends

        if not friends then
            friends = nil
        end
    end

    if not v3 then
        hasMore = nil
    else
        hasMore = v3.hasMore

        if not hasMore then
            hasMore = nil
        end
    end

    local u38 = v2

    if not u38 then
        u38 = if not u40 then {} else u47
    end

    local v5 = {hasMore}
    local v6 = React.useCallback(
        function() -- Line: 110; upvalues: hasMore (val), u44 (upval)
            if not hasMore then
                return
            end

            u44.FetchMoreFriends()
        end,
        v5
    )
    local v7 = {u38, friends}
    v5, v1 = React.useMemo(
        function() -- Line: 124; upvalues: u49 (upval), u38 (val), Cryo (upval), PresenceType (upval), friends (val)
            return u49(
                Cryo.List.map(
                    u38,
                    function(a1) -- Line: 38; upvalues: PresenceType (upval), Cryo (upval)
                        if a1.presence
                            and a1.presence.userPresenceType == PresenceType.InGame
                            and a1.presence.universeId == "" then
                            return Cryo.Dictionary.join(
                                a1,
                                {
                                    presence = Cryo.Dictionary.join(
                                        a1.presence,
                                        {userPresenceType = PresenceType.Online}
                                    ),
                                }
                            )
                        end

                        return a1
                    end
                ),
                friends
            )
        end,
        v7
    )

    if u34 then
        usePresenceImpressionEvents(u38)
    end

    v7 = false

    if v3 == nil then
        v7 = v4 == DataHydration.DataStatus.NotReady
    end

    return {
        onlineFriends = v5,
        offlineFriends = v1,
        fetchMoreFriends = v6,
        refreshFriendsData = function() -- Line: 119; upvalues: u44 (upval)
            u44.RefetchOnlineFriends()
            u44.RefetchAllFriends()
        end,
        isEndOfList = not hasMore,
        isLoading = v7,
    }
end