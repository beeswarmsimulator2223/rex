-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchaseRequest.Utils.selectBulkPurchaseRequestState
-- Decompile time: 1.73 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
require(BulkPurchaseApp.Store.Types)

local PurchasableStateEnum = require(BulkPurchaseApp.Enums.PurchasableStateEnum)
local createPurchasableItem = require(script.Parent.createPurchasableItem)
local createOwnedItem = require(script.Parent.createOwnedItem)
local createUnpurchasableItem = require(script.Parent.createUnpurchasableItem)
local FFlagAXAddPlusUpsellToBulkPurchase = require(BulkPurchaseApp.Flags.FFlagAXAddPlusUpsellToBulkPurchase)
local FFlagAXAddOffersToBulkPurchase = require(BulkPurchaseApp.Flags.FFlagAXAddOffersToBulkPurchase)

return function(a1)
    -- Line: 14
    -- upvalues: PurchasableStateEnum (val), createPurchasableItem (val), createOwnedItem (val)
    -- upvalues: createUnpurchasableItem (val), FFlagAXAddOffersToBulkPurchase (val)
    -- upvalues: FFlagAXAddPlusUpsellToBulkPurchase (val)
    local v1 = {}
    local v2 = {}
    local v3 = {}

    if a1.itemData then
        for i, j in a1.itemData do
            if j.purchasableState ~= PurchasableStateEnum.Purchasable then
                table.insert(v3, (createUnpurchasableItem(j)))
            else
                table.insert(v1, (createPurchasableItem(j)))

                if j.ownedCount and 0 < j.ownedCount then
                    table.insert(v2, (createOwnedItem(j)))
                end
            end
        end
    end

    return {
        totalCost = a1.totalCost or 0,
        items = v1,
        ownedItems = v2,
        unpurchasableItems = v3,
        balance = a1.balance or 0,
        discountInformation = a1.discountInformation,
        offerData = if not FFlagAXAddOffersToBulkPurchase then nil else a1.offerData,
        disablePurchase = if not FFlagAXAddPlusUpsellToBulkPurchase then nil else a1.disablePurchase,
    }
end