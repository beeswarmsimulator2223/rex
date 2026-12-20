-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameProductInfoRodux.GameProductInfoRodux.GameProductInfo
-- Decompile time: 2.46 ms

local Parent = (script:FindFirstAncestor("GameProductInfoRodux")).Parent
local Result = require(Parent.Result)
local u9 = {}

function u9.new() -- Line: 18
    return {}
end

function u9.mock(a1) -- Line: 23; upvalues: u9 (val)
    local v1 = u9.new()
    v1.universeId = a1
    v1.isForSale = true
    v1.productId = 12345
    v1.price = 5
    v1.sellerId = 6789

    return v1
end

function u9.fromJsonData(a1) -- Line: 33; upvalues: Result (val), u9 (val)
    local v1 = false

    if type(a1.universeId) == "number" then
        v1 = false

        if type(a1.isForSale) == "boolean" then
            v1 = false

            if type(a1.productId) == "number" then
                v1 = false

                if type(a1.price) == "number" then
                    v1 = type(a1.sellerId) == "number"
                end
            end
        end
    end

    local v2 = false

    if a1.fiatPurchaseData ~= nil then
        v2 = false

        if type(a1.universeId) == "number" then
            v2 = type(a1.isForSale) == "boolean"
        end
    end

    if not v1 and not v2 then
        return Result.error("invalid data type")
    end

    local v3 = u9.new()
    v3.universeId = tostring(a1.universeId)
    v3.isForSale = a1.isForSale
    v3.productId = a1.productId
    v3.price = a1.price
    v3.sellerId = a1.sellerId

    if a1.fiatPurchaseData then
        v3.localizedFiatPrice = a1.fiatPurchaseData.localizedFiatPrice
        v3.fiatBasePriceId = a1.fiatPurchaseData.basePriceId
    end

    return Result.success(v3)
end

return u9