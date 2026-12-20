-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Utils.meetsBundlePrerequisites
-- Decompile time: 11.06 ms

local Parent = script.Parent.Parent
local Players = game:GetService("Players")
local Constants = require(Parent.Misc.Constants)
local PurchaseError = require(Parent.Enums.PurchaseError)
local SaleLocationType = Constants.SaleLocationType

local function isSoldInUniverse(a1, a2) -- Line: 18; upvalues: SaleLocationType (val); types: a2: number
    local v1

    if type(a1) ~= "table" then
        return true
    end

    local saleLocationType = a1.saleLocationType

    if saleLocationType == SaleLocationType.ShopOnly then
        return false
    end

    if saleLocationType ~= SaleLocationType.ExperiencesById
        and saleLocationType ~= SaleLocationType.ShopAndExperiencesById then
        if saleLocationType ~= SaleLocationType.ExperiencesDevApiOnly then
            return true
        end

        local universeIds = a1.universeIds
        v1 = true

        if type(universeIds) == "table" then
            v1 = true

            if #universeIds ~= 0 then
                v1 = table.find(universeIds, a2) ~= nil
            end
        end

        return v1
    end

    local universeIds_2 = a1.universeIds
    v1 = true

    if type(universeIds_2) == "table" then
        v1 = table.find(universeIds_2, a2) ~= nil
    end

    return v1
end

return function(a1, a2, a3, a4, a5)
    -- Line: 46
    -- upvalues: PurchaseError (val), isSoldInUniverse (val), Players (val)
    -- types: a3: number?, a5: table?
    local universeId, v1, v2, v3, v4, v5, v6
    local collectibleItemDetail = a1.collectibleItemDetail
    local v7 = collectibleItemDetail

    if v7 then
        v7 = false

        if collectibleItemDetail.collectibleItemId ~= nil then
            v7 = collectibleItemDetail.collectibleItemId ~= ""
        end
    end

    local v8 = collectibleItemDetail

    if v8 then
        v8 = false

        if collectibleItemDetail.collectibleItemType ~= nil then
            v8 = collectibleItemDetail.collectibleItemType == "Limited"
        end
    end

    if not v7 then
        if a4 then
            return false, PurchaseError.AlreadyOwn
        end

        v1, v4, v3, v2 = a1, a5, a3, a2
        v5 = if not v7 then
            v1.product and v1.product.isForSale
        else
            collectibleItemDetail.saleStatus == "OnSale"
        v6 = v7

        if v6 then
            v6 = false

            if collectibleItemDetail.lowestAvailableResaleProductId ~= nil then
                v6 = collectibleItemDetail.lowestAvailableResaleProductId ~= ""
            end
        end

        if not v5 and not v6 then
            return false, PurchaseError.NotForSale
        end

        universeId = if not v4 then nil else v4.universeId

        if universeId ~= nil
            and v7
            and not v6
            and not isSoldInUniverse(collectibleItemDetail.saleLocation, universeId) then
            return false, PurchaseError.NotForSaleHere
        end

        if v3 ~= nil and v2.robux ~= nil and v2.robux < v3 then
            return false, PurchaseError.NotEnoughRobux
        end

        if v1.itemRestrictions ~= nil then
            for i, j in v1.itemRestrictions do
                if j == "ThirteenPlus" then
                    if not Players.LocalPlayer:GetUnder13() then
                        break
                    end

                    return false, PurchaseError.Under13
                end
            end
        end

        return true, nil
    end

    if not v8 then
        if a4 then
            return false, PurchaseError.AlreadyOwn
        end
    end

    v1, v4, v3, v2 = a1, a5, a3, a2
    v5 = if not v7 then
        v1.product and v1.product.isForSale
    else
        collectibleItemDetail.saleStatus == "OnSale"
    v6 = v7

    if v6 then
        v6 = false

        if collectibleItemDetail.lowestAvailableResaleProductId ~= nil then
            v6 = collectibleItemDetail.lowestAvailableResaleProductId ~= ""
        end
    end

    if not v5 and not v6 then
        return false, PurchaseError.NotForSale
    end

    universeId = if not v4 then nil else v4.universeId

    if universeId ~= nil
        and v7
        and not v6
        and not isSoldInUniverse(collectibleItemDetail.saleLocation, universeId) then
        return false, PurchaseError.NotForSaleHere
    end

    if v3 ~= nil and v2.robux ~= nil and v2.robux < v3 then
        return false, PurchaseError.NotEnoughRobux
    end

    if v1.itemRestrictions ~= nil then
        for k, n in v1.itemRestrictions do
            if n == "ThirteenPlus" then
                if not Players.LocalPlayer:GetUnder13() then
                    break
                end

                return false, PurchaseError.Under13
            end
        end
    end

    return true, nil
end