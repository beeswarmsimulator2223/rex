-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.GetMomentDetailsStore
-- Decompile time: 0.63 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Signals = require(Parent.Signals)
local createMomentDetailsStore = require(script.createMomentDetailsStore)

return Signals.createComputed(function(a1) -- Line: 9; upvalues: createMomentDetailsStore (val)
    return createMomentDetailsStore()
end)