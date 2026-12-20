-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Reducers.EquippedAssets
-- Decompile time: 1.11 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Parent_2 = script.Parent.Parent
local SetEquippedAssets = require(Parent_2.Actions.SetEquippedAssets)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetEquippedAssets.name] = function(a1, a2) -- Line: 11
    local v1 = {}

    for i, v in ipairs(a2.equippedAssets) do
        v1[(tostring(v.assetId))] = true
    end

    return v1
end

return createReducer(
    {},
    v1
)