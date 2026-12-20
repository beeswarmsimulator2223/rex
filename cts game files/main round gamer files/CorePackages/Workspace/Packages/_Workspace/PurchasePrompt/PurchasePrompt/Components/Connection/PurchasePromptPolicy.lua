-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.Connection.PurchasePromptPolicy
-- Decompile time: 1.05 ms

local Parent = (script:FindFirstAncestor("PurchasePrompt")).Parent
local PolicyProvider = require(Parent.PurchasePromptDeps).PolicyProvider
local v1 = PolicyProvider.withGetPolicyImplementation((PolicyProvider.GetPolicyImplementations.MemStorageService("app-policy")))

function v1.Mapper(a1) -- Line: 9
    return {}
end

return v1