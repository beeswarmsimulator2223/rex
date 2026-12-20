-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Reducers.PromptRequestReducer
-- Decompile time: 12.96 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local HttpService = game:GetService("HttpService")
local PurchasePromptDeps = require(Parent.PurchasePromptDeps)
local SharedFlags = require(Parent.SharedFlags)
local Rodux = PurchasePromptDeps.Rodux
local RequestAssetPurchase = require(PurchasePrompt.Actions.RequestAssetPurchase)
local RequestBundlePurchase = require(PurchasePrompt.Actions.RequestBundlePurchase)
local RequestGamepassPurchase = require(PurchasePrompt.Actions.RequestGamepassPurchase)
local RequestProductPurchase = require(PurchasePrompt.Actions.RequestProductPurchase)
local RequestSubscriptionPurchase = require(PurchasePrompt.Actions.RequestSubscriptionPurchase)
local RequestAvatarCreationFeePurchase = require(PurchasePrompt.Actions.RequestAvatarCreationFeePurchase)
local RequestExperiencePurchase = require(PurchasePrompt.Actions.RequestExperiencePurchase)
local RequestLookPurchase = require(PurchasePrompt.Actions.RequestLookPurchase)
local RequestRobuxUpsellPurchase = require(PurchasePrompt.Actions.RequestRobuxUpsellPurchase)
local RequestDeveloperSubscriptionPurchase = require(PurchasePrompt.Actions.RequestDeveloperSubscriptionPurchase)
local RequestVIPServerPurchase = require(PurchasePrompt.Actions.RequestVIPServerPurchase)
local CompleteRequest = require(PurchasePrompt.Actions.CompleteRequest)
local RefreshExpectedPrice = require(PurchasePrompt.Actions.RefreshExpectedPrice)
local VIPServerCreated = require(PurchasePrompt.Actions.VIPServerCreated)
local VIPServerRenamed = require(PurchasePrompt.Actions.VIPServerRenamed)
local RequestType = require(PurchasePrompt.Enums.RequestType)
local FFlagAXMISWithBlackbird = SharedFlags.FFlagAXMISWithBlackbird
local FFlagLuaAppsEnablePromptVIPServerPurchase = SharedFlags.FFlagLuaAppsEnablePromptVIPServerPurchase
local FFlagStableIdempotencyKeyForProductAndGamePass = require(PurchasePrompt.Flags.FFlagStableIdempotencyKeyForProductAndGamePass)
local u88 = {requestType = RequestType.None}
local createReducer = Rodux.createReducer
local v1 = {}

v1[RequestAssetPurchase.name] = function(a1, a2) -- Line: 35; upvalues: HttpService (val), RequestType (val)
    local idempotencyKey = a2.idempotencyKey

    if idempotencyKey == nil or idempotencyKey == "" then
        idempotencyKey = HttpService:GenerateGUID(false)
    end

    return {
        id = a2.id,
        infoType = Enum.InfoType.Asset,
        requestType = RequestType.Asset,
        equipIfPurchased = a2.equipIfPurchased,
        isRobloxPurchase = a2.isRobloxPurchase,
        idempotencyKey = idempotencyKey,
        purchaseAuthToken = a2.purchaseAuthToken or "",
        collectibleItemId = a2.collectibleItemId or "",
        collectibleItemInstanceId = a2.collectibleItemInstanceId or "",
        collectibleProductId = a2.collectibleProductId or "",
        expectedPrice = a2.expectedPrice or 0,
    }
end

v1[RequestGamepassPurchase.name] = function(a1, a2)
    -- Line: 54
    -- upvalues: RequestType (val), FFlagStableIdempotencyKeyForProductAndGamePass (val), HttpService (val)
    local v1 = {
        isRobloxPurchase = false,
        id = a2.id,
        infoType = Enum.InfoType.GamePass,
        requestType = RequestType.GamePass,
    }

    if FFlagStableIdempotencyKeyForProductAndGamePass then
        local idempotencyKey = a2.idempotencyKey

        if idempotencyKey == nil or idempotencyKey == "" then
            idempotencyKey = HttpService:GenerateGUID(false)
        end

        v1.idempotencyKey = idempotencyKey
    end

    return v1
end

