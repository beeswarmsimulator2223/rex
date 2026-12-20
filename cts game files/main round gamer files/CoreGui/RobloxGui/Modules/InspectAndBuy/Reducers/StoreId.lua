-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Reducers.StoreId
-- Decompile time: 0.86 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Parent_2 = script.Parent.Parent
local UpdateStoreId = require(Parent_2.Actions.UpdateStoreId)
local u16 = 0
local createReducer = Rodux.createReducer
local v1 = {}

v1[UpdateStoreId.name] = function(a1, a2) -- Line: 11; upvalues: u16 (ref)
    u16 = u16 + 1
    return (tostring(u16))
end

return (createReducer("0", v1))