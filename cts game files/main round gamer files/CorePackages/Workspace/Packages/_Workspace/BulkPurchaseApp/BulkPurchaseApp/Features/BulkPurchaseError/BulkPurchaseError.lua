-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchaseError.BulkPurchaseError
-- Decompile time: 4.88 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useDesignTokens = require(Parent.Style).useDesignTokens
local StyledTextLabel = require(Parent.UIBlox).App.Text.StyledTextLabel
local IAPExperience = require(Parent.IAPExperience)
local formatEconomicRestrictionText = IAPExperience.Utility.formatEconomicRestrictionText
local addEconomicRestrictionKeysToLocalization = IAPExperience.Utility.addEconomicRestrictionKeysToLocalization
local AlertPrompt = require(BulkPurchaseApp.Components.AlertPrompt)
local ErrorCodeEnum = require(BulkPurchaseApp.Enums.ErrorCodeEnum)

local function BulkPurchaseErrorText(a1)
    -- Line: 22
    -- upvalues: useDesignTokens (val), React (val), StyledTextLabel (val)
    -- types: a1: table
    local v1 = useDesignTokens()
    return React.createElement(
        StyledTextLabel,
        {
            size = UDim2.fromScale(1, 0),
            automaticSize = Enum.AutomaticSize.Y,
            fontStyle = v1.Typography.BodyLarge,
            colorStyle = v1.Color.Content.Default,
            textXAlignment = Enum.TextXAlignment.Center,
            text = a1.text,
            layoutOrder = a1.layoutOrder,
        }
    )
end

local u40 = {
    [ErrorCodeEnum.InsufficientRobux] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.ErrorReasonInsufficientRobux",
    [ErrorCodeEnum.QuotaExceeded] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.ErrorReasonQuotaExceeded",
    [ErrorCodeEnum.NotForSale] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.ErrorReasonNotForSale",
    [ErrorCodeEnum.AlreadyOwned] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.ErrorReasonAlreadyOwned",
    [ErrorCodeEnum.PurchaserIsSeller] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.ErrorReasonPurchaserIsSeller",
    [ErrorCodeEnum.NotAvailableForPurchaser] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.ErrorReasonNotAvailableForPurchaser",
    [ErrorCodeEnum.PriceMismatch] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.ErrorReasonPriceMismatch",
    [ErrorCodeEnum.QuantityLimitExceeded] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.ErrorReasonQuantityLimitExceeded",
    [ErrorCodeEnum.InsufficientMembership] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.ErrorReasonInsufficientMembership",
    [ErrorCodeEnum.Generic] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.ErrorReasonGeneric",
    [ErrorCodeEnum.SoldOut] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.ErrorReasonSoldOut",
    [ErrorCodeEnum.TwoStepVerificationRequired] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.ErrorReason2SV",
    [ErrorCodeEnum.PlaceInvalid] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.ErrorReasonNotAvailableInExperience",
}
local u67 = {
    [ErrorCodeEnum.InsufficientRobux] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.TryAgainMoreRobux",
    [ErrorCodeEnum.QuotaExceeded] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.TryAgainWait",
    [ErrorCodeEnum.NotForSale] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.TryAgainOtherItems",
    [ErrorCodeEnum.AlreadyOwned] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.TryAgainOtherItems",
    [ErrorCodeEnum.PurchaserIsSeller] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.TryAgainOtherItems",
    [ErrorCodeEnum.NotAvailableForPurchaser] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.TryAgainOtherItems",
    [ErrorCodeEnum.PriceMismatch] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.TryAgainNow",
    [ErrorCodeEnum.QuantityLimitExceeded] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.TryAgainOtherItems",
    [ErrorCodeEnum.InsufficientMembership] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.TryAgainOtherItems",
    [ErrorCodeEnum.Generic] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.TryAgainLater",
    [ErrorCodeEnum.SoldOut] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.TryAgainNow",
    [ErrorCodeEnum.TwoStepVerificationRequired] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.TryAgainOtherItems",
    [ErrorCodeEnum.PlaceInvalid] = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorPrompt.TryAgainOtherItems",
}

return function(a1)
    -- Line: 74
    -- upvalues: useDesignTokens (val), u40 (val), u67 (val), addEconomicRestrictionKeysToLocalization (val)
    -- upvalues: useLocalization (val), ErrorCodeEnum (val), formatEconomicRestrictionText (val), React (val)
    -- upvalues: BulkPurchaseErrorText (val), AlertPrompt (val)
    -- types: a1: table
    local u2 = useDesignTokens()
    local v1 = {
        title = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.ErrorHeading",
        dismissCTA = "CoreScripts.BulkPurchasePrompt.CompletedPrompt.DismissCTA",
        errorReason = u40[a1.errorCode],
        tryAgain = u67[a1.errorCode],
    }

    addEconomicRestrictionKeysToLocalization(v1)

    local u17 = useLocalization(v1)

    if a1.errorCode == ErrorCodeEnum.EconomicRestriction and a1.errorMetadata then
        u17.errorReason = formatEconomicRestrictionText(u17, a1.errorMetadata, true)
    end

    return (React.createElement(
        AlertPrompt,
        {
            title = u17.title,
            dismissCTA = u17.dismissCTA,
            onDismiss = a1.onDismiss,
            middleContent = function() -- Line: 89; upvalues: React (upval), u2 (val), BulkPurchaseErrorText (upval), u17 (ref)
                return React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 0, 1),
                        AutomaticSize = Enum.AutomaticSize.Y,
                    },
                    {
                        Layout = React.createElement(
                            "UIListLayout",
                            {
                                SortOrder = Enum.SortOrder.LayoutOrder,
                                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                VerticalAlignment = Enum.VerticalAlignment.Top,
                                Padding = UDim.new(0, u2.Size.Size_400),
                            }
                        ),
                        ErrorReason = React.createElement(
                            BulkPurchaseErrorText,
                            {layoutOrder = 1, text = u17.errorReason}
                        ),
                        TryAgain = if not u17.tryAgain then
                            nil
                        else
                            React.createElement(
                                BulkPurchaseErrorText,
                                {layoutOrder = 2, text = u17.tryAgain}
                            ),
                    }
                )
            end,
        }
    ))
end