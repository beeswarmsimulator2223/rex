-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchaseRobuxUpsell.v2.RobuxUpsellModalTitle
-- Decompile time: 2.09 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Text = Foundation.Text
local IconButton = Foundation.IconButton
local IconSize = Foundation.Enums.IconSize
local View = Foundation.View
local LocalizationService = game:GetService("LocalizationService")
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local formatNumber = require(Parent_2.Utility.formatNumber)

return function(a1)
    -- Line: 25
    -- upvalues: useLocalization (val), React (val), View (val), Text (val), formatNumber (val)
    -- upvalues: LocalizationService (val), IconButton (val), IconSize (val)
    -- types: a1: table
    local v1 = useLocalization({
        NeedMoreRobux = "IAPExperience.RobuxUpsell.Text.NeedMoreRobux",
        CurrentBalance = "IAPExperience.InsufficientRobux.Text.CurrentBalance",
    })
    return React.createElement(
        View,
        {
            tag = "size-full-300",
            padding = {right = UDim.new(0, -12), left = UDim.new(0, -12)},
        },
        {
            TitleArea = React.createElement(
                View,
                {tag = "col gap-xsmall size-full align-x-center"},
                {
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "auto-xy text-heading-small content-emphasis",
                            Size = UDim2.new(1, 0, 0, 0),
                            Text = v1.NeedMoreRobux,
                        }
                    ),
                    SubTitle = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "auto-xy text-body-medium content-default",
                            Size = UDim2.new(1, 0, 0, 0),
                            Text = v1.CurrentBalance
                                .. " "
                                    .. (utf8.char(57346))
                                        .. formatNumber(LocalizationService.RobloxLocaleId, a1.balanceAmount),
                        }
                    ),
                }
            ),
            CloseButton = React.createElement(
                IconButton,
                {
                    icon = "icons/navigation/close",
                    size = IconSize.Medium,
                    onActivated = a1.cancelPurchaseActivated,
                }
            ),
        }
    )
end