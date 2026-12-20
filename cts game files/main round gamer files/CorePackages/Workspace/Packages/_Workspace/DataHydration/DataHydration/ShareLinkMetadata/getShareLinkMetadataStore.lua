-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.ShareLinkMetadata.getShareLinkMetadataStore
-- Decompile time: 0.72 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createShareLinkMetadataStore = require(script.Parent.createShareLinkMetadataStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createShareLinkMetadataStore (val)
    return createShareLinkMetadataStore()
end)