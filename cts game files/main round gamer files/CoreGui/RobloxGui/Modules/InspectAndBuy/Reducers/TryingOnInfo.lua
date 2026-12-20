-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Reducers.TryingOnInfo
-- Decompile time: 0.98 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Parent_2 = script.Parent.Parent
local SetTryingOnInfo = require(Parent_2.Actions.SetTryingOnInfo)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetTryingOnInfo.name] = function(a1, a2) -- Line: 13
    return {tryingOn = a2.tryingOn, assetId = a2.assetId, assetTypeId = a2.assetTypeId}
end

return createReducer(
    {tryingOn = false},
    v1
)