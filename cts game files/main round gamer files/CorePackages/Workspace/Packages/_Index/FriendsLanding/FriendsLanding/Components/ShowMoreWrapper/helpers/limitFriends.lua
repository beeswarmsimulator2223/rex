-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.ShowMoreWrapper.helpers.limitFriends
-- Decompile time: 0.59 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local dependencies = require(FriendsLanding.dependencies)
local llama = dependencies.llama
local t = dependencies.t

return function(a1, a2) -- Line: 6; upvalues: t (val), llama (val)
    assert((t.table(a2)))
    assert((t.number(a1)))

    return llama.List.filter(
        a2,
        function(a1_2, a2) -- Line: 10; upvalues: a1 (val)
            return a2 <= a1
        end
    )
end