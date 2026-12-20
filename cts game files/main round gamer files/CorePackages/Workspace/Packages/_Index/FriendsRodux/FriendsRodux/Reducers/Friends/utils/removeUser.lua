-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.utils.removeUser
-- Decompile time: 0.57 ms

local Parent = (script:FindFirstAncestor("FriendsRodux")).Parent
local llama = require(Parent.llama)

return function(a1, a2) -- Line: 5; upvalues: llama (val)
    return llama.List.removeValue(
        a1 or {},
        a2
    )
end