v1[RequestProductPurchase.name] = function(a1, a2)
    -- Line: 70
    -- upvalues: RequestType (val), FFlagStableIdempotencyKeyForProductAndGamePass (val), HttpService (val)
    local v1 = {
        isRobloxPurchase = false,
        id = a2.id,
        infoType = Enum.InfoType.Product,
        requestType = RequestType.Product,
    }

    if FFlagStableIdempotencyKeyForProductAndGamePass then
        local idempotencyKey = a2.idempotencyKey

        if idempotencyKey == nil or idempotencyKey == "" then
            idempotencyKey = HttpService:GenerateGUID(false)
        end

        v1.idempotencyKey = idempotencyKey
    end

    return v1
end

v1[RequestBundlePurchase.name] = function(a1, a2) -- Line: 86; upvalues: HttpService (val), RequestType (val)
    local idempotencyKey = a2.idempotencyKey

    if idempotencyKey == nil or idempotencyKey == "" then
        idempotencyKey = HttpService:GenerateGUID(false)
    end

    return {
        isRobloxPurchase = true,
        id = a2.id,
        infoType = Enum.InfoType.Bundle,
        requestType = RequestType.Bundle,
        idempotencyKey = idempotencyKey,
        purchaseAuthToken = a2.purchaseAuthToken or "",
        collectibleItemId = a2.collectibleItemId or "",
        collectibleItemInstanceId = a2.collectibleItemInstanceId or "",
        collectibleProductId = a2.collectibleProductId or "",
        expectedPrice = a2.expectedPrice or 0,
    }
end

v1[RequestSubscriptionPurchase.name] = function(a1, a2) -- Line: 104; upvalues: RequestType (val)
    return {id = a2.id, requestType = RequestType.Subscription}
end

v1[RequestAvatarCreationFeePurchase.name] = function(a1, a2) -- Line: 110; upvalues: RequestType (val)
    return {
        requestType = RequestType.AvatarCreationFee,
        humanoidModel = a2.humanoidModel,
        id = a2.guid,
    }
end

v1[RequestExperiencePurchase.name] = function(a1, a2) -- Line: 117; upvalues: RequestType (val)
    return {requestType = RequestType.Experience, universeId = a2.universeId}
end

v1[RequestLookPurchase.name] = function(a1, a2) -- Line: 123; upvalues: RequestType (val)
    return {requestType = RequestType.Look, lookId = a2.lookId}
end

local name_9 = RequestRobuxUpsellPurchase.name
v1[name_9] = if not FFlagAXMISWithBlackbird then
    nil
else
    function(a1, a2) -- Line: 130; upvalues: RequestType (val)
        return {requestType = RequestType.RobuxUpsell}
    end

v1[RequestDeveloperSubscriptionPurchase.name] = function(a1, a2) -- Line: 136; upvalues: RequestType (val)
    return {
        requestType = RequestType.DeveloperSubscription,
        subscriptionId = a2.subscriptionId,
        expectedPrice = a2.expectedPrice,
    }
end

v1[RequestVIPServerPurchase.name] = function(a1, a2)
    -- Line: 143
    -- upvalues: RequestType (val), FFlagLuaAppsEnablePromptVIPServerPurchase (val), HttpService (val)
    local v1 = {requestType = RequestType.VIPServer}

    if FFlagLuaAppsEnablePromptVIPServerPurchase then
        v1.idempotencyKey = HttpService:GenerateGUID(false)
    end

    return v1
end

v1[RefreshExpectedPrice.name] = function(a1, a2) -- Line: 152
    local v1 = table.clone(a1)
    v1.expectedPrice = a2.expectedPrice

    return v1
end

local name_12 = VIPServerCreated.name
v1[name_12] = if not FFlagLuaAppsEnablePromptVIPServerPurchase then
    nil
else
    function(a1, a2) -- Line: 158
        local v1 = table.clone(a1)
        v1.vipServerId = a2.vipServerId
        v1.vipServerName = a2.vipServerName
        v1.vipServerAccessCode = a2.vipServerAccessCode

        return v1
    end
local name_13 = VIPServerRenamed.name
v1[name_13] = if not FFlagLuaAppsEnablePromptVIPServerPurchase then
    nil
else
    function(a1, a2) -- Line: 167
        local v1 = table.clone(a1)
        v1.vipServerName = a2.vipServerName

        return v1
    end

v1[CompleteRequest.name] = function(a1, a2) -- Line: 173; upvalues: u88 (val)
    return u88
end

return (createReducer(u88, v1))