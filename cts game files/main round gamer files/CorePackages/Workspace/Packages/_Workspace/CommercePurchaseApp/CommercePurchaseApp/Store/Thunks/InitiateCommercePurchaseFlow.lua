-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CommercePurchaseApp.CommercePurchaseApp.Store.Thunks.InitiateCommercePurchaseFlow
-- Decompile time: 4.98 ms

local CommercePurchaseApp = script:FindFirstAncestor("CommercePurchaseApp")
local CommerceService = game:GetService("CommerceService")
local CommercePurchaseFailed = require(CommercePurchaseApp.Store.Actions.CommercePurchaseFailed)
local CommercePurchaseStarted = require(CommercePurchaseApp.Store.Actions.CommercePurchaseStarted)
local CommercePurchaseCheckout = require(CommercePurchaseApp.Store.Actions.CommercePurchaseCheckout)
local CommercePurchaseEnded = require(CommercePurchaseApp.Store.Actions.CommercePurchaseEnded)
local ErrorCodeEnum = require(CommercePurchaseApp.Enums.ErrorCodeEnum)
local FFlagAddCommerceErrors = require(CommercePurchaseApp.Flags.FFlagAddCommerceErrors)
local Parent = CommercePurchaseApp.Parent
local ToastRodux = require(Parent.ToastRodux)
local ToastType = ToastRodux.Enums.ToastType
local SetCurrentToastMessage = ToastRodux.Actions.SetCurrentToastMessage

local function convertErrorMessageToErrorCode(a1)
    -- Line: 16
    -- upvalues: FFlagAddCommerceErrors (val), ErrorCodeEnum (val)
    -- types: a1: string
    if not FFlagAddCommerceErrors then
        if a1 == "NotPurchasable" then
            return ErrorCodeEnum.NotPurchasable
        end

        return ErrorCodeEnum.Generic
    end

    if a1 ~= "DeviceTypeNotAllowed" and a1 ~= "PurchasePlatformNotSupported" then
        if a1 ~= "UniverseNotAllowed" and a1 ~= "ProductContentModerated" and a1 ~= "ProductNotFound" then
            if a1 ~= "UserNotAllowed" and a1 ~= "AccountCountryNotSupported" and a1 ~= "UserAgeNotAllowed" then
                return ErrorCodeEnum.Generic
            end

            return ErrorCodeEnum.AccountNotSupported
        end

        return ErrorCodeEnum.NotPurchasable
    end

    return ErrorCodeEnum.DeviceNotSupported
end

local function handleError(a1, a2, a3)
    -- Line: 44
    -- upvalues: convertErrorMessageToErrorCode (val), ErrorCodeEnum (val), SetCurrentToastMessage (val)
    -- upvalues: ToastType (val), CommercePurchaseEnded (val), CommercePurchaseFailed (val)
    local v1 = convertErrorMessageToErrorCode(a1)

    if v1 ~= ErrorCodeEnum.Generic then
        a2:dispatch((CommercePurchaseFailed(v1)))
        return
    end

    a2:dispatch(
        (SetCurrentToastMessage({toastType = ToastType.NetworkingError, toastTitle = a3}))
    )

    a2:dispatch((CommercePurchaseEnded()))
end

return function(a1, a2)
    -- Line: 58
    -- upvalues: CommercePurchaseStarted (val), CommerceService (val), CommercePurchaseCheckout (val), handleError (val)
    -- types: a1: string, a2: string
    return function(a1_2)
        -- Line: 59
        -- upvalues: CommercePurchaseStarted (upval), a1 (val), CommerceService (upval)
        -- upvalues: CommercePurchaseCheckout (upval), handleError (upval), a2 (val)
        a1_2:dispatch((CommercePurchaseStarted(a1)))

        local success, err = pcall(function() -- Line: 61; upvalues: CommerceService (upval), a1 (upval)
            return CommerceService:PrepareCommerceProductPurchase(a1)
        end)

        if success then
            a1_2:dispatch((CommercePurchaseCheckout(err.CheckoutSessionId)))
            return
        end

        handleError(err, a1_2, a2)
    end
end