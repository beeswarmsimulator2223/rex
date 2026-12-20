-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetShareCountsStore
-- Decompile time: 0.82 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local Signals = require(Parent.Signals)
local createShareCountsStore = require(script.createShareCountsStore)

return Signals.createComputed(function() -- Line: 11; upvalues: createShareCountsStore (val)
    return createShareCountsStore()
end)