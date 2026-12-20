-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Store.Reducers.BulkPurchaseReducer
-- Decompile time: 5.29 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local Rodux = require(Parent.Rodux)
local BulkPurchasePromptStateEnum = require(BulkPurchaseApp.Enums.BulkPurchasePromptStateEnum)
local BulkPurchaseEnded = require(BulkPurchaseApp.Store.Actions.BulkPurchaseEnded)
local BulkPurchaseSucceeded = require(BulkPurchaseApp.Store.Actions.BulkPurchaseSucceeded)
local BulkPurchaseFailed = require(BulkPurchaseApp.Store.Actions.BulkPurchaseFailed)
local BulkPurchaseStarted = require(BulkPurchaseApp.Store.Actions.BulkPurchaseStarted)
local BulkPurchaseRequested = require(BulkPurchaseApp.Store.Actions.BulkPurchaseRequested)
local BulkPurchaseRefreshed = require(BulkPurchaseApp.Store.Actions.BulkPurchaseRefreshed)
local BulkPurchaseDisablePurchase = require(BulkPurchaseApp.Store.Actions.BulkPurchaseDisablePurchase)

require(BulkPurchaseApp.Store.Types)

local FFlagBulkPurchaseRemoveStartedAction = require(BulkPurchaseApp.Flags.FFlagBulkPurchaseRemoveStartedAction)
local FFlagAXAddPlusUpsellToBulkPurchase = require(BulkPurchaseApp.Flags.FFlagAXAddPlusUpsellToBulkPurchase)
local FFlagAXAddOffersToBulkPurchase = require(BulkPurchaseApp.Flags.FFlagAXAddOffersToBulkPurchase)

local function createInitialState() -- Line: 27; upvalues: BulkPurchasePromptStateEnum (val)
    return {promptState = BulkPurchasePromptStateEnum.None}
end

local createReducer = Rodux.createReducer
local v1 = {promptState = BulkPurchasePromptStateEnum.None}
local v2 = {}

v2[BulkPurchaseEnded.name] = function(a1, a2) -- Line: 34; upvalues: BulkPurchasePromptStateEnum (val)
    return {promptState = BulkPurchasePromptStateEnum.None}
end

v2[BulkPurchaseSucceeded.name] = function(a1, a2) -- Line: 37; upvalues: FFlagAXAddPlusUpsellToBulkPurchase (val)
    local v1 = table.clone(a1)
    v1.itemStatuses = a2.itemStatuses
    v1.promptState = a2.promptState

    if FFlagAXAddPlusUpsellToBulkPurchase then
        v1.disablePurchase = false
    end

    return v1
end

v2[BulkPurchaseFailed.name] = function(a1, a2)
    -- Line: 46
    -- upvalues: BulkPurchasePromptStateEnum (val), FFlagAXAddPlusUpsellToBulkPurchase (val)
    local v1 = table.clone(a1)
    v1.errorCode = a2.errorCode
    v1.promptState = BulkPurchasePromptStateEnum.Error
    v1.errorMetadata = a2.errorMetadata

    if FFlagAXAddPlusUpsellToBulkPurchase then
        v1.disablePurchase = false
    end

    return v1
end

v2[BulkPurchaseRequested.name] = function(a1, a2)
    -- Line: 56
    -- upvalues: FFlagBulkPurchaseRemoveStartedAction (val), BulkPurchasePromptStateEnum (val)
    -- upvalues: FFlagAXAddOffersToBulkPurchase (val)
    local v1 = table.clone(a1)
    v1.itemData = a2.itemData
    v1.options = a2.options
    v1.orderRequest = a2.orderRequest
    v1.balance = a2.balance
    v1.totalCost = a2.totalCost
    v1.discountInformation = a2.discountInformation

    if FFlagBulkPurchaseRemoveStartedAction then
        v1.promptState = BulkPurchasePromptStateEnum.Request
    end

    if FFlagAXAddOffersToBulkPurchase then
        v1.offerData = a2.offerData
    end

    return v1
end

v2[BulkPurchaseRefreshed.name] = function(a1, a2) -- Line: 72; upvalues: FFlagAXAddOffersToBulkPurchase (val)
    local v1 = table.clone(a1)
    v1.itemData = a2.itemData
    v1.options = a2.options
    v1.orderRequest = a2.orderRequest
    v1.balance = a2.balance
    v1.totalCost = a2.totalCost
    v1.discountInformation = a2.discountInformation
    v1.disablePurchase = false

    if FFlagAXAddOffersToBulkPurchase then
        v1.offerData = a2.offerData
    end

    return v1
end

v2[BulkPurchaseDisablePurchase.name] = function(a1, a2) -- Line: 89
    local v1 = table.clone(a1)
    v1.disablePurchase = true

    return v1
end

v2[BulkPurchaseStarted.name] = function(a1, a2) -- Line: 97; upvalues: BulkPurchasePromptStateEnum (val)
    local v1 = table.clone(a1)
    v1.promptState = BulkPurchasePromptStateEnum.Request
    v1.balance = a2.balance

    return v1
end

return (createReducer(v1, v2))