-- Script path: game:GetService("CorePackages").Packages._Index.UrlBuilder.UrlBuilder.UrlPatterns.EconomyUrlPatterns
-- Decompile time: 0.98 ms

return function(a1) -- Line: 1
    return {
        paymentsGateway = {
            getUpsellProduct = a1.fromString("apis:payments-gateway/v1/products/get-upsell-product"),
            preparePayment = a1.fromString("apis:payments-gateway/v1/prepare-payment"),
            checkUserPurchaseSettings = a1.fromString("apis:payments-gateway/v1/check-user-purchase-settings"),
        },
        purchaseWarning = {
            getPurchaseWarning = function(a1_2, a2, a3) -- Line: 9; upvalues: a1 (val); types: a1_2: string?, a2: number?, a3: boolean?
                local v1

                if a1_2 ~= nil then
                    v1 = string.format("%s?mobileProductId=%s", "apis:purchase-warning/v1/purchase-warnings", a1_2)

                    if a3 then
                        v1 = string.format("%s&is13To17ScaryModalEnabled=True", v1)
                    end

                    return a1.fromString(v1)()
                end

                if a2 == nil then
                    warn(string.format("%s - Invalid parameters, needs mobileProductId or productId", (tostring(script.Name))))
                    return nil
                end

                v1 = string.format("%s?productId=%d", "apis:purchase-warning/v1/purchase-warnings", a2)

                if a3 then
                    v1 = string.format("%s&is13To17ScaryModalEnabled=True", v1)
                end

                return a1.fromString(v1)()
            end,
            ackPurchaseWarning = a1.fromString("apis:purchase-warning/v1/purchase-warnings/acknowledge"),
        },
        vngPayments = {getVngShopUrl = a1.fromString("apis:vng-payments/v1/getVngShopUrl")},
        info = {
            developerProduct = a1.fromString("www:developer-product/{universeId}/product/{productId}"),
        },
    }
end