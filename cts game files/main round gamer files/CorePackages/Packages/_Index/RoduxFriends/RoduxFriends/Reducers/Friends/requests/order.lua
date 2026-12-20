-- Script path: game:GetService("CorePackages").Packages._Index.RoduxFriends.RoduxFriends.Reducers.Friends.requests.order
-- Decompile time: 1.54 ms

local Parent = (script:FindFirstAncestor("RoduxFriends")).Parent
local Rodux = require(Parent.Rodux)
local u9 = {}

return function(a1) -- Line: 9; upvalues: Rodux (val), u9 (val)
    local friendsNetworking = a1.friendsNetworking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[friendsNetworking.GetFriendRequests.Succeeded.name] = function(a1, a2) -- Line: 13
        local id_2, v1
        local v2 = a1 or {}
        local v3 = v2.count or 0
        local requestsById = v2.requestsById or {}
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

        return {count = v3 + #data, lastCursor = nextPageCursor, requestsById = requestsById}
    end

    return createReducer(u9, v1)
end