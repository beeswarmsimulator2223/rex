-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Store.Actions.BulkPurchaseRefreshed
-- Decompile time: 0.74 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local Rodux = require(Parent.Rodux)

require(BulkPurchaseApp.Store.Types)

local FFlagAXAddOffersToBulkPurchase = require(BulkPurchaseApp.Flags.FFlagAXAddOffersToBulkPurchase)

return Rodux.makeActionCreator(
    "BulkPurchaseRefreshed",
    function(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 25
        -- upvalues: FFlagAXAddOffersToBulkPurchase (val)
        -- types: a1: table, a3: number, a4: number
        return {
            itemData = a1,
            balance = a3,
            totalCost = a4,
            orderRequest = a2,
            options = a5,
            discountInformation = a6,
            offerData = if not FFlagAXAddOffersToBulkPurchase then nil else a7,
        }
    end
)