-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Reducers.CollectibleResellableInstances
-- Decompile time: 1.26 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)
local Parent = script.Parent.Parent
local SetCollectibleResellableInstances = require(Parent.Actions.SetCollectibleResellableInstances)
local CollectibleInstance = require(Parent.Models.CollectibleInstance)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetCollectibleResellableInstances.name] = function(a1, a2)
    -- Line: 13
    -- upvalues: CollectibleInstance (val), Cryo (val)
    local v1
    local collectibleItemId = a2.collectibleItemId
    local v2 = {}

    for i, j in a2.collectibleItemInstances do
        v1 = CollectibleInstance.fromGetCollectibleItemInstances(j)
        v2[v1.collectibleInstanceId] = v1
    end

    return Cryo.Dictionary.join(
        a1,
        {[collectibleItemId] = v2}
    )
end

return createReducer(
    {},
    v1
)