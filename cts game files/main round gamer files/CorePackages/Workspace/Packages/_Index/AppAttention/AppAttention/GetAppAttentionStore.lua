-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppAttention.AppAttention.GetAppAttentionStore
-- Decompile time: 0.43 ms

local Parent = (script:FindFirstAncestor("AppAttention")).Parent
local Signals = require(Parent.Signals)
local createAppAttentionStore = require(script.Parent.createAppAttentionStore)

return Signals.createComputed(function(a1) -- Line: 11; upvalues: createAppAttentionStore (val)
    return createAppAttentionStore()
end)