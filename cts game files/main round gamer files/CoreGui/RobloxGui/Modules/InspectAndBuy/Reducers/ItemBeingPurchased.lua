-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Reducers.ItemBeingPurchased
-- Decompile time: 0.98 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Parent = script.Parent.Parent
local SetItemBeingPurchased = require(Parent.Actions.SetItemBeingPurchased)
local FFlagAXIaBSinglePurchaseUnifiedEvents = require(Parent.Flags.FFlagAXIaBSinglePurchaseUnifiedEvents)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetItemBeingPurchased.name] = function(a1, a2) -- Line: 14; upvalues: FFlagAXIaBSinglePurchaseUnifiedEvents (val)
    return {
        itemType = a2.itemType,
        itemId = a2.itemId,
        resalePrice = if not FFlagAXIaBSinglePurchaseUnifiedEvents then nil else a2.resalePrice,
    }
end

return createReducer(
    {},
    v1
)