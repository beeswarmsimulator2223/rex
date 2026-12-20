-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Actions.SetItemBeingPurchased
-- Decompile time: 1.41 ms

local CorePackages = game:GetService("CorePackages")
local makeActionCreator = (require(CorePackages.Packages.Rodux)).makeActionCreator
local Parent_2 = script.Parent.Parent
local FFlagAXIaBSinglePurchaseUnifiedEvents = require(Parent_2.Flags.FFlagAXIaBSinglePurchaseUnifiedEvents)

return makeActionCreator(
    script.Name,
    function(a1, a2, a3) -- Line: 11; upvalues: FFlagAXIaBSinglePurchaseUnifiedEvents (val)
        return {
            itemId = a1,
            itemType = a2,
            resalePrice = if not FFlagAXIaBSinglePurchaseUnifiedEvents then nil else a3,
        }
    end
)