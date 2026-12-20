-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Components.Send.TransferRobuxSuccessModal
-- Decompile time: 11.48 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local LocalizationService = game:GetService("LocalizationService")
local TransferLocalizationKeys = require(CurrencyTransfers.Localization.TransferLocalizationKeys)
local transferLocaleFormat = require(CurrencyTransfers.Localization.transferLocaleFormat)
local Foundation = require(Parent.Foundation)
local Sheet = Foundation.Sheet
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local useScaledValue = Foundation.Hooks.useScaledValue
local useTokens = Foundation.Hooks.useTokens
local Enums = Foundation.Enums
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local handleTransferComplete = require(CurrencyTransfers.Actions.Send.handleTransferComplete)
local TransferRobuxHeader = require(CurrencyTransfers.Components.Generic.TransferRobuxHeader)
local useTransferStore = require(CurrencyTransfers.Hooks.useTransferStore)
local useUpdatedRobuxBalance = require(CurrencyTransfers.Hooks.useUpdatedRobuxBalance)
local formatNumber = require(CurrencyTransfers.Utils.formatNumber)
local GetFFlagCurrencyTransferFocusNavigation = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferFocusNavigation)
local useTransferSheetFocus = require(CurrencyTransfers.Hooks.useTransferSheetFocus)

return function(a1)
    -- Line: 49
    -- upvalues: useTransferStore (val), useTokens (val), useUpdatedRobuxBalance (val), SignalsReact (val)
    -- upvalues: useScaledValue (val), useLocalization (val), TransferLocalizationKeys (val), formatNumber (val)
    -- upvalues: LocalizationService (val), React (val), transferLocaleFormat (val), handleTransferComplete (val)
    -- upvalues: GetFFlagCurrencyTransferFocusNavigation (val), useTransferSheetFocus (val), Sheet (val)
    -- upvalues: TransferRobuxHeader (val), View (val), Icon (val), Enums (val), Text (val), Button (val)
    -- upvalues: ButtonVariant (val), FillBehavior (val)
    -- types: a1: table
    local u2 = useTransferStore()
    local v1 = useTokens()
    local v2 = useUpdatedRobuxBalance(u2)
    local v3 = SignalsReact.useSignalState(u2.getSelectedAmount)
    local v4 = useScaledValue(300)
    local u19 = useLocalization(TransferLocalizationKeys.Presets.TransferRobuxSuccessModal)
    local u25 = if not v3 then "0" else formatNumber(LocalizationService.RobloxLocaleId, v3)
    local useMemo = React.useMemo
    local v5 = {u25, u19.SuccessNotification}
    local v6 = useMemo(
        function() -- Line: 63; upvalues: transferLocaleFormat (upval), u19 (val), u25 (val)
            return transferLocaleFormat.substituteAmount(u19.SuccessNotification, (tostring(u25)))
        end,
        v5
    )

    local function onComplete() -- Line: 70; upvalues: handleTransferComplete (upval), u2 (val)
        handleTransferComplete(u2)
    end

    v5 = nil
    local v7 = nil

    if GetFFlagCurrencyTransferFocusNavigation() then
        local v8, v9 = useTransferSheetFocus(onComplete)
        v5 = v8
        v7 = v9
    end

    return React.createElement(
        Sheet.Root,
        {preferCenterSheet = true, snapPoints = {v4, 0.5}, onClose = onComplete, ref = v5},
        {
            Header = React.createElement(
                Sheet.Header,
                {},
                {
                    TransferRobuxHeader = React.createElement(
                        TransferRobuxHeader,
                        {titleText = u19.SendRobux or "", robuxBalanceAmount = v2}
                    ),
                }
            ),
            Content = React.createElement(
                Sheet.Content,
                {LayoutOrder = 2},
                {
                    SheetContentContainer = React.createElement(
                        View,
                        {
                            tag = "col align-x-center align-y-center gap-xlarge size-full-0 auto-y padding-top-xlarge",
                        },
                        {
                            SuccessIcon = React.createElement(
                                Icon,
                                {
                                    tag = "auto-xy",
                                    LayoutOrder = 1,
                                    name = Enums.IconName.CircleCheck,
                                    size = v1.Size.Size_1200,
                                }
                            ),
                            SuccessMessage = React.createElement(
                                Text,
                                {
                                    tag = "auto-y text-body-large text-wrap text-align-x-center content-emphasis",
                                    LayoutOrder = 2,
                                    Text = v6,
                                    Size = UDim2.new(1, 0, 0, 0),
                                }
                            ),
                        }
                    ),
                }
            ),
            Actions = React.createElement(
                Sheet.Actions,
                {LayoutOrder = 3},
                {
                    React.createElement(
                        View,
                        {tag = "col align-x-center align-y-center gap-small size-full-0 auto-y"},
                        {
                            React.createElement(
                                View,
                                {tag = "row gap-small size-full-0 auto-y"},
                                {
                                    React.createElement(
                                        Button,
                                        {
                                            ref = v7,
                                            text = u19.OK,
                                            onActivated = onComplete,
                                            variant = ButtonVariant.Emphasis,
                                            fillBehavior = FillBehavior.Fill,
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end