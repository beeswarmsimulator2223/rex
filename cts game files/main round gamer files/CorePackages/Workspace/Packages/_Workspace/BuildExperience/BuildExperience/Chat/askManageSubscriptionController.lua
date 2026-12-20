-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.askManageSubscriptionController
-- Decompile time: 9.22 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local DeveloperSubscription = require(Parent.DataHydration.DeveloperSubscription)
local Promise = require(Parent.Promise)
local FFlagBuildExperienceManageMonetizationTool = (require(Parent.SharedFlags)).FFlagBuildExperienceManageMonetizationTool

require(script.Parent.chatTypes)
require(script.Parent.localToolOverlay)

local createManageSubscriptionStore = require(script.Parent.createManageSubscriptionStore)
local createMonetizationToolController = require(script.Parent.createMonetizationToolController)
local toolControllerUtils = require(script.Parent.toolControllerUtils)
local ProductStatusType = DeveloperSubscription.ProductStatusType
local u47 = {
    consumable = DeveloperSubscription.DeveloperSubscriptionProductType.Consumable,
    currency = DeveloperSubscription.DeveloperSubscriptionProductType.Currency,
    durable = DeveloperSubscription.DeveloperSubscriptionProductType.Durable,
}
local u54 = nil

local function getStore() -- Line: 26; upvalues: u54 (ref), createManageSubscriptionStore (val)
    if u54 == nil then
        u54 = createManageSubscriptionStore()
    end

    return u54
end

local function deletionResult(a1, a2) -- Line: 38; upvalues: ProductStatusType (val); types: a1: string
    if a2 ~= nil and a2.productStatusType ~= ProductStatusType.Deleted then
        return {
            deleted = false,
            deletionAccepted = true,
            id = a1,
            productStatusType = a2.productStatusType,
        }
    end

    return {deleted = true, id = a1}
end

local u57 = {itemKind = "subscription", resultKey = "subscription"}
local subscription = if not FFlagBuildExperienceManageMonetizationTool then
    CreatorAgentChat.StudioManageSubscriptionTool
else
    CreatorAgentChat.StudioManageMonetizationTool.forKind("subscription")
u57.tool = subscription

function u57.list(a1)
    -- Line: 57
    -- upvalues: u54 (ref), createManageSubscriptionStore (val), Promise (val)
    -- types: a1: number
    if u54 == nil then
        u54 = createManageSubscriptionStore()
    end

    return (u54.list(a1)):andThen(
        function(a1) -- Line: 58
            return {
                count = #a1.developerSubscriptions,
                subscriptions = a1.developerSubscriptions,
                nextCursor = a1.nextCursor,
                truncated = a1.isIncomplete == true,
            }
        end,
        function(a1) -- Line: 65; upvalues: Promise (upval)
            if typeof(a1) == "table" and a1.code == "IncompleteDeveloperSubscriptionList" then
                return {
                    truncated = true,
                    count = #a1.developerSubscriptions,
                    subscriptions = a1.developerSubscriptions,
                    nextCursor = a1.nextCursor,
                    truncatedReason = a1.message,
                }
            end

            return Promise.reject(a1)
        end
    )
end

function u57.mutate(a1, a2)
    -- Line: 78
    -- upvalues: toolControllerUtils (val), u54 (ref), createManageSubscriptionStore (val), u47 (val)
    -- upvalues: DeveloperSubscription (val), deletionResult (val), Promise (val)
    -- types: a1: number
    local subscriptionId = a2.subscriptionId

    if a2.action == "create" then
        return toolControllerUtils.withGeneratedImage(
            a2.imageAssetId,
            "The subscription image could not be loaded. No subscription was created.",
            function(a1_2)
                -- Line: 84
                -- upvalues: u54 (upval), createManageSubscriptionStore (upval), a1 (val), a2 (val), u47 (upval)
                -- upvalues: DeveloperSubscription (upval)
                if u54 == nil then
                    u54 = createManageSubscriptionStore()
                end

                return u54.create(
                    a1,
                    {
                        isRegionalPricingEnabled = true,
                        name = a2.name,
                        description = a2.description,
                        productType = u47[a2.productType],
                        currencyType = DeveloperSubscription.CurrencyType.Robux,
                        priceInRobux = a2.priceInRobux,
                        imageFile = a1_2,
                    }
                )
            end
        )
    end

    if a2.action == "update" then
        return toolControllerUtils.withGeneratedImage(
            a2.imageAssetId,
            "The subscription image could not be loaded. No changes were made.",
            function(a1_2)
                -- Line: 100
                -- upvalues: u54 (upval), createManageSubscriptionStore (upval), a1 (val), subscriptionId (val)
                -- upvalues: a2 (val), DeveloperSubscription (upval)
                if u54 == nil then
                    u54 = createManageSubscriptionStore()
                end

                return u54.update(
                    a1,
                    subscriptionId,
                    {
                        description = a2.description,
                        currencyType = if a2.priceInRobux == nil then
                            nil
                        else
                            DeveloperSubscription.CurrencyType.Robux,
                        priceInRobux = a2.priceInRobux,
                        isRegionalPricingEnabled = if a2.priceInRobux == nil then nil else true,
                        imageFile = a1_2,
                    }
                )
            end
        )
    end

    if a2.action == "activate" then
        if u54 == nil then
            u54 = createManageSubscriptionStore()
        end

        return u54.activate(a1, subscriptionId)
    end

    if a2.action == "deactivate" then
        if u54 == nil then
            u54 = createManageSubscriptionStore()
        end

        return u54.deactivate(a1, subscriptionId, a2.cancelRenewals == true)
    end

    if a2.action ~= "delete" then
        return Promise.reject({errorMessage = ("Unsupported action '%s'."):format((tostring(a2.action)))})
    end

    if u54 == nil then
        u54 = createManageSubscriptionStore()
    end

    return (u54.delete(a1, subscriptionId)):andThen(function(a1)
        -- Line: 117
        -- upvalues: deletionResult (upval), subscriptionId (val)
        return (deletionResult(subscriptionId, a1))
    end)
end

function u57.itemIdOf(a1) -- Line: 123
    return a1.subscriptionId
end

function u57.cardFields(a1) -- Line: 126
    return {
        productType = a1.productType,
        cancelRenewals = a1.cancelRenewals,
        imageAssetId = a1.imageAssetId,
    }
end

return function(a1, a2, a3, a4)
    -- Line: 135
    -- upvalues: createMonetizationToolController (val), u57 (val)
    -- types: a2: table
    return createMonetizationToolController(u57, a1, a2, a3, a4)
end