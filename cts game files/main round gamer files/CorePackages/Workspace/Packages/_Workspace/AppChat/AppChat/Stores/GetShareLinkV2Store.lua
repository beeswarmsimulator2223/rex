-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetShareLinkV2Store
-- Decompile time: 0.55 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Signals = require(Parent.Signals)
local createShareLinkV2Store = require(script.createShareLinkV2Store)

return Signals.createComputed(function(a1) -- Line: 8; upvalues: createShareLinkV2Store (val)
    return createShareLinkV2Store()
end)