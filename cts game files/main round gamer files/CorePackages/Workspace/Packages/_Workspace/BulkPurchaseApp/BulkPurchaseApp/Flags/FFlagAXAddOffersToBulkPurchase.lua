-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Flags.FFlagAXAddOffersToBulkPurchase
-- Decompile time: 0.72 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local FFlagAXAddPlusUpsellToBulkPurchase = require(BulkPurchaseApp.Flags.FFlagAXAddPlusUpsellToBulkPurchase)

return game:DefineFastFlag("AXAddOffersToBulkPurchase", false)
    and FFlagAXAddPlusUpsellToBulkPurchase
        and game:GetEngineFeature("PromptBulkPurchaseRequestedV3EventEnabled")
            and game:GetEngineFeature("BulkPurchaseOffersEnabled")