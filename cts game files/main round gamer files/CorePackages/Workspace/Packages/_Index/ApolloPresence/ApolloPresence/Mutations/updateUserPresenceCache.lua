-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ApolloPresence.ApolloPresence.Mutations.updateUserPresenceCache
-- Decompile time: 0.72 ms

local ApolloPresence = script:FindFirstAncestor("ApolloPresence")
local Parent = ApolloPresence.Parent
local fragments = (require(Parent.ApolloLocalState)).fragments
local Formatters = require(ApolloPresence.Formatters)

return function(a1, a2) -- Line: 9; upvalues: fragments (val), Formatters (val)
    return (a1.cache:writeFragment({
        id = a1.cache:identify({__typename = "UserPresence", id = a2.id}),
        fragment = fragments.userPresenceAllFields,
        data = Formatters.formatUserPresence(a2),
    }))
end