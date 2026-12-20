-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Stores.GetMomentsCapabilities
-- Decompile time: 0.61 ms

local Parent = (script:FindFirstAncestor("MomentsCommon")).Parent
local Signals = require(Parent.Signals)
local createMomentsCapabilities = require(script.createMomentsCapabilities)

return Signals.createComputed(function(a1) -- Line: 13; upvalues: createMomentsCapabilities (val)
    return createMomentsCapabilities()
end)