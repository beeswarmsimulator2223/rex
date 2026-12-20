-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.devProductCall
-- Decompile time: 5.12 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)

require(script.Parent.chatTypes)

local localToolSteps = require(script.Parent.localToolSteps)
local unifiedMonetizationTool = require(script.Parent.unifiedMonetizationTool)
local StudioManageDevProductTool = CreatorAgentChat.StudioManageDevProductTool
local StudioManageGamePassTool = CreatorAgentChat.StudioManageGamePassTool
local StudioManageSubscriptionTool = CreatorAgentChat.StudioManageSubscriptionTool
local StudioManageMonetizationTool = CreatorAgentChat.StudioManageMonetizationTool

local function fromDevProduct(a1) -- Line: 26
    return {
        action = a1.action,
        name = a1.name,
        description = a1.description,
        priceInRobux = a1.priceInRobux,
        productId = a1.productId,
        imageAssetId = a1.imageAssetId,
    }
end

local function asksToGoLive(a1) -- Line: 38
    return a1.createAndGoLive == true
end

local function fromGamePass(a1) -- Line: 42
    if a1.createAndGoLive == true then
        return nil
    end

    return {
        itemKind = "gamePass",
        action = a1.action,
        name = a1.name,
        description = a1.description,
        priceInRobux = a1.priceInRobux,
        imageAssetId = a1.imageAssetId,
        itemId = if a1.gamePassId == nil then nil else tostring(a1.gamePassId),
    }
end

local function fromSubscription(a1) -- Line: 57
    if a1.createAndGoLive == true then
        return nil
    end

    return {
        itemKind = "subscription",
        action = a1.action,
        name = a1.name,
        description = a1.description,
        priceInRobux = a1.priceInRobux,
        imageAssetId = a1.imageAssetId,
        productType = a1.productType,
        cancelRenewals = a1.cancelRenewals,
        itemId = a1.subscriptionId,
    }
end

local function fromMonetization(a1)
    -- Line: 76
    -- upvalues: StudioManageMonetizationTool (val), unifiedMonetizationTool (val), fromGamePass (val)
    -- upvalues: fromSubscription (val)
    local v1
    local v2 = StudioManageMonetizationTool.resolveKind(a1)
    local v3 = if v2 == nil then nil else unifiedMonetizationTool.toolsByKind[v2]

    if (if v3 == nil then nil else v3.parseInput(a1)) == nil then
        return nil
    end

    if v2 == "gamePass" then
        return (fromGamePass(v1))
    end

    if v2 == "subscription" then
        return (fromSubscription(v1))
    end

    return {
        action = v1.action,
        name = v1.name,
        description = v1.description,
        priceInRobux = v1.priceInRobux,
        productId = v1.productId,
        imageAssetId = v1.imageAssetId,
    }
end

return {
    getFields = function(a1)
        -- Line: 90
        -- upvalues: localToolSteps (val), StudioManageMonetizationTool (val), fromMonetization (val)
        -- upvalues: StudioManageGamePassTool (val), fromGamePass (val), StudioManageSubscriptionTool (val)
        -- upvalues: fromSubscription (val), StudioManageDevProductTool (val)
        local v1 = localToolSteps.getDevProductToolName(a1)

        if v1 ~= nil and a1 ~= nil then
            local v2
            local rawInput = a1.rawInput

            if v1 == "manage_monetization" then
                if StudioManageMonetizationTool ~= nil then
                    return (fromMonetization(rawInput))
                end

                return nil
            end

            if v1 == "manage_game_pass" then
                v2 = if StudioManageGamePassTool == nil then
                    nil
                else
                    StudioManageGamePassTool.parseInput(rawInput)

                if v2 ~= nil then
                    return (fromGamePass(v2))
                end

                return nil
            end

            if v1 == "manage_subscription" then
                v2 = if StudioManageSubscriptionTool == nil then
                    nil
                else
                    StudioManageSubscriptionTool.parseInput(rawInput)

                if v2 ~= nil then
                    return (fromSubscription(v2))
                end

                return nil
            end

            v2 = StudioManageDevProductTool.parseManageDevProductInput(rawInput)

            if v2 ~= nil then
                return {
                    action = v2.action,
                    name = v2.name,
                    description = v2.description,
                    priceInRobux = v2.priceInRobux,
                    productId = v2.productId,
                    imageAssetId = v2.imageAssetId,
                }
            end

            return nil
        end

        return nil
    end,
}