-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Stores.GetUploadStore
-- Decompile time: 0.79 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local Signals = require(Parent.Signals)
local createUploadStore = require(script.createUploadStore)

return Signals.createComputed(function(a1) -- Line: 7; upvalues: createUploadStore (val)
    return createUploadStore()
end)