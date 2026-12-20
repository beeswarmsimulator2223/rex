-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetUsersStore
-- Decompile time: 1.08 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local Signals = require(Parent.Signals)
local createUsersStore = require(script.createUsersStore)

return Signals.createComputed(function(a1) -- Line: 7; upvalues: createUsersStore (val)
    return createUsersStore()
end)