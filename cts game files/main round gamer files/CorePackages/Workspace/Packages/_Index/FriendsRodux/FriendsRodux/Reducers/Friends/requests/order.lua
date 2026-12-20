-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.requests.order
-- Decompile time: 3.57 ms

local FriendsRodux = script:FindFirstAncestor("FriendsRodux")
local Parent = FriendsRodux.Parent
local Rodux = require(Parent.Rodux)

require(FriendsRodux.roduxFriendsTypes)

local u12 = {}

local function parkTrailingScores(a1, a2) -- Line: 37; types: a2: table
    local v1 = {}

    for i, v in ipairs(a2) do
        v1[(tostring(v.id))] = true
    end

    local v2 = {}

    for k, i2 in pairs(
        if not a1 then {} else if not a1.requestsById then {} else a1.requestsById
    ) do
        if not v1[k] then
            table.insert(
                v2,
                {userId = k, score = i2}
            )
        end
    end

    table.sort(
        v2,
        function(a1, a2) -- Line: 52; types: a1: table, a2: table
            return a1.score < a2.score
        end
    )

    local v3 = {}

    for i3, j in ipairs(v2) do
        v3[j.userId] = #a2 + i3
    end

    return v3, #v2
end

return function(a1) -- Line: 66; upvalues: Rodux (val), u12 (val), parkTrailingScores (val)
    local friendsNetworking = a1.friendsNetworking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[friendsNetworking.GetFriendRequests.Succeeded.name] = function(a1, a2)
        -- Line: 70
        -- upvalues: parkTrailingScores (upval)
        local id_2, v1, v2, v3
        local v4 = 0
        local v5 = a1

        if a2.queryArgs and a2.queryArgs.cursor == nil then
            v2, v3 = parkTrailingScores(a1, a2.responseBody.data)
            v5 = {requestsById = v2}
            v4 = v3
        end

        v2 = v5
        v3 = v2.count or 0
        local requestsById = if not v2.requestsById then {} else v2.requestsById
        local data = a2.responseBody.data
        local nextPageCursor = a2.responseBody.nextPageCursor

        if nextPageCursor == v2.lastCursor and nextPageCursor ~= nil then
            return v2
        end

        for i, v in ipairs(data) do
            v1 = v3 + i

            if not requestsById[tostring(v.id)] then
                id_2 = v.id
                requestsById[tostring(id_2)] = v1
            end
        end

        return {
            count = v3 + #data + v4,
            lastCursor = nextPageCursor,
            requestsById = requestsById,
        }
    end

    return createReducer(u12, v1)
end