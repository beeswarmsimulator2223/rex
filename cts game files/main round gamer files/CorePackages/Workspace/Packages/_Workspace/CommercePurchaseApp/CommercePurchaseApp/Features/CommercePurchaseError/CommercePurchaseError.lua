-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CommercePurchaseApp.CommercePurchaseApp.Features.CommercePurchaseError.CommercePurchaseError
-- Decompile time: 3.26 ms

local CommercePurchaseApp = script:FindFirstAncestor("CommercePurchaseApp")
local Parent = CommercePurchaseApp.Parent
local React = require(Parent.React)
local useScreenSize = require(Parent.EconomyCommonCoreScriptHooks).useScreenSize
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local UIBlox = require(Parent.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ErrorCodeEnum = require(CommercePurchaseApp.Enums.ErrorCodeEnum)
local FFlagAddCommerceErrors = require(CommercePurchaseApp.Flags.FFlagAddCommerceErrors)
local u36 = {
    [ErrorCodeEnum.NotPurchasable] = "CoreScripts.CommercePurchasePrompt.ErrorPrompt.NotPurchasable",
}
local u39 = {
    [ErrorCodeEnum.NotPurchasable] = {
        title = "CoreScripts.CommercePurchasePrompt.ProductNotAvailable",
        reason = "CoreScripts.CommercePurchasePrompt.ErrorPrompt.NotPurchasable",
    },
}
u39[ErrorCodeEnum.DeviceNotSupported] = {
    title = "CoreScripts.CommercePurchasePrompt.ErrorPrompt.Title.DeviceNotSupported",
    reason = "CoreScripts.CommercePurchasePrompt.ErrorPrompt.Body.DeviceNotSupported",
}
u39[ErrorCodeEnum.AccountNotSupported] = {
    title = "CoreScripts.CommercePurchasePrompt.ErrorPrompt.Title.AccountNotSupported",
    reason = "CoreScripts.CommercePurchasePrompt.ErrorPrompt.Body.AccountNotSupported",
}

return function(a1)
    -- Line: 39
    -- upvalues: useScreenSize (val), useLocalization (val), FFlagAddCommerceErrors (val), u39 (val), u36 (val)
    -- upvalues: React (val), InteractiveAlert (val), Images (val)
    -- types: a1: table
    local v1 = useScreenSize()
    local v2 = {
        dismissCTA = "CoreScripts.CommercePurchasePrompt.ErrorPrompt.DismissCTA",
        title = if not FFlagAddCommerceErrors then
            "CoreScripts.CommercePurchasePrompt.ErrorPrompt.CantBuy"
        else
            u39[a1.errorCode].title,
    }
    local reason = if not FFlagAddCommerceErrors then
        u36[a1.errorCode]
    else
        u39[a1.errorCode].reason
    v2.errorReason = reason
    local v3 = useLocalization(v2)

    return React.createElement(
        InteractiveAlert,
        {
            title = v3.title,
            titleIcon = Images["icons/status/error_large"],
            bodyText = v3.errorReason,
            buttonStackInfo = {
                buttons = {
                    {
                        isDefaultChild = true,
                        props = {onActivated = a1.onDismiss, text = v3.dismissCTA},
                    },
                },
            },
            position = UDim2.fromScale(0.5, 0.5),
            screenSize = v1,
        }
    )
end