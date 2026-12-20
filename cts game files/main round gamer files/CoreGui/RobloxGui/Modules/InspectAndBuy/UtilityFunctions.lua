-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.UtilityFunctions
-- Decompile time: 2.83 ms

local Parent = script.Parent
local Constants = require(Parent.Constants)
local GetFFlagIBEnableCollectiblesSystemSupport = require(Parent.Flags.GetFFlagIBEnableCollectiblesSystemSupport)
local u9 = {}

function u9.getBundleId(a1) -- Line: 9
    if a1.parentBundleId ~= nil then
        return a1.parentBundleId
    end

    return nil
end

function u9.isCollectibles(a1) -- Line: 17; upvalues: Constants (val)
    return a1
        and a1.productType and a1.productType == Constants.ProductType.CollectibleItem
end

function u9.hasLimitedQuantity(a1) -- Line: 21; upvalues: GetFFlagIBEnableCollectiblesSystemSupport (val)
    if not a1 then
        return nil
    end

    local isLimited = a1.isLimited
    local isLimitedUnique = if not GetFFlagIBEnableCollectiblesSystemSupport() then
        nil
    else
        a1.isLimitedUnique
    local collectibleIsLimited = a1.collectibleIsLimited

    return isLimited or isLimitedUnique or collectibleIsLimited
end

function u9.isLimited1Point0(a1) -- Line: 34
    if not a1 then
        return nil
    end

    return a1.isLimited or a1.isLimitedUnique
end

function u9.isLimited1Point0_LimitedUnique(a1) -- Line: 43
    if not a1 then
        return nil
    end

    return a1.isLimitedUnique
end

function u9.isLimited2Point0_Or_LimitedCollectible(a1) -- Line: 52
    if not a1 then
        return nil
    end

    return a1.collectibleIsLimited
end

function u9.isUnlimitedCollectibleAsset(a1, a2) -- Line: 61; upvalues: u9 (val), Constants (val); types: a1: string?
    if a1 and a2 then
        local v1 = not u9.hasLimitedQuantity(a2)
        local v2 = a2.productType == Constants.ProductType.CollectibleItem
        local v3 = a1 == Constants.ItemType.Asset

        return v1 and v2 and v3
    end

    return nil
end

function u9.isLimitedBundle(a1, a2) -- Line: 73; upvalues: Constants (val); types: a1: string?
    if a1 and a2 then
        local collectibleIsLimited = a2.collectibleIsLimited
        local v1 = a1 == Constants.ItemType.Bundle

        return collectibleIsLimited and v1
    end

    return nil
end

function u9.isUnlimitedCollectibleBundle(a1, a2) -- Line: 84; upvalues: Constants (val); types: a1: string?
    if a1 and a2 then
        local v1 = not a2.collectibleIsLimited
        local v2 = a2.productType == Constants.ProductType.CollectibleItem
        local v3 = a1 == Constants.ItemType.Bundle

        return v1 and v2 and v3
    end

    return nil
end

function u9.isLimitedCollectible(a1) -- Line: 96; upvalues: u9 (val), Constants (val)
    if not a1 then
        return nil
    end

    local v1 = u9.hasLimitedQuantity(a1)
    local v2 = a1.productType == Constants.ProductType.CollectibleItem

    return v1 and v2
end

return u9