-- Script path: game:GetService("CorePackages").Packages._Index.RoduxFriends.RoduxFriends.Reducers.Friends.utils.removeUser
-- Decompile time: 0.55 ms

local Parent = (script:FindFirstAncestor("RoduxFriends")).Parent
local llama = require(Parent.llama)

return function(a1, a2) -- Line: 5; upvalues: llama (val)
    return llama.List.removeValue(
        a1 or {},
        a2
    )
end