-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.UnifiedPurchaseModalHeader
-- Decompile time: 1.97 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local LocalizationService = game:GetService("LocalizationService")
local formatNumber = require(Parent_2.Utility.formatNumber)
local FFlagUnifiedPurchaseFlowMarketplaceUIImprovements = require(Parent_2.Parent.SharedFlags).FFlagUnifiedPurchaseFlowMarketplaceUIImprovements
local useRobuxText = require(Parent_2.Generic.Hooks.useRobuxText)

return function(a1)
    -- Line: 30
    -- upvalues: React (val), formatNumber (val), LocalizationService (val)
    -- upvalues: FFlagUnifiedPurchaseFlowMarketplaceUIImprovements (val), useRobuxText (val), View (val), Text (val)
    -- types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.robuxBalanceAmount, LocalizationService.RobloxLocaleId}
    local v2 = useMemo(
        function() -- Line: 31; upvalues: formatNumber (upval), LocalizationService (upval), a1 (val)
            return (utf8.char(57346))
                .. " "
                    .. formatNumber(LocalizationService.RobloxLocaleId, a1.robuxBalanceAmount or 0)
        end,
        v1
    )

    if FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then
        v2 = useRobuxText(a1.robuxBalanceAmount or 0)
    end

    local createElement = React.createElement
    local v3 = {
        LeftSide = React.createElement(
            View,
            {
                LayoutOrder = 1,
                tag = "row gap-small align-y-center align-x-start",
                Size = UDim2.new(0.5, 0, 1, 0),
            },
            {
                RobuxAmount = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "auto-xy text-heading-small content-default text-align-x-left",
                        Text = a1.titleText,
                        testId = a1.titleTestId,
                    }
                ),
            }
        ),
    }
    v3.RightSide = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements
        or not a1.hideUserRobuxBalance then
        React.createElement(
            View,
            {
                LayoutOrder = 2,
                tag = "row align-y-center align-x-right gap-large",
                Size = UDim2.new(0.5, 0, 1, 0),
            },
            {
                RobuxPrice = React.createElement(
                    Text,
                    {
                        LayoutOrder = 2,
                        tag = "auto-xy text-label-medium content-emphasis text-align-x-right",
                        Text = v2,
                        RichText = if not FFlagUnifiedPurchaseFlowMarketplaceUIImprovements then nil else true,
                    }
                ),
            }
        )
    else
        nil

    return createElement(
        View,
        {tag = "auto-xy align-y-center align-x-start row"},
        v3
    )
end