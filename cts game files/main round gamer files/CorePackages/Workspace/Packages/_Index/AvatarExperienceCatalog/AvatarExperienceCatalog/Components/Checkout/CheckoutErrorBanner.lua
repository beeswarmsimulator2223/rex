-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Checkout.CheckoutErrorBanner
-- Decompile time: 1.96 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

return React.memo(function(a1)
    -- Line: 14
    -- upvalues: useLocalization (val), React (val), Foundation (val)
    -- types: a1: table
    local v1 = useLocalization({
        checkoutErrorTitleSingular = "Feature.Catalog.Title.Checkout.PurchaseFailedSingular",
        checkoutErrorDescription = "Feature.Catalog.Message.Checkout.PurchaseFailed",
        checkoutErrorTitlePlural = {"Feature.Catalog.Title.Checkout.PurchaseFailedPlural", count = a1.erroredItemCount},
    })
    local createElement = React.createElement
    local View = Foundation.View
    local v2 = {
        CheckoutErrorIcon = React.createElement(
            Foundation.Icon,
            {
                name = Foundation.Enums.IconName.TriangleExclamation,
                variant = Foundation.Enums.IconVariant.Filled,
                size = Foundation.Enums.InputSize.Large,
            }
        ),
    }
    local createElement_3 = React.createElement
    local View_2 = Foundation.View
    local v3 = {}
    local createElement_4 = React.createElement
    local Text = Foundation.Text
    local v4 = {tag = "size-full-0 auto-y text-wrap fill text-label-medium text-align-x-left content-emphasis"}
    local checkoutErrorTitleSingular = if a1.erroredItemCount ~= 1 then
        v1.checkoutErrorTitlePlural
    else
        v1.checkoutErrorTitleSingular
    v4.Text = checkoutErrorTitleSingular
    v3.CheckoutErrorTitle = createElement_4(Text, v4)
    v3.CheckoutErrorDescription = React.createElement(
        Foundation.Text,
        {
            tag = "size-full-0 auto-y text-wrap fill text-body-medium text-align-x-left content-default",
            Text = v1.checkoutErrorDescription,
        }
    )
    v2.CheckoutTextRows = createElement_3(
        View_2,
        {tag = "size-full-0 col gap-small fill auto-y"},
        v3
    )

    return createElement(
        View,
        {
            tag = "size-full-0 auto-y row gap-medium bg-surface-200 items-center radius-medium padding-large",
            testId = "CheckoutErrorBanner",
        },
        v2
    )
end)