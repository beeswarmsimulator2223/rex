-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ApolloPresence.ApolloPresence.Mutations.createUserPresenceCache
-- Decompile time: 0.74 ms

local ApolloPresence = script:FindFirstAncestor("ApolloPresence")
local Parent = ApolloPresence.Parent
local fragments = (require(Parent.ApolloLocalState)).fragments
local Cryo = require(Parent.Cryo)
local Formatters = require(ApolloPresence.Formatters)

return function(a1, a2) -- Line: 11; upvalues: Cryo (val), Formatters (val), fragments (val)
    return (a1.cache:writeFragment({
        data = Cryo.Dictionary.join(
            {__typename = "UserPresence"},
            Formatters.formatUserPresence(a2)
        ),
        fragment = fragments.userPresenceAllFields,
    }))
end