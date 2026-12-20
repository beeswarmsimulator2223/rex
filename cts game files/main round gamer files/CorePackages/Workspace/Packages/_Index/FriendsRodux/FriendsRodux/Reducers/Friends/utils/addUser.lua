-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.utils.addUser
-- Decompile time: 0.56 ms

local Parent = (script:FindFirstAncestor("FriendsRodux")).Parent
local llama = require(Parent.llama)

return function(a1, a2) -- Line: 5; upvalues: llama (val)
    if not a1 then
        return {a2}
    end

    if not llama.List.find(a1, a2) then
        return llama.List.join(
            a1,
            {a2}
        )
    end

    return a1
end