-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.PlaceMedia.getPlaceMediaStore
-- Decompile time: 0.80 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local Signals = require(Parent.Signals)
local createPlaceMediaStore = require(script.Parent.createPlaceMediaStore)

return Signals.createComputed(function() -- Line: 8; upvalues: createPlaceMediaStore (val)
    return createPlaceMediaStore()
end)