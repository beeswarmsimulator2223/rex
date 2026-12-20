-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchaseRobuxUpsell.v2.RobuxUpsellModalUpsellDetailsWithBonus
-- Decompile time: 1.76 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local LocalizationService = game:GetService("LocalizationService")
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local formatNumber = require(Parent_2.Utility.formatNumber)

require(Parent_2.Api.PaymentsGateway.GetUpsellSuggestionsTypes)
require(Parent_2.Enums.BadgeType)
require(Parent_2.Enums.VirtualItemBadgeType)

return function(a1)
    -- Line: 33
    -- upvalues: useLocalization (val), React (val), View (val), Text (val), formatNumber (val)
    -- upvalues: LocalizationService (val)
    -- types: a1: table
    local v1 = useLocalization({
        MoreRobux = "IAPExperience.RobuxUpsell.Text.MoreRobux",
        Bonus = "IAPExperience.RobuxUpsell.Text.Bonus",
    })
    return React.createElement(
        View,
        {
            tag = "flex-x-between\tflex-y-fill size-full-1700 radius-medium padding-x-large padding-y-medium row bg-surface-300 stroke-emphasis stroke-standard",
            LayoutOrder = a1.layoutOrder,
        },
        {
            LeftSide = React.createElement(
                View,
                {LayoutOrder = 1, tag = "auto-xy col align-y-top align-x-left gap-small"},
                {
                    BonusLabel = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "auto-xy text-label-small content-default",
                            Text = v1.MoreRobux,
                        }
                    ),
                    RobuxAmount = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "auto-xy text-title-large content-emphasis text-align-x-left",
                            Text = (utf8.char(57346))
                                .. " "
                                    .. (formatNumber(LocalizationService.RobloxLocaleId, a1.robuxAmount))
                                        .. " + "
                                            .. (formatNumber(LocalizationService.RobloxLocaleId, a1.bonusAmount))
                                                .. " " .. v1.Bonus,
                        }
                    ),
                }
            ),
            RightSide = React.createElement(
                View,
                {LayoutOrder = 2, tag = "auto-xy row align-y-center align-x-right"},
                {
                    RobuxPrice = React.createElement(
                        Text,
                        {
                            tag = "auto-xy text-title-large content-emphasis text-align-x-right",
                            Text = a1.priceString or "",
                        }
                    ),
                }
            ),
        }
    )
end