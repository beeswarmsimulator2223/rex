-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ExperienceStoreServerDrivenUi.ExperienceStoreServerDrivenUi.Utils.reportMissingGameItemFields
-- Decompile time: 4.08 ms

local v1
local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local Parent = ExperienceStoreServerDrivenUi.Parent

require(Parent.DataHydration)

local GameItemDetailsMissingFieldCounter = require(ExperienceStoreServerDrivenUi.Events.GameItemDetailsMissingFieldCounter)
local GameItemType = require(ExperienceStoreServerDrivenUi.Utils.GameItemType)
local logCounter = require(ExperienceStoreServerDrivenUi.Utils.logCounter)

local function getRequiredFields(a1, a2) -- Line: 28; upvalues: GameItemType (val); types: a2: table
    local v1, v2
    local hydration_data = a2.hydration_data

    if hydration_data == nil then
        return nil
    end

    if a1.itemType == GameItemType.GamePass then
        local gamePass = hydration_data.gamePass

        if (if not gamePass then nil else gamePass[a1.itemId]) == nil then
            return nil
        end

        v2 = {
            {name = "displayName", value = v1.displayName},
            {name = "displayIconImageAssetId", value = v1.displayIconImageAssetId},
        }

        if v1.isPurchasable then
            table.insert(
                v2,
                {name = "price", value = v1.price}
            )
        end

        return v2
    end

    if a1.itemType == GameItemType.DeveloperProduct then
        local gameDeveloperProduct = hydration_data.gameDeveloperProduct

        if (if not gameDeveloperProduct then nil else gameDeveloperProduct[a1.itemId]) == nil then
            return nil
        end

        v2 = {
            {name = "name", value = v1.name},
            {name = "imageAssetId", value = v1.imageAssetId},
        }

        if v1.isPurchasable then
            table.insert(
                v2,
                {name = "priceInRobux", value = v1.priceInRobux}
            )
        end

        return v2
    end

    local gameSubscription = hydration_data.gameSubscription

    if (if not gameSubscription then nil else gameSubscription[a1.itemId]) == nil then
        return nil
    end

    return {
        {name = "name", value = v1.name},
        {name = "imageAssetId", value = v1.imageAssetId},
        {name = "priceDisplay", value = v1.priceDisplay},
    }
end

local function isMissing(a1) -- Line: 77
    local v1 = true

    if a1 ~= nil then
        v1 = true

        if a1 ~= "" then
            v1 = true

            if a1 ~= 0 then
                v1 = a1 == "0"
            end
        end
    end

    return v1
end

local function logMissingField(a1, a2)
    -- Line: 82
    -- upvalues: logCounter (val), GameItemDetailsMissingFieldCounter (val)
    -- types: a1: string, a2: string
    logCounter(
        GameItemDetailsMissingFieldCounter,
        1,
        {itemType = a1, field = a2}
    )
end

return function(a1, a2)
    -- Line: 88
    -- upvalues: getRequiredFields (val), logCounter (val), GameItemDetailsMissingFieldCounter (val)
    -- types: a2: table?
    local v1, value

    if a2 == nil then
        return
    end

    local v2 = getRequiredFields(a1, a2)

    if v2 == nil then
        logCounter(
            GameItemDetailsMissingFieldCounter,
            1,
            {field = "item", itemType = a1.itemType}
        )
        return
    end

    local v3 = nil
    local v4 = nil

    for i, j in v2, v3, v4 do
        value = j.value
        v1 = true

        if value ~= nil then
            v1 = true

            if value ~= "" then
                v1 = true

                if value ~= 0 then
                    v1 = value == "0"
                end
            end
        end

        if v1 then
            logCounter(
                GameItemDetailsMissingFieldCounter,
                1,
                {itemType = v5.itemType, field = j.name}
            )
        end
    end
end