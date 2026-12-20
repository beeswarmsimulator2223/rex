-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.utils.setFriendshipsInStore
-- Decompile time: 2.38 ms

local Parent = (script:FindFirstAncestor("FriendsRodux")).Parent
local llama = require(Parent.llama)
local addUser = require(script.Parent.addUser)
local removeUser = require(script.Parent.removeUser)

function difference(a1, a2) -- Line: 8
    local v1 = {}

    for k, v in pairs(a1) do
        v1[v] = true
    end

    for k2, i in pairs(a2) do
        v1[i] = nil
    end

    local v2 = {}
    local v3 = 0

    for k3, j in pairs(a1) do
        if v1[j] then
            v3 = v3 + 1
            v2[v3] = j
        end
    end

    return v2
end

return function(a1, a2) -- Line: 33; upvalues: llama (val), addUser (val), removeUser (val)
    local join, join_2, v1
    local v2 = tostring(a2.namedIds.users)
    local v3 = a1[v2] or {}
    local v4 = llama.List.map(
        llama.Dictionary.values(a2.responseBody.data),
        function(a1) -- Line: 37
            return (tostring(a1.id))
        end
    )
    local v5 = difference(v4, v3)
    local v6 = difference(v3, v4)
    local v7 = a1

    for k, v in pairs(v5) do
        join_2 = llama.Dictionary.join
        v1 = {}
        v1[v2] = (addUser(v7[v2], v))
        v1[v] = (addUser(v7[v], v2))
        v7 = join_2(v7, v1)
    end

    for k2, i in pairs(v6) do
        join = llama.Dictionary.join
        v1 = {}
        v1[v2] = (removeUser(v7[v2], i))
        v1[i] = (removeUser(v7[i], v2))
        v7 = join(v7, v1)
    end

    for k3, j in pairs(v7) do
        if llama.isEmpty(j) then
            v7[k3] = nil
        end
    end

    return v7
end