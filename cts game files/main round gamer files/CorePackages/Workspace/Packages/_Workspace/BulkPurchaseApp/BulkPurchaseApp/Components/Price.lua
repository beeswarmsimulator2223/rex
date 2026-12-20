-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Components.Price
-- Decompile time: 2.12 ms

local LocalizationService = game:GetService("LocalizationService")
local Parent = script:FindFirstAncestor("BulkPurchaseApp").Parent
local React = require(Parent.React)
local NumberLocalization = require(Parent.Localization).NumberLocalization
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local getIconRichText = Foundation.Utility.getIconRichText
local IconName = Foundation.Enums.IconName

return function(a1)
    -- Line: 22
    -- upvalues: NumberLocalization (val), LocalizationService (val), getIconRichText (val), IconName (val), React (val)
    -- upvalues: Text (val), View (val)
    -- types: a1: table
    local v1 = NumberLocalization.localize(a1.amount, LocalizationService.RobloxLocaleId)
    local v2 = React.createElement(
        Text,
        {
            RichText = true,
            tag = "auto-xy text-align-x-right",
            Text = ("%* %*"):format(getIconRichText(IconName.Robux), v1),
            fontStyle = a1.fontStyle,
            textStyle = a1.textStyle,
        }
    )

    if a1.strikethrough then
        return React.createElement(
            View,
            {tag = "auto-xy", LayoutOrder = a1.LayoutOrder},
            {
                Content = v2,
                Strikethrough = React.createElement(
                    View,
                    {
                        tag = "position-center-center anchor-center-center size-full-50",
                        backgroundStyle = a1.textStyle,
                    }
                ),
            }
        )
    end

    return React.createElement(
        View,
        {tag = "auto-xy", LayoutOrder = a1.LayoutOrder},
        {Content = v2}
    )
end