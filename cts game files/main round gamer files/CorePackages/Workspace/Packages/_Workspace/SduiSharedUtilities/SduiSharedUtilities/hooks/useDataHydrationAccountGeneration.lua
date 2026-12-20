-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.hooks.useDataHydrationAccountGeneration
-- Decompile time: 0.96 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local SignalsReact = require(Parent.SignalsReact)
local getSduiApiStore = require(SduiSharedUtilities.getSduiApiStore)

return function() -- Line: 7; upvalues: SignalsReact (val), getSduiApiStore (val)
    return SignalsReact.useSignalState(getSduiApiStore().getAccountGeneration)
end