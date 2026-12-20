-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.Stores.createVipServerFriendsAllowedStore
-- Decompile time: 8.23 ms

local Parent = script:FindFirstAncestor("GameInvite").Parent
local DataHydration = require(Parent.DataHydration)
local HttpClient = require(Parent.HttpClient)
local Promise = require(Parent.Promise)
local Url = require(Parent.Http).Url

local function membersUrl(a1) -- Line: 37; upvalues: Url (val)
    return (("%*private-servers-api-v2/v2/private-servers/%*/members"):format(Url.APIS_URL, a1))
end

local function decodeFriendsAllowed(a1) -- Line: 41
    local friendsAllowed

    if type(if type(a1) ~= "table" then nil else a1.friendsAllowed) ~= "boolean" then
        error("VIP server permissions have no friendsAllowed", 0)
    end

    return friendsAllowed
end

local function decodePermissions(a1) -- Line: 49
    local friendsAllowed

    if type(if type(a1) ~= "table" then nil else a1.friendsAllowed) ~= "boolean" then
        error("VIP server permissions have no friendsAllowed", 0)
    end

    local memberUserIds = a1.memberUserIds

    if type(memberUserIds) ~= "table" then
        error("VIP server permissions have no memberUserIds", 0)
    end

    return {friendsAllowed = friendsAllowed, memberUserIds = memberUserIds}
end

local function decodeAddOutcome(a1) -- Line: 61; types: a1: number
    return function(a1_2) -- Line: 62; upvalues: a1 (val)
        local add = if type(a1_2) ~= "table" then nil else a1_2.add

        if type(add) == "table" then
            for i, j in add do
                if j.userId == a1 and type(j.outcome) == "string" then
                    return j.outcome
                end
            end
        end

        error(("VIP server member add has no outcome for %*"):format(a1), 0)
    end
end

return function(a1)
    -- Line: 75
    -- upvalues: DataHydration (val), HttpClient (val), Url (val), decodePermissions (val), decodeFriendsAllowed (val)
    -- upvalues: Promise (val)
    -- types: a1: table?
    local network = if not a1 then nil else a1.network
    local u11 = DataHydration.createDataResolver({
        supportsMultiGet = false,
        supportsMutations = true,
        cache = DataHydration.createDataCache(),
        fetchFn = function(a1, a2)
            -- Line: 82
            -- upvalues: HttpClient (upval), Url (upval), network (val), decodePermissions (upval)
            -- types: a1: string
            return HttpClient.asPromise(
                HttpClient.fetch({
                    method = "GET",
                    analyticsKey = "private-servers-api-v2.members.get",
                    url = ("%*private-servers-api-v2/v2/private-servers/%*/members"):format(Url.APIS_URL, a1),
                    network = network,
                    decode = decodePermissions,
                })
            )
        end,
    })
    local u13 = {}

    return {
        getAndFetchFriendsAllowed = function(a1) -- Line: 152; upvalues: u11 (val); types: a1: number
            return (u11.getOptimisticAndFetchItem(
                tostring(a1),
                function() -- Line: 153
                    return true
                end
            ))
        end,
        setFriendsAllowed = function(a1, a2)
            -- Line: 93
            -- upvalues: u11 (val), HttpClient (upval), Url (upval), network (val), decodeFriendsAllowed (upval)
            -- upvalues: Promise (upval)
            -- types: a1: number, a2: boolean
            local u4 = tostring(a1)
            u11.setMutation(
                u4,
                {friendsAllowed = a2}
            )

            return (HttpClient.asPromise(
                (HttpClient.fetch({
                    method = "PATCH",
                    analyticsKey = "private-servers-api-v2.members.patch",
                    url = ("%*private-servers-api-v2/v2/private-servers/%*/members"):format(Url.APIS_URL, a1),
                    body = {friendsAllowed = a2},
                    network = network,
                    decode = decodeFriendsAllowed,
                }))
            )):andThen(
                function(a1) -- Line: 104; upvalues: u11 (upval), u4 (val); types: a1: boolean
                    u11.setMutation(
                        u4,
                        {friendsAllowed = a1}
                    )

                    u11.commitMutation(u4)

                    return a1
                end,
                function(a1) -- Line: 108; upvalues: u11 (upval), u4 (val), Promise (upval)
                    u11.clearMutation(u4)
                    return Promise.reject(a1)
                end
            )
        end,
        needsMemberAdd = function(a1, a2) -- Line: 117; upvalues: u11 (val), u13 (val); types: a1: number, a2: number
            local v1 = tostring(a1)
            local v2 = u11.getOptimisticCachedItem(v1).data(false)
            local v3 = u13[v1]

            if v2 ~= nil and not v2.friendsAllowed and v2.memberUserIds ~= nil then
                if v3 and v3[a2] then
                    return false
                end

                return table.find(v2.memberUserIds, a2) == nil
            end

            return false
        end,
        addMember = function(a1, a2)
            -- Line: 132
            -- upvalues: HttpClient (upval), Url (upval), network (val), Promise (upval), u13 (val)
            -- types: a1: number, a2: number
            return (HttpClient.asPromise(
                (HttpClient.fetch({
                    method = "PATCH",
                    analyticsKey = "private-servers-api-v2.members.patch",
                    url = ("%*private-servers-api-v2/v2/private-servers/%*/members"):format(Url.APIS_URL, a1),
                    body = {add = {a2}},
                    network = network,
                    decode = function(a1) -- Line: 62; upvalues: a2 (val)
                        local add = if type(a1) ~= "table" then nil else a1.add

                        if type(add) == "table" then
                            for i, j in add do
                                if j.userId == a2 and type(j.outcome) == "string" then
                                    return j.outcome
                                end
                            end
                        end

                        error(("VIP server member add has no outcome for %*"):format(a2), 0)
                    end,
                }))
            )):andThen(function(a1_2)
                -- Line: 140
                -- upvalues: Promise (upval), a1 (val), u13 (upval), a2 (val)
                -- types: a1_2: string
                if a1_2 ~= "Added" and a1_2 ~= "AlreadyMember" then
                    return Promise.reject((("VIP server member add returned %*"):format(a1_2)))
                end

                local v1 = tostring(a1)
                local v2 = u13
                local v3 = u13[v1] or {}
                v2[v1] = v3
                v2 = u13[v1]
                v2[a2] = true

                return nil
            end)
        end,
        dispose = u11.dispose,
    }
end