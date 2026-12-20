-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.utils.removeTargetUserFriendshipInStore
-- Decompile time: 1.29 ms

local Parent = (script:FindFirstAncestor("FriendsRodux")).Parent
local llama = require(Parent.llama)
local removeUser = require(script.Parent.removeUser)

return function(a1, a2) -- Line: 9; upvalues: llama (val), removeUser (val)
    local v1 = tostring(a2.additionalData.currentUserId)
    local v2 = tostring(a2.namedIds.users)
    local join = llama.Dictionary.join
    local v3 = {}
    v3[v1] = (removeUser(a1[v1], v2))
    v3[v2] = (removeUser(a1[v2], v1))
    local v4 = join(a1, v3)
    v4[v2] = nil

    return v4
end