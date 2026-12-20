-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Reducers.placeInfo
-- Decompile time: 1.28 ms

local CorePackages = game:GetService("CorePackages")
require(CorePackages.Packages.Cryo)

local Rodux = require(CorePackages.Packages.Rodux)
local Parent_2 = script.Parent.Parent
local SetPlaceInfo = require(Parent_2.Actions.SetPlaceInfo)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetPlaceInfo.name] = function(a1, a2) -- Line: 13
    return {name = a2.name, description = a2.description}
end

return createReducer(
    {name = "", description = ""},
    v1
)