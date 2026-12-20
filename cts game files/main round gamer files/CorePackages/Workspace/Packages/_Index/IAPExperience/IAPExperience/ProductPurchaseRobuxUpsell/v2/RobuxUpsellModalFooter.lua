-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchaseRobuxUpsell.v2.RobuxUpsellModalFooter
-- Decompile time: 0.69 ms

local Parent = script.Parent.Parent.Parent.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local useLocalization = require(Parent.Localization).Hooks.useLocalization

return function() -- Line: 16; upvalues: useLocalization (val), useTokens (val), React (val), Text (val)
    local v1 = useLocalization({
        DisclosurePayment = "IAPExperience.RobuxUpsell.Text.DisclosurePayment",
        DisclosureTerms = "IAPExperience.RobuxUpsell.Text.DisclosureTerms",
    })
    return React.createElement(
        Text,
        {
            tag = "content-muted text-caption-small size-full align-x-center padding-top-small",
            Text = v1.DisclosurePayment .. " " .. v1.DisclosureTerms,
        },
        {
            UITextSizeConstraint = React.createElement(
                "UITextSizeConstraint",
                {MaxTextSize = (useTokens()).Typography.CaptionSmall.FontSize}
            ),
        }
    )
end