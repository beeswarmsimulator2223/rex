-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.PlaceVersionHistory.getPlaceVersionHistoryStore
-- Decompile time: 0.70 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createPlaceVersionHistoryStore = require(script.Parent.createPlaceVersionHistoryStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createPlaceVersionHistoryStore (val)
    return createPlaceVersionHistoryStore()
end)