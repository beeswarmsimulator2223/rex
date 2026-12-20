-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchaseRequest.Utils.createPurchasableItem
-- Decompile time: 2.47 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
require(BulkPurchaseApp.Store.Types)
require(script.Parent.Parent.BulkPurchaseRequestItem)

local getThumbnailUrl = require(BulkPurchaseApp.Utils.getThumbnailUrl)
local FFlagBulkPurchaseEnablePurchaseOptions = require(BulkPurchaseApp.Flags.FFlagBulkPurchaseEnablePurchaseOptions)
local FFlagBulkPurchaseUsesPurchaseOptionDiscount = require(BulkPurchaseApp.Flags.FFlagBulkPurchaseUsesPurchaseOptionDiscount)

local function getTimedOptionDays(a1) -- Line: 16; types: a1: table
    local v1

    for i, j in a1 do
        if j.purchaseOptionType == "timedOption" and j.durationInSeconds then
            v1 = math.floor(j.durationInSeconds / 86400)

            if v1 > 0 then
                return v1
            end

            return nil
        end
    end

    return nil
end

return function(a1)
    -- Line: 29
    -- upvalues: FFlagBulkPurchaseEnablePurchaseOptions (val), getTimedOptionDays (val)
    -- upvalues: FFlagBulkPurchaseUsesPurchaseOptionDiscount (val), getThumbnailUrl (val)
    local v1 = if not FFlagBulkPurchaseEnablePurchaseOptions then
        nil
    else
        if not a1.purchaseOptions then nil else getTimedOptionDays(a1.purchaseOptions)
    local priceRobux = a1.priceRobux
    local originalPrice = nil

    if not FFlagBulkPurchaseUsesPurchaseOptionDiscount then
        originalPrice = a1.discountInformation and a1.discountInformation.originalPrice
    elseif a1.purchaseOptions then
        local v2 = a1.purchaseOptions[1]

        if v2 then
            if v2.priceRobux ~= nil then
                priceRobux = v2.priceRobux
            end

            if v2.discountInformation then
                originalPrice = v2.discountInformation.originalPrice
            end
        end
    end

    return {
        id = a1.id,
        cost = priceRobux,
        name = a1.name,
        image = getThumbnailUrl(a1.id, a1.type),
        originalPrice = originalPrice,
        timedOptionDays = v1,
    }
end