-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Hooks.useShouldFetchCartPricingForPurchasePrompt
-- Decompile time: 3.36 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)
local useNavigation = require(Parent.Navigation).useNavigation
local ItemRestrictions = AvatarExperienceCommon.Enums.ItemRestrictions
local AvatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local useHasAtLeastOneCatalogOffer = require(script.Parent.useHasAtLeastOneCatalogOffer)

local function isFree(a1) -- Line: 54; types: a1: table
    local priceInRobux = a1.priceInRobux
    local v1 = true

    if priceInRobux ~= nil then
        v1 = priceInRobux <= 0
    end

    return v1
end

local function isLimitedCollectible(a1) -- Line: 59; upvalues: ItemRestrictions (val); types: a1: table
    local itemRestrictions = a1.itemRestrictions

    if itemRestrictions == nil then
        return false
    end

    local v1 = true

    if itemRestrictions[ItemRestrictions.Limited] ~= true then
        v1 = true

        if itemRestrictions[ItemRestrictions.LimitedUnique] ~= true then
            v1 = itemRestrictions[ItemRestrictions.Collectible] == true
        end
    end

    return v1
end

return function(a1)
    -- Line: 69
    -- upvalues: useHasAtLeastOneCatalogOffer (val), useNavigation (val), AvatarExperienceFlags (val)
    -- upvalues: ItemRestrictions (val), AvatarScreen (val)
    -- types: a1: table?
    local v1
    local v2 = useHasAtLeastOneCatalogOffer()
    local v3 = useNavigation()

    if a1 == nil then
        return false
    end

    if AvatarExperienceFlags.FFlagPurchasePromptCartPricingSkipFreeItems then
        local priceInRobux = a1.priceInRobux
        v1 = true

        if priceInRobux ~= nil then
            v1 = priceInRobux <= 0
        end

        if v1 then
            return false
        end
    end

    if AvatarExperienceFlags.FFlagPurchasePromptCartPricingSkipLimitedCollectibles then
        local itemRestrictions = a1.itemRestrictions

        if itemRestrictions ~= nil then
            v1 = true

            if itemRestrictions[ItemRestrictions.Limited] ~= true then
                v1 = true

                if itemRestrictions[ItemRestrictions.LimitedUnique] ~= true then
                    v1 = itemRestrictions[ItemRestrictions.Collectible] == true
                end
            end
        else
            v1 = false
        end

        if v1 then
            return false
        end
    end

    if v3 and v3.state then
        if v3.state.routeName == AvatarScreen.TryOnItem then
            return true
        end

        if v3.state.params and v3.state.params.fromProfile then
            return true
        end

        if AvatarExperienceFlags.FFlagPurchasePromptCartPricingRequireOffer and not v2 then
            return false
        end

        return true
    end

    if AvatarExperienceFlags.FFlagPurchasePromptCartPricingRequireOffer and not v2 then
        return false
    end

    return true
end