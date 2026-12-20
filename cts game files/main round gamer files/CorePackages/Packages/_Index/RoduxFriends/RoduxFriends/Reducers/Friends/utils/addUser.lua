-- Script path: game:GetService("CorePackages").Packages._Index.RoduxFriends.RoduxFriends.Reducers.Friends.utils.addUser
-- Decompile time: 0.54 ms

local Parent = (script:FindFirstAncestor("RoduxFriends")).Parent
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