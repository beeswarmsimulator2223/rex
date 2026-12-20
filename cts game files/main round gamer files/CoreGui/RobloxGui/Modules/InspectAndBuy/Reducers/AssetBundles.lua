-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Reducers.AssetBundles
-- Decompile time: 1.01 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Rodux = require(CorePackages.Packages.Rodux)
local Parent_2 = script.Parent.Parent
local SetAssetToBundlesMapping = require(Parent_2.Actions.SetAssetToBundlesMapping)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetAssetToBundlesMapping.name] = function(a1, a2) -- Line: 19; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {[(tostring(a2.assetId))] = a2.bundleIds}
    )
end

return createReducer(
    {},
    v1
)