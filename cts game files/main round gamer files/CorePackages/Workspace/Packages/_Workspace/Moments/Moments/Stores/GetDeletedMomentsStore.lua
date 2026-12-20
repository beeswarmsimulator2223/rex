-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetDeletedMomentsStore
-- Decompile time: 0.73 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local Signals = require(Parent.Signals)
local createDeletedMomentsStore = require(script.createDeletedMomentsStore)

return Signals.createComputed(function() -- Line: 7; upvalues: createDeletedMomentsStore (val)
    return createDeletedMomentsStore()
end)