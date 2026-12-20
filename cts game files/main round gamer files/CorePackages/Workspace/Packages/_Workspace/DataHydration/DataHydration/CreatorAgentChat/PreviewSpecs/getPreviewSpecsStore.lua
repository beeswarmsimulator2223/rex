-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.PreviewSpecs.getPreviewSpecsStore
-- Decompile time: 0.63 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createPreviewSpecsStore = require(script.Parent.createPreviewSpecsStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createPreviewSpecsStore (val)
    return createPreviewSpecsStore()
end)