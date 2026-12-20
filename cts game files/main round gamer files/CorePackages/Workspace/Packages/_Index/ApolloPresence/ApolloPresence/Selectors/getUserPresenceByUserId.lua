-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ApolloPresence.ApolloPresence.Selectors.getUserPresenceByUserId
-- Decompile time: 0.53 ms

local Parent = (script:FindFirstAncestor("ApolloPresence")).Parent
local fragments = require(Parent.ApolloLocalState).fragments

return function(a1, a2) -- Line: 11; upvalues: fragments (val)
    return (a1.cache:readFragment({
        id = a1.cache:identify({__typename = "UserPresence", id = a2.userId}),
        fragment = fragments.userPresenceAllFields,
    }))
end