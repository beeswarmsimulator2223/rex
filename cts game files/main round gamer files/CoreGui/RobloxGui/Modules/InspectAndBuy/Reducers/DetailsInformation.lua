-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Reducers.DetailsInformation
-- Decompile time: 1.07 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Parent_2 = script.Parent.Parent
local SetDetailsInformation = require(Parent_2.Actions.SetDetailsInformation)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetDetailsInformation.name] = function(a1, a2) -- Line: 12
    return {viewingDetails = a2.viewingDetails, assetId = a2.assetId}
end

return createReducer(
    {viewingDetails = false},
    v1
)