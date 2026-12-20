-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.PlaceDetails.getPlaceDetailsStore
-- Decompile time: 0.59 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createPlaceDetailsStore = require(script.Parent.createPlaceDetailsStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createPlaceDetailsStore (val)
    return createPlaceDetailsStore()
end)