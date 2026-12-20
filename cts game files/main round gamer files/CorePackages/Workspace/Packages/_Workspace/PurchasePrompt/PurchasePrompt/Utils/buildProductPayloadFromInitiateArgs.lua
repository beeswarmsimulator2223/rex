-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.buildProductPayloadFromInitiateArgs
-- Decompile time: 7.77 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local ProductTypeEnum = require(PurchasePrompt.types).ProductTypeEnum
local FFlagLuaAppsEnablePromptVIPServerPurchase = (require(PurchasePrompt.Parent.SharedFlags)).FFlagLuaAppsEnablePromptVIPServerPurchase

return function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 12
    -- upvalues: ProductTypeEnum (val), FFlagLuaAppsEnablePromptVIPServerPurchase (val)
    -- types: a3: boolean?, a4: boolean?, a5: string?, a6: string?, a7: string?, a8: string?, a9: string?, a10: number?
    local v1 = a11 or {}

    if a2 == Enum.InfoType.Asset then
        return {
            kind = ProductTypeEnum.Asset,
            id = tostring(a1),
            equipIfPurchased = a3 or false,
            isRobloxPurchase = a4 or false,
            idempotencyKey = a5 or "",
            purchaseAuthToken = a6 or "",
            collectibleItemId = a7 or "",
            collectibleItemInstanceId = a8 or "",
            collectibleProductId = a9 or "",
            expectedPrice = a10 or 0,
        }
    end

    if a2 == Enum.InfoType.GamePass then
        return {kind = ProductTypeEnum.Gamepass, id = tostring(a1)}
    end

    if a2 == Enum.InfoType.Product then
        return {
            kind = ProductTypeEnum.Product,
            id = tostring(a1),
            equipIfPurchased = a3 or false,
        }
    end

    if a2 == Enum.InfoType.Bundle then
        return {
            kind = ProductTypeEnum.Bundle,
            id = tostring(a1),
            idempotencyKey = a5 or "",
            collectibleItemId = a7 or "",
            collectibleItemInstanceId = a8 or "",
            collectibleProductId = a9 or "",
            expectedPrice = a10 or 0,
        }
    end

    if a2 == ProductTypeEnum.Experience then
        return {
            kind = ProductTypeEnum.Experience,
            universeId = tostring(a1),
            experienceName = v1.name or "",
            experienceIconUrl = v1.imageUrl or "",
        }
    end

    if a2 ~= ProductTypeEnum.Look then
        if FFlagLuaAppsEnablePromptVIPServerPurchase and a2 == ProductTypeEnum.VIPServer then
            return {kind = ProductTypeEnum.VIPServer, universeId = a1}
        end

        return nil
    end

    local v2 = {salesLocationId = 0, kind = ProductTypeEnum.Look, id = tostring(a1)}
    local expectedPrice = v1.expectedPrice or a10 or 0
    v2.expectedPrice = expectedPrice
    v2.excludedAssetIds = {}
    v2.excludedBundleIds = {}

    return v2
end