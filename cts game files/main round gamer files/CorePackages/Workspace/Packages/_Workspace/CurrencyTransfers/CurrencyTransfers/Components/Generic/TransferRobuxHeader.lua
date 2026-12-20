-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Components.Generic.TransferRobuxHeader
-- Decompile time: 4.28 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local getIconRichText = Foundation.Utility.getIconRichText
local Enums = Foundation.Enums
local LocalizationService = game:GetService("LocalizationService")
local formatNumber = require(CurrencyTransfers.Utils.formatNumber)
local GetFFlagCurrencyTransferFixHeaderTouchPadding = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferFixHeaderTouchPadding)

return function(a1)
    -- Line: 27
    -- upvalues: React (val), formatNumber (val), LocalizationService (val), getIconRichText (val), Enums (val)
    -- upvalues: GetFFlagCurrencyTransferFixHeaderTouchPadding (val), UserInputService (val), View (val), Text (val)
    -- types: a1: table
    return React.createElement(
        View,
        {tag = "auto-xy align-y-center align-x-start row"},
        {
            LeftSide = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "row gap-small align-y-center align-x-start",
                    Size = UDim2.new(0.5, 0, 1, 0),
                },
                {
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "auto-xy text-heading-small content-default text-align-x-left",
                            RichText = true,
                            Text = ("%* %*"):format(getIconRichText(Enums.IconName.RobloxPlus), a1.titleText),
                        }
                    ),
                }
            ),
            RightSide = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = if not GetFFlagCurrencyTransferFixHeaderTouchPadding() then
                        "row align-y-center align-x-right gap-large"
                    else
                        if not UserInputService.TouchEnabled then
                            "row align-y-center align-x-right gap-large"
                        else
                            "row align-y-center align-x-right gap-large padding-right-large",
                    Size = UDim2.new(0.5, 0, 1, 0),
                },
                {
                    RobuxPrice = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "auto-xy text-label-large content-emphasis text-align-x-right",
                            RichText = true,
                            Text = React.useMemo(
                                function()
                                    -- Line: 28
                                    -- upvalues: formatNumber (upval), LocalizationService (upval), a1 (val)
                                    -- upvalues: getIconRichText (upval), Enums (upval)
                                    local v1 = formatNumber(LocalizationService.RobloxLocaleId, a1.robuxBalanceAmount or 0)
                                    return (("%* %*"):format(getIconRichText(Enums.IconName.Robux), v1))
                                end,
                                {
                                    a1.robuxBalanceAmount,
                                    LocalizationService.RobloxLocaleId,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end