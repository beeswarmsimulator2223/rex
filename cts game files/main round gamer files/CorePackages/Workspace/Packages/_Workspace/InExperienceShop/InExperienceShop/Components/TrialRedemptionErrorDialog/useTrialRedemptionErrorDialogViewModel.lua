-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.TrialRedemptionErrorDialog.useTrialRedemptionErrorDialogViewModel
-- Decompile time: 2.53 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local getInExperienceShopStore = require(InExperienceShop.Stores.getInExperienceShopStore)
local initiateShopItemPurchase = require(InExperienceShop.initiateShopItemPurchase)
local getTrialRedemptionErrorKeys = require(script.Parent.getTrialRedemptionErrorKeys)

require(InExperienceShop.Types)

local u29 = {FreeTrialAlreadyRedeemed = true, GamePassTrialNotEnabled = true}

return function()
    -- Line: 32
    -- upvalues: SignalsReact (val), getInExperienceShopStore (val), getTrialRedemptionErrorKeys (val)
    -- upvalues: useLocalization (val), u29 (val), initiateShopItemPurchase (val)
    local errorCode
    local v1 = SignalsReact.useSignalState(getInExperienceShopStore)
    local v2 = SignalsReact.useSignalState(v1.getTrialRedemptionError)
    local v3 = getTrialRedemptionErrorKeys(if v2 == nil then nil else v2.errorCode)
    local v4 = useLocalization({
        okText = "CommonUI.Controls.Action.OK",
        buyText = "Feature.Catalog.Action.Buy",
        title = v3.title,
        body = v3.body,
    })

    if v2 == nil then
        return nil
    end

    local dismissTrialRedemptionError = v1.dismissTrialRedemptionError

    if errorCode ~= nil and u29[errorCode] then
        local gamePassId = v2.gamePassId
        local purchaseContext = v2.purchaseContext

        if not purchaseContext then
            purchaseContext = {}
        end

        return {
            title = v4.title,
            body = v4.body,
            actionText = v4.buyText,
            onAction = function()
                -- Line: 57
                -- upvalues: dismissTrialRedemptionError (val), initiateShopItemPurchase (upval), gamePassId (val)
                -- upvalues: purchaseContext (val)
                dismissTrialRedemptionError()
                initiateShopItemPurchase(gamePassId, "GamePass", purchaseContext.shopPageType, purchaseContext.categoryLocation)
            end,
            onClose = dismissTrialRedemptionError,
        }
    end

    return {
        title = v4.title,
        body = v4.body,
        actionText = v4.okText,
        onAction = dismissTrialRedemptionError,
        onClose = dismissTrialRedemptionError,
    }
end